"""
Agent 5: Reporter

Aggregates results from all agents, generates a markdown report,
and sends notifications to Teams / Slack.
"""

import json
from datetime import datetime
from pathlib import Path

from agents.models import PipelineState, ReportResult
from agents.utils.terminal import BOLD, CYAN, GREEN, RED, c

from .teams_notifier import TeamsNotifier
from .slack_notifier import SlackNotifier


def _generate_markdown(state: PipelineState) -> str:
    """Build a rich markdown report from the pipeline state."""
    lines: list[str] = []
    now = datetime.now().strftime("%Y-%m-%d %H:%M:%S")

    # Header
    suite = state.log_analysis.run_summary if state.log_analysis else None
    suite_name = suite.suite_name if suite else "Unknown"
    lines.append(f"# MARIS Report: {suite_name}")
    lines.append(f"*Generated: {now}*\n")

    # Summary
    if suite:
        pass_rate = (
            f"{(suite.passed / suite.total * 100):.1f}%" if suite.total > 0 else "N/A"
        )
        lines.append("## Summary")
        lines.append(f"| Metric | Value |")
        lines.append(f"|--------|-------|")
        lines.append(f"| Total Tests | {suite.total} |")
        lines.append(f"| Passed | {suite.passed} |")
        lines.append(f"| Failed | {suite.failed} |")
        lines.append(f"| Pass Rate | {pass_rate} |")
        lines.append("")

    # Classification table
    if state.classification and state.classification.classifications:
        lines.append("## Failure Classifications\n")
        lines.append(
            "| # | Test Name | Category | System | Priority | Root Cause |"
        )
        lines.append(
            "|---|-----------|----------|--------|----------|------------|"
        )
        for i, cf in enumerate(state.classification.classifications, 1):
            name = cf.test_failure.test_name[:40]
            lines.append(
                f"| {i} | {name} | {cf.category.value} | "
                f"{cf.affected_system.value} | {cf.priority.value} | "
                f"{cf.root_cause[:60]} |"
            )
        lines.append("")
    elif state.log_analysis and state.log_analysis.failures:
        # No classification available, but we still have raw failures
        lines.append("## Failures (unclassified)\n")
        lines.append("| # | Test Name | Failing Keyword | Error |")
        lines.append("|---|-----------|-----------------|-------|")
        for i, f in enumerate(state.log_analysis.failures, 1):
            name = f.test_name[:40]
            lines.append(
                f"| {i} | {name} | {f.failing_keyword} | "
                f"{f.error_message[:60]} |"
            )
        lines.append("")

    # Fix suggestions
    if state.fix_suggestions and state.fix_suggestions.suggested_fixes:
        lines.append("## Suggested Fixes\n")
        for i, fix in enumerate(state.fix_suggestions.suggested_fixes, 1):
            emoji = "🟢" if fix.is_auto_fixable else "🟡"
            lines.append(
                f"### {emoji} Fix {i}: {fix.classified_failure.test_failure.test_name}"
            )
            lines.append(f"- **File**: `{fix.file_to_modify}`")
            lines.append(f"- **Confidence**: {fix.confidence:.0%}")
            lines.append(f"- **Auto-fixable**: {'Yes' if fix.is_auto_fixable else 'No'}")
            lines.append(f"- **Description**: {fix.fix_description}")
            if fix.original_content and fix.modified_content:
                lines.append(f"\n**Before:**\n```robot\n{fix.original_content}\n```")
                lines.append(f"\n**After:**\n```robot\n{fix.modified_content}\n```")
            lines.append("")

    # Patch results
    if state.patching and state.patching.patch_results:
        lines.append("## Patch Results\n")
        if state.patching.branch_name:
            lines.append(f"Branch: `{state.patching.branch_name}`\n")
        lines.append("| Test | Status | Rerun Passed |")
        lines.append("|------|--------|--------------|")
        for pr in state.patching.patch_results:
            test = pr.suggested_fix.classified_failure.test_failure.test_name[:40]
            rerun = (
                "Yes" if pr.test_rerun_passed is True
                else "No" if pr.test_rerun_passed is False
                else "N/A"
            )
            lines.append(f"| {test} | {pr.patch_status.value} | {rerun} |")
        lines.append("")

    # Pipeline errors
    if state.errors:
        lines.append("## Pipeline Errors\n")
        for err in state.errors:
            lines.append(f"- {err}")
        lines.append("")

    # Action plan
    if state.classification and state.classification.classifications:
        lines.append("## Recommended Action Plan\n")
        high = [
            cf for cf in state.classification.classifications
            if cf.priority.value == "HIGH"
        ]
        medium = [
            cf for cf in state.classification.classifications
            if cf.priority.value == "MEDIUM"
        ]
        low = [
            cf for cf in state.classification.classifications
            if cf.priority.value == "LOW"
        ]
        if high:
            lines.append("### HIGH Priority (fix immediately)")
            for cf in high:
                lines.append(
                    f"1. **{cf.test_failure.test_name}** — {cf.suggested_fix_summary}"
                )
        if medium:
            lines.append("\n### MEDIUM Priority")
            for cf in medium:
                lines.append(
                    f"1. **{cf.test_failure.test_name}** — {cf.suggested_fix_summary}"
                )
        if low:
            lines.append("\n### LOW Priority")
            for cf in low:
                lines.append(
                    f"1. **{cf.test_failure.test_name}** — {cf.suggested_fix_summary}"
                )

    lines.append("\n---")
    lines.append("*Generated by MARIS (Multi-Agent Regression Intelligence System)*")
    return "\n".join(lines)


def _generate_json_report(state: PipelineState) -> dict:
    """Build a JSON report from the pipeline state."""
    return {
        "generated_at": datetime.now().isoformat(),
        "summary": state.log_analysis.run_summary.model_dump() if state.log_analysis else {},
        "failures": [
            f.model_dump() for f in state.log_analysis.failures
        ] if state.log_analysis else [],
        "classifications": [
            cf.model_dump() for cf in state.classification.classifications
        ] if state.classification else [],
        "fixes": [
            f.model_dump() for f in state.fix_suggestions.suggested_fixes
        ] if state.fix_suggestions else [],
        "patches": [
            p.model_dump() for p in state.patching.patch_results
        ] if state.patching else [],
        "errors": state.errors,
    }


class ReporterAgent:
    """Agent 5: Generate reports and send notifications."""

    def __init__(
        self,
        output_dir: str = "test-results",
        teams_webhook_url: str = "",
        slack_webhook_url: str = "",
    ):
        self.output_dir = Path(output_dir)
        self.teams_notifier = TeamsNotifier(teams_webhook_url) if teams_webhook_url else None
        self.slack_notifier = SlackNotifier(slack_webhook_url) if slack_webhook_url else None

    def run(self, state: PipelineState) -> ReportResult:
        print(c("\n[Agent 5: Reporter] Generating reports...", CYAN, BOLD))

        # Generate markdown
        markdown = _generate_markdown(state)
        json_report = _generate_json_report(state)

        # Save files
        self.output_dir.mkdir(parents=True, exist_ok=True)
        timestamp = datetime.now().strftime("%Y%m%d_%H%M%S")

        md_path = self.output_dir / f"maris_report_{timestamp}.md"
        md_path.write_text(markdown, encoding="utf-8")
        print(c(f"  Markdown report saved: {md_path}", GREEN))

        # Also save as latest
        latest_path = self.output_dir / "maris_report_latest.md"
        latest_path.write_text(markdown, encoding="utf-8")

        json_path = self.output_dir / f"maris_report_{timestamp}.json"
        with open(json_path, "w") as f:
            json.dump(json_report, f, indent=2, default=str)
        print(c(f"  JSON report saved: {json_path}", GREEN))

        # Send notifications
        teams_sent = False
        slack_sent = False

        if self.teams_notifier:
            teams_sent = self.teams_notifier.send(state)
            status = c("sent", GREEN) if teams_sent else c("failed", RED)
            print(f"  Teams notification: {status}")

        if self.slack_notifier:
            slack_sent = self.slack_notifier.send(state)
            status = c("sent", GREEN) if slack_sent else c("failed", RED)
            print(f"  Slack notification: {status}")

        return ReportResult(
            markdown_report=markdown,
            json_report=json_report,
            report_file_path=str(md_path),
            teams_notification_sent=teams_sent,
            slack_notification_sent=slack_sent,
        )
