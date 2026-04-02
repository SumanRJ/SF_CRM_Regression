#!/usr/bin/env python3
"""
CLI entry point for the LangGraph-based MARIS pipeline.

Usage:
    python agents/langgraph_run.py                                # uses test-results/output.xml
    python agents/langgraph_run.py path/to/output.xml             # explicit path
    python agents/langgraph_run.py output.xml --auto-patch        # with auto-patching
    python agents/langgraph_run.py output.xml --checkpoint        # with state persistence
"""

import argparse
import os
import sys
from datetime import datetime

from agents.config import MARISConfig
from agents.langgraph_pipeline import MARISState, compile_maris_pipeline
from agents.utils.terminal import BLUE, BOLD, GREEN, RED, c


def main():
    parser = argparse.ArgumentParser(
        description="MARIS Pipeline (LangGraph)"
    )
    parser.add_argument(
        "xml_path",
        nargs="?",
        default="test-results/output.xml",
        help="Path to Robot Framework output.xml",
    )
    parser.add_argument(
        "--auto-patch",
        action="store_true",
        help="Enable automatic code patching",
    )
    parser.add_argument(
        "--output-dir",
        default="test-results",
        help="Directory to save reports",
    )
    parser.add_argument(
        "--teams-webhook",
        default="",
        help="Microsoft Teams webhook URL",
    )
    parser.add_argument(
        "--slack-webhook",
        default="",
        help="Slack webhook URL",
    )
    parser.add_argument(
        "--checkpoint",
        action="store_true",
        help="Enable state checkpointing (MemorySaver)",
    )
    parser.add_argument(
        "--classifier-model",
        default="claude-sonnet-4-20250514",
        help="Claude model for classification",
    )
    parser.add_argument(
        "--fix-model",
        default="claude-sonnet-4-20250514",
        help="Claude model for fix suggestions",
    )
    args = parser.parse_args()

    # Validate
    if not os.environ.get("ANTHROPIC_API_KEY"):
        print(c("ANTHROPIC_API_KEY environment variable is not set.", RED, BOLD))
        sys.exit(1)

    # Build config
    config = MARISConfig(
        repo_root=".",
        output_dir=args.output_dir,
        classifier_model=args.classifier_model,
        fix_model=args.fix_model,
        auto_patch=args.auto_patch,
        teams_webhook_url=args.teams_webhook,
        slack_webhook_url=args.slack_webhook,
    )

    # Compile graph
    checkpointer = None
    if args.checkpoint:
        try:
            from langgraph.checkpoint.memory import MemorySaver
            checkpointer = MemorySaver()
            print(c("State checkpointing enabled (in-memory)", GREEN))
        except ImportError:
            print(c("MemorySaver not available, running without checkpointing", RED))

    pipeline = compile_maris_pipeline(checkpointer=checkpointer)

    # Print header
    width = 70
    print("\n" + c("=" * width, BLUE))
    print(c("  MARIS — LangGraph Pipeline", BOLD, BLUE))
    print(c("=" * width, BLUE))
    print(f"  Input  : {args.xml_path}")
    print(f"  Patch  : {'enabled' if args.auto_patch else 'disabled'}")
    print(f"  Model  : {args.classifier_model}")
    print(c("=" * width, BLUE))

    # Build initial state
    initial_state: MARISState = {
        "xml_path": args.xml_path,
        "config": config,
        "errors": [],
    }

    # Run pipeline
    start = datetime.now()

    invoke_kwargs = {}
    if checkpointer:
        invoke_kwargs["config"] = {"configurable": {"thread_id": "maris-run-1"}}

    try:
        final_state = pipeline.invoke(initial_state, **invoke_kwargs)
    except Exception as e:
        print(c(f"\nPipeline error: {e}", RED, BOLD))
        sys.exit(1)

    elapsed = (datetime.now() - start).total_seconds()

    # Print results
    print(c(f"\nPipeline complete in {elapsed:.1f}s", BOLD, GREEN))

    report = final_state.get("report")
    if report and report.report_file_path:
        print(c(f"Report saved: {report.report_file_path}", GREEN))

    if report and report.teams_notification_sent:
        print(c("Teams notification sent", GREEN))

    errors = final_state.get("errors", [])
    if errors:
        print(c(f"\nErrors ({len(errors)}):", RED))
        for err in errors:
            print(c(f"  - {err}", RED))

    # Exit code
    analysis = final_state.get("log_analysis")
    if analysis and analysis.run_summary.failed > 0:
        sys.exit(1)
    sys.exit(0)


if __name__ == "__main__":
    main()
