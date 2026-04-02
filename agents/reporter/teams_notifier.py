"""Microsoft Teams webhook notifier — sends Office 365 Connector Cards."""

import requests

from agents.models import PipelineState


class TeamsNotifier:
    """Send failure reports to Microsoft Teams via webhook."""

    def __init__(self, webhook_url: str):
        self.webhook_url = webhook_url

    def send(self, state: PipelineState) -> bool:
        """Post an Office 365 Connector Card to Teams. Returns True on success."""
        if not self.webhook_url:
            return False

        summary = state.log_analysis.run_summary if state.log_analysis else None
        if not summary:
            return False

        pass_rate = (
            f"{(summary.passed / summary.total * 100):.1f}%"
            if summary.total > 0
            else "N/A"
        )

        # Build failure details text
        failure_text = ""
        if state.classification:
            for i, cf in enumerate(state.classification.classifications[:5], 1):
                emoji = {"HIGH": "🔴", "MEDIUM": "🟡", "LOW": "🟢"}.get(
                    cf.priority.value, "⚪"
                )
                failure_text += (
                    f"{emoji} **{cf.test_failure.test_name[:50]}**\n"
                    f"  Category: {cf.category.value} | "
                    f"System: {cf.affected_system.value}\n"
                    f"  {cf.root_cause[:80]}\n\n"
                )

            remaining = len(state.classification.classifications) - 5
            if remaining > 0:
                failure_text += f"*... and {remaining} more*\n"

        # Build card
        card = {
            "@type": "MessageCard",
            "@context": "http://schema.org/extensions",
            "themeColor": "FF0000" if summary.failed > 0 else "00FF00",
            "summary": f"MARIS: {summary.suite_name} — {summary.failed} failures",
            "sections": [
                {
                    "activityTitle": f"🤖 MARIS Report: {summary.suite_name}",
                    "activitySubtitle": "Multi-Agent Regression Intelligence System",
                    "facts": [
                        {"name": "Total Tests", "value": str(summary.total)},
                        {"name": "Passed", "value": str(summary.passed)},
                        {"name": "Failed", "value": str(summary.failed)},
                        {"name": "Pass Rate", "value": pass_rate},
                    ],
                    "markdown": True,
                    "text": failure_text or "All tests passed! ✅",
                }
            ],
        }

        # Add patch results section
        if state.patching and state.patching.patch_results:
            success_count = sum(
                1 for p in state.patching.patch_results
                if p.patch_status.value == "SUCCESS"
            )
            card["sections"].append({
                "activityTitle": "🔧 Auto-Fix Results",
                "text": (
                    f"**{success_count}/{len(state.patching.patch_results)}** "
                    f"fixes applied successfully"
                    + (f"\nBranch: `{state.patching.branch_name}`"
                       if state.patching.branch_name else "")
                ),
                "markdown": True,
            })

        try:
            response = requests.post(
                self.webhook_url, json=card, timeout=10
            )
            return response.status_code in (200, 201)
        except requests.RequestException:
            return False
