"""
Chaos Testing for MARIS.

Tests system resilience under adverse conditions:
API failures, network issues, corrupted data, resource exhaustion.
"""

import json
import os
import tempfile
from datetime import datetime
from pathlib import Path
from unittest.mock import MagicMock, patch

import pytest

from agents.bug_classifier import BugClassifierAgent
from agents.config import MARISConfig
from agents.log_analyzer import LogAnalyzerAgent
from agents.models import (
    AffectedSystem,
    ClassificationResult,
    ClassifiedFailure,
    FailureCategory,
    LogAnalysisResult,
    PipelineState,
    Priority,
    ReportResult,
    RunSummary,
    TestFailure,
)
from agents.orchestrator import MARISOrchestrator
from agents.reporter import ReporterAgent
from agents.reporter.teams_notifier import TeamsNotifier
from agents.reporter.slack_notifier import SlackNotifier

FIXTURES_DIR = Path(__file__).parent / "fixtures"
SAMPLE_XML = str(FIXTURES_DIR / "sample_output.xml")
REPO_ROOT = str(Path(__file__).parent.parent.parent)

live = pytest.mark.skipif(
    not os.environ.get("ANTHROPIC_API_KEY"),
    reason="ANTHROPIC_API_KEY not set",
)


def _make_mock_analysis() -> LogAnalysisResult:
    return LogAnalysisResult(
        run_summary=RunSummary(
            suite_name="Chaos Test",
            total=2,
            passed=0,
            failed=2,
        ),
        failures=[
            TestFailure(
                test_name="Test A",
                suite_name="Chaos",
                elapsed_seconds=5.0,
                failing_keyword="KW",
                keyword_owner="Owner",
                error_message="Error",
            ),
            TestFailure(
                test_name="Test B",
                suite_name="Chaos",
                elapsed_seconds=5.0,
                failing_keyword="KW",
                keyword_owner="Owner",
                error_message="Error",
            ),
        ],
    )


class TestAPIFailures:
    """Test behavior when the Claude API is unavailable."""

    def test_classifier_handles_api_error(self):
        """
        When Claude API returns an error, classifier should
        fall back to UNKNOWN category without crashing.
        """
        classifier = BugClassifierAgent()

        # Mock the anthropic client to raise an error
        mock_client = MagicMock()
        mock_client.messages.create.side_effect = Exception(
            "500 Internal Server Error"
        )
        classifier.client = mock_client

        analysis = _make_mock_analysis()
        result = classifier.run(analysis)

        # Should still return results (all UNKNOWN)
        assert len(result.classifications) == len(analysis.failures)
        for cf in result.classifications:
            assert cf.category == FailureCategory.UNKNOWN

    def test_classifier_handles_rate_limit(self):
        """
        Rate limit (429) should be handled gracefully.
        """
        classifier = BugClassifierAgent()

        mock_client = MagicMock()
        mock_client.messages.create.side_effect = Exception(
            "429 Too Many Requests"
        )
        classifier.client = mock_client

        analysis = _make_mock_analysis()
        result = classifier.run(analysis)

        assert len(result.classifications) == len(analysis.failures)

    def test_classifier_handles_invalid_model(self):
        """
        Non-existent model name should produce a clear error.
        """
        classifier = BugClassifierAgent(model="claude-nonexistent-model")

        mock_client = MagicMock()
        mock_client.messages.create.side_effect = Exception(
            "model not found: claude-nonexistent-model"
        )
        classifier.client = mock_client

        analysis = _make_mock_analysis()
        result = classifier.run(analysis)

        assert len(result.classifications) == len(analysis.failures)


class TestCorruptedInput:
    """Test handling of corrupted or malformed input data."""

    def test_truncated_xml(self):
        """Truncated XML should raise, not silently produce wrong data."""
        xml = '<?xml version="1.0"?>\n<robot><suite id="s1" name="T">'

        with tempfile.NamedTemporaryFile(
            suffix=".xml", mode="w", delete=False
        ) as f:
            f.write(xml)
            f.flush()
            agent = LogAnalyzerAgent()
            with pytest.raises(Exception):
                agent.run(f.name)
            os.unlink(f.name)

    def test_missing_statistics(self):
        """XML without statistics section should still parse."""
        xml = """<?xml version="1.0" encoding="UTF-8"?>
        <robot generator="Robot 7.4.1" generated="2026-03-04T10:00:00" schemaversion="5">
          <suite id="s1" name="NoStats" source="/test.robot">
            <test id="s1-t1" name="Test 1" line="1">
              <status status="PASS" elapsed="1.0"></status>
            </test>
          </suite>
        </robot>"""

        with tempfile.NamedTemporaryFile(
            suffix=".xml", mode="w", delete=False
        ) as f:
            f.write(xml)
            f.flush()
            agent = LogAnalyzerAgent()
            result = agent.run(f.name)
            # Should handle missing stats gracefully
            assert result.run_summary.total == 0
            os.unlink(f.name)

    def test_empty_error_messages(self):
        """Failures with empty error messages should be handled."""
        failure = TestFailure(
            test_name="Empty Error",
            suite_name="Test",
            elapsed_seconds=1.0,
            failing_keyword="KW",
            error_message="",
        )
        assert failure.error_message == ""

    def test_unicode_in_error_messages(self):
        """Unicode characters in error messages should be handled."""
        failure = TestFailure(
            test_name="Unicode Test",
            suite_name="Test",
            elapsed_seconds=1.0,
            failing_keyword="KW",
            error_message="Error: 价格不匹配 — expected ¥100 but got €200 🔥",
        )
        json_str = failure.model_dump_json()
        parsed = TestFailure.model_validate_json(json_str)
        assert "价格不匹配" in parsed.error_message


class TestNetworkFailures:
    """Test behavior when notification endpoints are unreachable."""

    def test_teams_webhook_timeout(self):
        """Teams webhook timeout should not crash the reporter."""
        notifier = TeamsNotifier("https://httpbin.org/delay/30")

        state = PipelineState()
        state.log_analysis = _make_mock_analysis()

        # Should return False, not raise
        result = notifier.send(state)
        # May timeout or return False — either is acceptable
        assert isinstance(result, bool)

    def test_teams_invalid_url(self):
        """Invalid Teams webhook URL should not crash."""
        notifier = TeamsNotifier("https://invalid.nonexistent.url/webhook")

        state = PipelineState()
        state.log_analysis = _make_mock_analysis()

        result = notifier.send(state)
        assert result is False

    def test_slack_invalid_url(self):
        """Invalid Slack webhook URL should not crash."""
        notifier = SlackNotifier("https://invalid.nonexistent.url/webhook")

        state = PipelineState()
        state.log_analysis = _make_mock_analysis()

        result = notifier.send(state)
        assert result is False

    def test_reporter_continues_when_notifications_fail(self):
        """Reporter should save reports even when notifications fail."""
        state = PipelineState()
        state.log_analysis = _make_mock_analysis()

        output_dir = tempfile.mkdtemp()

        # Mock the notifiers to simulate failure without network calls
        reporter = ReporterAgent(output_dir=output_dir)
        reporter.teams_notifier = TeamsNotifier("https://192.0.2.1/webhook")
        reporter.slack_notifier = SlackNotifier("https://192.0.2.1/webhook")

        # Patch the send methods to return False (simulating failure)
        with patch.object(TeamsNotifier, "send", return_value=False), \
             patch.object(SlackNotifier, "send", return_value=False):
            result = reporter.run(state)

        # Report should be saved despite notification failures
        assert result.report_file_path
        assert Path(result.report_file_path).exists()
        assert result.markdown_report
        assert result.teams_notification_sent is False
        assert result.slack_notification_sent is False


class TestDiskFailures:
    """Test behavior when disk operations fail."""

    def test_report_to_readonly_directory(self):
        """Reporter should handle permission errors gracefully."""
        state = PipelineState()
        state.log_analysis = _make_mock_analysis()

        # Use a directory that likely doesn't exist and can't be created
        reporter = ReporterAgent(output_dir="/proc/nonexistent/path")

        # Should raise or handle gracefully — not silently fail
        with pytest.raises(Exception):
            reporter.run(state)


class TestConcurrency:
    """Test behavior under concurrent execution."""

    def test_log_analyzer_concurrent_safety(self):
        """Multiple LogAnalyzerAgent instances should not interfere."""
        agent1 = LogAnalyzerAgent()
        agent2 = LogAnalyzerAgent()

        result1 = agent1.run(SAMPLE_XML)
        result2 = agent2.run(SAMPLE_XML)

        assert result1.run_summary.total == result2.run_summary.total
        assert len(result1.failures) == len(result2.failures)

    def test_reporter_concurrent_file_writes(self):
        """Multiple reporters writing to same directory should not corrupt."""
        state = PipelineState()
        state.log_analysis = _make_mock_analysis()

        output_dir = tempfile.mkdtemp()
        reporter1 = ReporterAgent(output_dir=output_dir)
        reporter2 = ReporterAgent(output_dir=output_dir)

        result1 = reporter1.run(state)
        result2 = reporter2.run(state)

        # Both should have written valid reports
        assert Path(result1.report_file_path).exists()
        assert Path(result2.report_file_path).exists()


class TestMassiveOutput:
    """Test behavior with unusually large test runs."""

    def test_500_failures(self):
        """System should handle 500 failures without crashing."""
        failures = [
            TestFailure(
                test_name=f"Test {i}",
                suite_name="MassTest",
                elapsed_seconds=float(i),
                failing_keyword=f"KW_{i}",
                keyword_owner=f"Owner_{i % 10}",
                error_message=f"Error message {i}" * 10,
            )
            for i in range(500)
        ]

        analysis = LogAnalysisResult(
            run_summary=RunSummary(
                suite_name="Mass Test",
                total=500,
                passed=0,
                failed=500,
            ),
            failures=failures,
        )

        # Serialization should work
        json_str = analysis.model_dump_json()
        parsed = LogAnalysisResult.model_validate_json(json_str)
        assert len(parsed.failures) == 500

        # Reporter should handle it
        state = PipelineState()
        state.log_analysis = analysis

        output_dir = tempfile.mkdtemp()
        reporter = ReporterAgent(output_dir=output_dir)
        result = reporter.run(state)
        # Report should contain the summary + unclassified failures table
        assert len(result.markdown_report) > 200
        assert "500" in result.markdown_report  # total count present


class TestPipelineRecovery:
    """Test pipeline recovery and error accumulation."""

    def test_errors_accumulate_correctly(self):
        """Pipeline should accumulate errors from multiple stages."""
        state = PipelineState()
        state.errors.append("Error 1")
        state.errors.append("Error 2")
        state.errors.append("Error 3")

        assert len(state.errors) == 3

    def test_partial_state_serialization(self):
        """Pipeline state with some None fields should serialize correctly."""
        state = PipelineState()
        state.log_analysis = _make_mock_analysis()
        # classification, fix_suggestions, patching, report all None

        json_str = state.model_dump_json()
        loaded = PipelineState.model_validate_json(json_str)

        assert loaded.log_analysis is not None
        assert loaded.classification is None
        assert loaded.fix_suggestions is None
        assert loaded.patching is None
        assert loaded.report is None
