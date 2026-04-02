"""
MARIS Orchestrator — coordinates the 5-agent pipeline.

Pipeline flow:
  Log Analyzer → Bug Classifier → Fix Suggester → Code Patcher → Reporter
"""

from datetime import datetime
from typing import Any

from agents.bug_classifier import BugClassifierAgent
from agents.code_patcher import CodePatcherAgent
from agents.config import MARISConfig
from agents.fix_suggester import FixSuggesterAgent
from agents.log_analyzer import LogAnalyzerAgent
from agents.models import PipelineState
from agents.reporter import ReporterAgent
from agents.utils.terminal import BLUE, BOLD, GREEN, RED, c


class MARISOrchestrator:
    """Coordinate the multi-agent pipeline."""

    def __init__(self, config: MARISConfig):
        self.config = config
        self.log_analyzer = LogAnalyzerAgent()
        self.bug_classifier = BugClassifierAgent(model=config.classifier_model)
        self.fix_suggester = FixSuggesterAgent(
            repo_root=config.repo_root,
            model=config.fix_model,
        )
        self.code_patcher = CodePatcherAgent(
            repo_root=config.repo_root,
            min_confidence=config.auto_patch_min_confidence,
            rerun_timeout=config.test_rerun_timeout_seconds,
        )
        self.reporter = ReporterAgent(
            output_dir=config.output_dir,
            teams_webhook_url=config.teams_webhook_url,
            slack_webhook_url=config.slack_webhook_url,
        )

    def run_full_pipeline(self, xml_path: str) -> PipelineState:
        """Run all agents in sequence."""
        width = 70
        print("\n" + c("=" * width, BLUE))
        print(c("  MARIS — Multi-Agent Regression Intelligence System", BOLD, BLUE))
        print(c("=" * width, BLUE))

        state = PipelineState()

        # ── Stage 1: Log Analysis ──────────────────────────────────────
        try:
            state.log_analysis = self.log_analyzer.run(xml_path)
            if not state.log_analysis.failures:
                print(c("\nAll tests passed — generating success report.", GREEN, BOLD))
                state.report = self.reporter.run(state)
                state.pipeline_completed_at = datetime.now()
                return state
        except Exception as e:
            state.errors.append(f"Log Analyzer failed: {e}")
            print(c(f"\nLog Analyzer failed: {e}", RED))
            return state

        # ── Stage 2: Bug Classification ────────────────────────────────
        try:
            state.classification = self.bug_classifier.run(state.log_analysis)
        except Exception as e:
            state.errors.append(f"Bug Classifier failed: {e}")
            print(c(f"\nBug Classifier failed: {e}", RED))

        # ── Stage 3: Fix Suggestion ────────────────────────────────────
        if state.classification:
            try:
                state.fix_suggestions = self.fix_suggester.run(state.classification)
            except Exception as e:
                state.errors.append(f"Fix Suggester failed: {e}")
                print(c(f"\nFix Suggester failed: {e}", RED))

        # ── Stage 4: Code Patching (opt-in) ────────────────────────────
        if state.fix_suggestions and self.config.auto_patch:
            try:
                state.patching = self.code_patcher.run(state.fix_suggestions)
            except Exception as e:
                state.errors.append(f"Code Patcher failed: {e}")
                print(c(f"\nCode Patcher failed: {e}", RED))

        # ── Stage 5: Report (always runs) ──────────────────────────────
        try:
            state.report = self.reporter.run(state)
        except Exception as e:
            state.errors.append(f"Reporter failed: {e}")
            print(c(f"\nReporter failed: {e}", RED))

        state.pipeline_completed_at = datetime.now()

        elapsed = (
            state.pipeline_completed_at - state.pipeline_started_at
        ).total_seconds()
        print(c(f"\nPipeline complete in {elapsed:.1f}s", BOLD, GREEN))

        if state.errors:
            print(c(f"Errors ({len(state.errors)}):", RED))
            for err in state.errors:
                print(c(f"  - {err}", RED))

        return state
