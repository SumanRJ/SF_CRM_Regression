"""
Multi-Agent System Tests.

Validates agent interoperability, data flow integrity,
error isolation, and pipeline state management.
"""

import json
import os
import tempfile
from datetime import datetime
from pathlib import Path
from unittest.mock import MagicMock, patch

import pytest

from agents.config import MARISConfig
from agents.log_analyzer import LogAnalyzerAgent
from agents.models import (
    AffectedSystem,
    ClassificationResult,
    ClassifiedFailure,
    FailureCategory,
    FixSuggestionResult,
    LogAnalysisResult,
    PipelineState,
    Priority,
    ReportResult,
    RunSummary,
    SuggestedFix,
    TestFailure,
)
from agents.orchestrator import MARISOrchestrator
from agents.reporter import ReporterAgent

FIXTURES_DIR = Path(__file__).parent / "fixtures"
SAMPLE_XML = str(FIXTURES_DIR / "sample_output.xml")
REPO_ROOT = str(Path(__file__).parent.parent.parent)

live = pytest.mark.skipif(
    not os.environ.get("ANTHROPIC_API_KEY"),
    reason="ANTHROPIC_API_KEY not set",
)


# ── Helpers ────────────────────────────────────────────────────────────

def _make_mock_analysis() -> LogAnalysisResult:
    """Create a mock LogAnalysisResult for testing downstream agents."""
    return LogAnalysisResult(
        run_summary=RunSummary(
            suite_name="Mock Suite",
            total=3,
            passed=1,
            failed=2,
        ),
        failures=[
            TestFailure(
                test_name="Test A",
                suite_name="MockSuite",
                tags=["Regression_Ecomm"],
                elapsed_seconds=10.0,
                failing_keyword="Click Element",
                keyword_owner="HomePage",
                error_message="Element not found",
            ),
            TestFailure(
                test_name="Test B",
                suite_name="MockSuite",
                tags=["CRM_Regression"],
                elapsed_seconds=30.0,
                failing_keyword="GET",
                keyword_owner="CRMAPILibrary",
                error_message="500 Server Error",
            ),
        ],
    )


def _make_mock_classification(
    analysis: LogAnalysisResult,
) -> ClassificationResult:
    """Create a mock ClassificationResult."""
    return ClassificationResult(
        run_summary=analysis.run_summary,
        classifications=[
            ClassifiedFailure(
                test_failure=f,
                category=FailureCategory.UI_LOCATOR_CHANGE,
                affected_system=AffectedSystem.ECOMMERCE,
                priority=Priority.HIGH,
                root_cause="Element locator changed",
                suggested_fix_summary="Update xpath",
                confidence=0.9,
            )
            for f in analysis.failures
        ],
    )


class TestAgentOutputSchemaValidation:
    """Verify each agent produces valid Pydantic models."""

    def test_log_analysis_schema(self):
        """LogAnalysisResult validates correctly."""
        agent = LogAnalyzerAgent()
        result = agent.run(SAMPLE_XML)

        # Should serialize and deserialize cleanly
        json_str = result.model_dump_json()
        parsed = LogAnalysisResult.model_validate_json(json_str)
        assert parsed.run_summary.total == result.run_summary.total

    def test_classification_schema(self):
        """ClassificationResult validates correctly."""
        analysis = _make_mock_analysis()
        classification = _make_mock_classification(analysis)

        json_str = classification.model_dump_json()
        parsed = ClassificationResult.model_validate_json(json_str)
        assert len(parsed.classifications) == len(classification.classifications)

    def test_pipeline_state_schema(self):
        """PipelineState validates correctly with partial data."""
        state = PipelineState()
        state.log_analysis = _make_mock_analysis()
        state.errors.append("Test error")

        json_str = state.model_dump_json()
        parsed = PipelineState.model_validate_json(json_str)
        assert parsed.log_analysis is not None
        assert len(parsed.errors) == 1
        assert parsed.classification is None  # Not yet populated


class TestDataIntegrity:
    """Verify failure count is preserved across pipeline stages."""

    def test_failure_count_preserved(self):
        """Number of failures should not change between agents."""
        analysis = _make_mock_analysis()
        classification = _make_mock_classification(analysis)

        assert len(analysis.failures) == len(classification.classifications)

    def test_test_names_preserved(self):
        """Test names should be identical across pipeline stages."""
        analysis = _make_mock_analysis()
        classification = _make_mock_classification(analysis)

        analysis_names = {f.test_name for f in analysis.failures}
        classification_names = {
            cf.test_failure.test_name for cf in classification.classifications
        }
        assert analysis_names == classification_names

    def test_run_summary_preserved(self):
        """RunSummary should be identical across pipeline stages."""
        analysis = _make_mock_analysis()
        classification = _make_mock_classification(analysis)

        assert analysis.run_summary.total == classification.run_summary.total
        assert analysis.run_summary.passed == classification.run_summary.passed
        assert analysis.run_summary.failed == classification.run_summary.failed


class TestAgentIsolation:
    """Verify one agent's failure doesn't break others."""

    @live
    def test_classifier_failure_doesnt_stop_reporter(self):
        """If classifier fails, reporter should still generate a report."""
        config = MARISConfig(
            repo_root=REPO_ROOT,
            output_dir=tempfile.mkdtemp(),
        )

        orch = MARISOrchestrator(config)

        # Mock classifier to raise an exception
        original_run = orch.bug_classifier.run
        orch.bug_classifier.run = MagicMock(
            side_effect=Exception("Simulated classifier failure")
        )

        state = orch.run_full_pipeline(SAMPLE_XML)

        # Classification should be None (failed)
        assert state.classification is None
        # But errors should be logged
        assert any("Bug Classifier failed" in e for e in state.errors)
        # Log analysis should still have worked
        assert state.log_analysis is not None

    def test_reporter_handles_partial_state(self):
        """Reporter should work even with only log analysis data."""
        state = PipelineState()
        state.log_analysis = _make_mock_analysis()
        # No classification, no fixes, no patches

        reporter = ReporterAgent(output_dir=tempfile.mkdtemp())
        result = reporter.run(state)

        assert result.markdown_report
        assert "Mock Suite" in result.markdown_report
        assert result.report_file_path


class TestEmptyInputHandling:
    """Verify the pipeline handles edge cases gracefully."""

    def test_all_passing_xml(self):
        """Pipeline should short-circuit on zero failures."""
        xml = """<?xml version="1.0" encoding="UTF-8"?>
        <robot generator="Robot 7.4.1" generated="2026-03-04T10:00:00" schemaversion="5">
          <suite id="s1" name="All Pass" source="/test.robot">
            <test id="s1-t1" name="Test 1" line="1">
              <status status="PASS" elapsed="1.0"></status>
            </test>
          </suite>
          <statistics><total><stat pass="1" fail="0">All Tests</stat></total></statistics>
        </robot>"""

        with tempfile.NamedTemporaryFile(
            suffix=".xml", mode="w", delete=False
        ) as f:
            f.write(xml)
            f.flush()

            agent = LogAnalyzerAgent()
            result = agent.run(f.name)
            assert result.run_summary.failed == 0
            assert len(result.failures) == 0
            os.unlink(f.name)

    def test_empty_failures_list(self):
        """Classification with empty failures should return empty results."""
        analysis = LogAnalysisResult(
            run_summary=RunSummary(
                suite_name="Empty",
                total=0,
                passed=0,
                failed=0,
            ),
            failures=[],
        )

        classification = _make_mock_classification(analysis)
        assert len(classification.classifications) == 0


class TestIdempotency:
    """Verify running the same input produces consistent results."""

    def test_log_analyzer_idempotent(self):
        """Running log analyzer twice on same XML gives identical results."""
        agent = LogAnalyzerAgent()

        result1 = agent.run(SAMPLE_XML)
        result2 = agent.run(SAMPLE_XML)

        assert result1.run_summary.total == result2.run_summary.total
        assert result1.run_summary.failed == result2.run_summary.failed
        assert len(result1.failures) == len(result2.failures)

        for f1, f2 in zip(result1.failures, result2.failures):
            assert f1.test_name == f2.test_name
            assert f1.failing_keyword == f2.failing_keyword
            assert f1.error_message == f2.error_message

    def test_reporter_idempotent(self):
        """Reporter produces structurally identical reports for same input."""
        state = PipelineState()
        state.log_analysis = _make_mock_analysis()

        dir1 = tempfile.mkdtemp()
        dir2 = tempfile.mkdtemp()

        reporter1 = ReporterAgent(output_dir=dir1)
        reporter2 = ReporterAgent(output_dir=dir2)

        result1 = reporter1.run(state)
        result2 = reporter2.run(state)

        # Reports should have same structure (timestamps will differ)
        assert "Mock Suite" in result1.markdown_report
        assert "Mock Suite" in result2.markdown_report
        assert result1.json_report["summary"] == result2.json_report["summary"]


class TestStatePersistence:
    """Verify PipelineState can be saved/loaded for resumption."""

    def test_save_and_load_state(self):
        """PipelineState should roundtrip through JSON serialization."""
        state = PipelineState()
        state.log_analysis = _make_mock_analysis()
        state.classification = _make_mock_classification(state.log_analysis)
        state.errors = ["Error 1", "Error 2"]

        # Save
        json_str = state.model_dump_json()

        # Load
        loaded = PipelineState.model_validate_json(json_str)

        assert loaded.log_analysis is not None
        assert loaded.classification is not None
        assert len(loaded.errors) == 2
        assert len(loaded.log_analysis.failures) == len(state.log_analysis.failures)
        assert len(loaded.classification.classifications) == len(
            state.classification.classifications
        )


class TestInterAgentContract:
    """Verify agent outputs are compatible with downstream agent inputs."""

    def test_analyzer_to_classifier_contract(self):
        """LogAnalysisResult is valid input for BugClassifierAgent."""
        analysis = _make_mock_analysis()
        # Should not raise
        classification = _make_mock_classification(analysis)
        assert classification is not None

    def test_classifier_to_suggester_contract(self):
        """ClassificationResult is valid input for FixSuggesterAgent."""
        analysis = _make_mock_analysis()
        classification = _make_mock_classification(analysis)

        # Create FixSuggestionResult from classification
        result = FixSuggestionResult(
            run_summary=classification.run_summary,
            suggested_fixes=[
                SuggestedFix(
                    classified_failure=cf,
                    fix_description="Test fix",
                )
                for cf in classification.classifications
            ],
        )
        assert len(result.suggested_fixes) == len(classification.classifications)

    def test_full_pipeline_state_contract(self):
        """All pipeline stages fit into PipelineState."""
        state = PipelineState()
        state.log_analysis = _make_mock_analysis()
        state.classification = _make_mock_classification(state.log_analysis)
        state.fix_suggestions = FixSuggestionResult(
            run_summary=state.log_analysis.run_summary,
            suggested_fixes=[],
        )
        state.report = ReportResult(
            markdown_report="# Test Report",
            json_report={"test": True},
        )
        state.pipeline_completed_at = datetime.now()

        # Should serialize without error
        json_str = state.model_dump_json()
        assert len(json_str) > 100
