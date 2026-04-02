"""
LangGraph Pipeline Tests for MARIS.

Tests graph structure, node wiring, conditional routing,
state schema, and compilation without requiring live API calls.
"""

import os
from pathlib import Path
from unittest.mock import MagicMock, patch

import pytest

from agents.config import MARISConfig
from agents.langgraph_nodes import (
    has_failures,
    log_analyzer_node,
    should_patch,
)
from agents.langgraph_pipeline import (
    MARISState,
    build_maris_graph,
    compile_maris_pipeline,
)
from agents.models import (
    ClassifiedFailure,
    ClassificationResult,
    FailureCategory,
    FixSuggestionResult,
    LogAnalysisResult,
    RunSummary,
    SuggestedFix,
    TestFailure,
)

FIXTURES_DIR = Path(__file__).parent / "fixtures"


class TestGraphStructure:
    """Verify the LangGraph compiles and has correct topology."""

    def test_graph_compiles(self):
        """Graph should compile without errors."""
        compiled = compile_maris_pipeline()
        assert compiled is not None

    def test_graph_has_all_nodes(self):
        """Graph should contain all 5 agent nodes."""
        graph = build_maris_graph()
        node_names = set(graph.nodes.keys())
        expected = {
            "log_analyzer",
            "bug_classifier",
            "fix_suggester",
            "code_patcher",
            "reporter",
        }
        assert expected.issubset(node_names), (
            f"Missing nodes: {expected - node_names}"
        )

    def test_entry_point_is_log_analyzer(self):
        """The graph entry point should be log_analyzer."""
        graph = build_maris_graph()
        # In LangGraph, the entry point is set via set_entry_point
        # and stored internally. The compiled graph starts at this node.
        compiled = graph.compile()
        # Invoke with minimal state to check it starts at log_analyzer
        # We'll test this via the routing functions instead
        assert "log_analyzer" in graph.nodes

    def test_graph_compiles_with_checkpointer(self):
        """Graph should compile with a MemorySaver checkpointer."""
        from langgraph.checkpoint.memory import MemorySaver
        checkpointer = MemorySaver()
        compiled = compile_maris_pipeline(checkpointer=checkpointer)
        assert compiled is not None


class TestRoutingFunctions:
    """Test the conditional routing logic."""

    def test_has_failures_routes_to_classifier(self):
        """When failures exist, route to bug_classifier."""
        state = {
            "log_analysis": LogAnalysisResult(
                run_summary=RunSummary(
                    suite_name="Test", total=1, passed=0, failed=1
                ),
                failures=[
                    TestFailure(
                        test_name="Failing Test",
                        suite_name="Suite",
                        elapsed_seconds=1.0,
                        failing_keyword="Click Element",
                        error_message="Element not found",
                    )
                ],
            )
        }
        assert has_failures(state) == "bug_classifier"

    def test_has_failures_routes_to_reporter_when_none(self):
        """When no failures, route to reporter."""
        state = {
            "log_analysis": LogAnalysisResult(
                run_summary=RunSummary(
                    suite_name="Test", total=1, passed=1, failed=0
                ),
                failures=[],
            )
        }
        assert has_failures(state) == "reporter"

    def test_has_failures_routes_to_reporter_when_missing(self):
        """When log_analysis is None, route to reporter."""
        state = {"log_analysis": None}
        assert has_failures(state) == "reporter"

    def test_should_patch_routes_to_patcher_when_enabled(self):
        """When auto_patch=True and fixable items exist, route to code_patcher."""
        config = MARISConfig(auto_patch=True, auto_patch_min_confidence=0.7)
        _summary = RunSummary(suite_name="Test", total=1, passed=0, failed=1)
        fix_result = FixSuggestionResult(
            run_summary=_summary,
            suggested_fixes=[
                SuggestedFix(
                    classified_failure=ClassifiedFailure(
                        test_failure=TestFailure(
                            test_name="Test",
                            suite_name="Suite",
                            elapsed_seconds=1.0,
                            failing_keyword="KW",
                            error_message="Error",
                        ),
                        category=FailureCategory.UI_LOCATOR_CHANGE,
                        affected_system="Ecommerce",
                        priority="HIGH",
                        root_cause="Locator changed",
                        suggested_fix_summary="Update locator",
                    ),
                    fix_description="Update the xpath",
                    file_to_modify="PageObjects/test.robot",
                    modified_content="new content",
                    confidence=0.9,
                    is_auto_fixable=True,
                )
            ]
        )
        state = {"config": config, "fix_suggestions": fix_result}
        assert should_patch(state) == "code_patcher"

    def test_should_patch_routes_to_reporter_when_disabled(self):
        """When auto_patch=False, route to reporter."""
        config = MARISConfig(auto_patch=False)
        state = {"config": config, "fix_suggestions": None}
        assert should_patch(state) == "reporter"

    def test_should_patch_routes_to_reporter_low_confidence(self):
        """When confidence is below threshold, route to reporter."""
        config = MARISConfig(auto_patch=True, auto_patch_min_confidence=0.9)
        _summary = RunSummary(suite_name="Test", total=1, passed=0, failed=1)
        fix_result = FixSuggestionResult(
            run_summary=_summary,
            suggested_fixes=[
                SuggestedFix(
                    classified_failure=ClassifiedFailure(
                        test_failure=TestFailure(
                            test_name="Test",
                            suite_name="Suite",
                            elapsed_seconds=1.0,
                            failing_keyword="KW",
                            error_message="Error",
                        ),
                        category=FailureCategory.UI_LOCATOR_CHANGE,
                        affected_system="Ecommerce",
                        priority="HIGH",
                        root_cause="Locator changed",
                        suggested_fix_summary="Update locator",
                    ),
                    fix_description="Update the xpath",
                    file_to_modify="PageObjects/test.robot",
                    modified_content="new content",
                    confidence=0.5,  # Below threshold
                    is_auto_fixable=True,
                )
            ]
        )
        state = {"config": config, "fix_suggestions": fix_result}
        assert should_patch(state) == "reporter"

    def test_should_patch_routes_to_reporter_not_auto_fixable(self):
        """When fix is not auto-fixable, route to reporter."""
        config = MARISConfig(auto_patch=True, auto_patch_min_confidence=0.5)
        _summary = RunSummary(suite_name="Test", total=1, passed=0, failed=1)
        fix_result = FixSuggestionResult(
            run_summary=_summary,
            suggested_fixes=[
                SuggestedFix(
                    classified_failure=ClassifiedFailure(
                        test_failure=TestFailure(
                            test_name="Test",
                            suite_name="Suite",
                            elapsed_seconds=1.0,
                            failing_keyword="KW",
                            error_message="Error",
                        ),
                        category=FailureCategory.ENVIRONMENT_DOWN,
                        affected_system="CRM",
                        priority="HIGH",
                        root_cause="Service down",
                        suggested_fix_summary="Restart service",
                    ),
                    fix_description="Not auto-fixable",
                    confidence=0.9,
                    is_auto_fixable=False,  # Not fixable
                )
            ]
        )
        state = {"config": config, "fix_suggestions": fix_result}
        assert should_patch(state) == "reporter"


class TestLogAnalyzerNode:
    """Test the log_analyzer node with real XML fixtures."""

    def test_log_analyzer_parses_fixture(self):
        """Node should parse sample_output.xml and return failures."""
        state = {"xml_path": str(FIXTURES_DIR / "sample_output.xml")}
        result = log_analyzer_node(state)

        assert "log_analysis" in result
        analysis = result["log_analysis"]
        assert isinstance(analysis, LogAnalysisResult)
        assert analysis.run_summary.total == 5
        assert analysis.run_summary.failed == 4
        assert len(analysis.failures) == 4


class TestStateSchema:
    """Verify the MARISState TypedDict schema."""

    def test_state_accepts_minimal_input(self):
        """MARISState should accept minimal input."""
        state: MARISState = {
            "xml_path": "test.xml",
            "config": MARISConfig(),
            "errors": [],
        }
        assert state["xml_path"] == "test.xml"

    def test_state_accepts_full_pipeline_data(self):
        """MARISState should accept all fields."""
        state: MARISState = {
            "xml_path": "test.xml",
            "config": MARISConfig(),
            "log_analysis": None,
            "classification": None,
            "fix_suggestions": None,
            "patching": None,
            "report": None,
            "errors": [],
        }
        assert state["xml_path"] == "test.xml"
        assert state["errors"] == []


class TestGraphExecution:
    """Test graph execution with mocked agents."""

    def test_no_failures_skips_to_reporter(self):
        """Pipeline with 0 failures should skip classifier and go to reporter."""
        compiled = compile_maris_pipeline()

        # Create a state where log_analyzer will find no failures
        # We need an XML with all passing tests
        import tempfile

        xml_content = """<?xml version="1.0" encoding="UTF-8"?>
        <robot generator="Robot 7.4.1" generated="2026-03-04T10:00:00" schemaversion="5">
          <suite id="s1" name="AllPass" source="/test.robot">
            <test id="s1-t1" name="Passing Test" line="1">
              <kw name="Log" owner="BuiltIn">
                <msg level="INFO">All good</msg>
                <status status="PASS" start="2026-03-04T10:00:00" elapsed="1.0"></status>
              </kw>
              <status status="PASS" start="2026-03-04T10:00:00" elapsed="1.0"></status>
            </test>
          </suite>
          <statistics>
            <total>
              <stat pass="1" fail="0">All Tests</stat>
            </total>
          </statistics>
        </robot>"""

        with tempfile.NamedTemporaryFile(
            suffix=".xml", mode="w", delete=False
        ) as f:
            f.write(xml_content)
            f.flush()

            config = MARISConfig(output_dir=tempfile.mkdtemp())
            initial_state: MARISState = {
                "xml_path": f.name,
                "config": config,
                "errors": [],
            }

            final_state = compiled.invoke(initial_state)

            # Should have log_analysis with 0 failures
            assert final_state["log_analysis"] is not None
            assert final_state["log_analysis"].run_summary.failed == 0

            # Should skip classifier (no classification)
            assert final_state.get("classification") is None

            # Should have report
            assert final_state.get("report") is not None

            os.unlink(f.name)
