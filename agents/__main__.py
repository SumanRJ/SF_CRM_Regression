"""
MARIS CLI entry point.

Usage:
    python -m agents run [output.xml]                   # Full pipeline
    python -m agents run output.xml --auto-patch        # With auto-fixing
    python -m agents run output.xml --teams-webhook URL # With Teams notification
    python -m agents analyze output.xml                 # Log Analyzer only
"""

import argparse
import json
import os
import sys

from agents.config import MARISConfig
from agents.log_analyzer import LogAnalyzerAgent
from agents.bug_classifier import BugClassifierAgent
from agents.orchestrator import MARISOrchestrator
from agents.utils.terminal import BOLD, RED, c


def cmd_run(args):
    """Run the full MARIS pipeline."""
    config = MARISConfig(
        repo_root=args.repo_root,
        output_dir=args.output_dir,
        auto_patch=args.auto_patch,
        teams_webhook_url=args.teams_webhook or "",
        slack_webhook_url=args.slack_webhook or "",
        classifier_model=args.classifier_model,
        fix_model=args.fix_model,
    )
    orch = MARISOrchestrator(config)
    state = orch.run_full_pipeline(args.xml_path)

    # Exit code: 0 if no failures, 1 if failures exist
    if state.log_analysis and state.log_analysis.run_summary.failed > 0:
        sys.exit(1)


def cmd_analyze(args):
    """Run log analyzer only."""
    agent = LogAnalyzerAgent()
    result = agent.run(args.xml_path)

    if args.json:
        print(json.dumps(result.model_dump(), indent=2, default=str))


def cmd_classify(args):
    """Run log analyzer + classifier."""
    log_agent = LogAnalyzerAgent()
    analysis = log_agent.run(args.xml_path)

    classifier = BugClassifierAgent(model=args.classifier_model)
    result = classifier.run(analysis)

    if args.json:
        print(json.dumps(result.model_dump(), indent=2, default=str))


def main():
    parser = argparse.ArgumentParser(
        prog="maris",
        description="MARIS — Multi-Agent Regression Intelligence System",
    )
    subparsers = parser.add_subparsers(dest="command", help="Command to run")

    # ── run (full pipeline) ────────────────────────────────────────────
    run_parser = subparsers.add_parser("run", help="Run full pipeline")
    run_parser.add_argument(
        "xml_path",
        nargs="?",
        default="test-results/output.xml",
        help="Path to output.xml (default: test-results/output.xml)",
    )
    run_parser.add_argument(
        "--auto-patch",
        action="store_true",
        help="Apply auto-fixes (creates a git branch)",
    )
    run_parser.add_argument("--repo-root", default=".", help="Repository root path")
    run_parser.add_argument(
        "--output-dir", default="test-results", help="Output directory for reports"
    )
    run_parser.add_argument("--teams-webhook", default="", help="Teams webhook URL")
    run_parser.add_argument("--slack-webhook", default="", help="Slack webhook URL")
    run_parser.add_argument(
        "--classifier-model",
        default="claude-sonnet-4-20250514",
        help="Claude model for classification",
    )
    run_parser.add_argument(
        "--fix-model",
        default="claude-sonnet-4-20250514",
        help="Claude model for fix suggestion",
    )
    run_parser.set_defaults(func=cmd_run)

    # ── analyze ────────────────────────────────────────────────────────
    analyze_parser = subparsers.add_parser("analyze", help="Run log analyzer only")
    analyze_parser.add_argument(
        "xml_path",
        nargs="?",
        default="test-results/output.xml",
    )
    analyze_parser.add_argument("--json", action="store_true", help="Output JSON")
    analyze_parser.set_defaults(func=cmd_analyze)

    # ── classify ───────────────────────────────────────────────────────
    classify_parser = subparsers.add_parser(
        "classify", help="Run analyzer + classifier"
    )
    classify_parser.add_argument(
        "xml_path",
        nargs="?",
        default="test-results/output.xml",
    )
    classify_parser.add_argument("--json", action="store_true", help="Output JSON")
    classify_parser.add_argument(
        "--classifier-model",
        default="claude-sonnet-4-20250514",
    )
    classify_parser.set_defaults(func=cmd_classify)

    args = parser.parse_args()

    if not args.command:
        parser.print_help()
        sys.exit(0)

    # Validate API key for commands that need it
    if args.command in ("run", "classify"):
        if not os.environ.get("ANTHROPIC_API_KEY"):
            print(c("ANTHROPIC_API_KEY not set.", RED, BOLD))
            print("  export ANTHROPIC_API_KEY=your_key_here")
            sys.exit(1)

    args.func(args)


if __name__ == "__main__":
    main()
