"""
MARIS configuration.
"""

import os

from pydantic import BaseModel


class MARISConfig(BaseModel):
    """Central configuration for the MARIS pipeline."""

    # Paths
    repo_root: str = "."
    output_dir: str = "test-results"

    # Claude models
    classifier_model: str = "claude-sonnet-4-20250514"
    fix_model: str = "claude-sonnet-4-20250514"

    # Auto-patching
    auto_patch: bool = False
    auto_patch_min_confidence: float = 0.7

    # Notifications
    teams_webhook_url: str = ""
    slack_webhook_url: str = ""

    # Processing limits
    max_failures_to_process: int = 50
    batch_size: int = 10  # failures per Claude API call

    # Timeouts
    api_timeout_seconds: int = 120
    test_rerun_timeout_seconds: int = 300

    @classmethod
    def from_env(cls) -> "MARISConfig":
        """Build config from environment variables."""
        return cls(
            repo_root=os.environ.get("MARIS_REPO_ROOT", "."),
            output_dir=os.environ.get("MARIS_OUTPUT_DIR", "test-results"),
            classifier_model=os.environ.get(
                "MARIS_CLASSIFIER_MODEL", "claude-sonnet-4-20250514"
            ),
            fix_model=os.environ.get("MARIS_FIX_MODEL", "claude-sonnet-4-20250514"),
            auto_patch=os.environ.get("MARIS_AUTO_PATCH", "").lower() == "true",
            teams_webhook_url=os.environ.get("MARIS_TEAMS_WEBHOOK", ""),
            slack_webhook_url=os.environ.get("MARIS_SLACK_WEBHOOK", ""),
        )
