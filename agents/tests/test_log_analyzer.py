"""
Tests for Agent 1: Log Analyzer.

Validates XML parsing, failure extraction, and edge cases.
"""

import os
import tempfile
from pathlib import Path

import pytest

from agents.log_analyzer import LogAnalyzerAgent
from agents.models import LogAnalysisResult

FIXTURES_DIR = Path(__file__).parent / "fixtures"
SAMPLE_XML = str(FIXTURES_DIR / "sample_output.xml")


class TestLogAnalyzer:
    """Unit tests for the Log Analyzer agent."""

    def test_parse_sample_output(self):
        """Parses sample output.xml and extracts correct failure count."""
        agent = LogAnalyzerAgent()
        result = agent.run(SAMPLE_XML)

        assert isinstance(result, LogAnalysisResult)
        assert result.run_summary.total == 5
        assert result.run_summary.passed == 1
        assert result.run_summary.failed == 4
        assert len(result.failures) == 4

    def test_failure_names_extracted(self):
        """All failure test names are correctly extracted."""
        agent = LogAnalyzerAgent()
        result = agent.run(SAMPLE_XML)

        names = [f.test_name for f in result.failures]
        assert "Verify Customer Registration As Homeowner In Ecomm Through Guest Checkout" in names
        assert "Verify Customer Registration As Pro In Ecomm Through Guest Checkout" in names
        assert "Verify Customer Data In Salesforce After Creation" in names
        assert "Verify Customer Newsletter Signup" in names

    def test_deepest_keyword_found(self):
        """The deepest failing keyword is identified, not just the top-level."""
        agent = LogAnalyzerAgent()
        result = agent.run(SAMPLE_XML)

        # First failure should find "Find Element" as the deepest keyword
        homeowner_failure = next(
            f for f in result.failures
            if "Homeowner" in f.test_name
        )
        assert homeowner_failure.failing_keyword == "Find Element"

    def test_keyword_owner_extracted(self):
        """Keyword owner (source file) is captured for each failure."""
        agent = LogAnalyzerAgent()
        result = agent.run(SAMPLE_XML)

        crm_failure = next(
            f for f in result.failures
            if "Pro" in f.test_name
        )
        assert crm_failure.keyword_owner == "RequestsLibrary"

    def test_error_message_extracted(self):
        """Error messages from the deepest keyword are captured."""
        agent = LogAnalyzerAgent()
        result = agent.run(SAMPLE_XML)

        homeowner_failure = next(
            f for f in result.failures
            if "Homeowner" in f.test_name
        )
        assert "dwfrm_newsletter_firstname" in homeowner_failure.error_message

    def test_tags_extracted(self):
        """Test tags are correctly extracted."""
        agent = LogAnalyzerAgent()
        result = agent.run(SAMPLE_XML)

        homeowner_failure = next(
            f for f in result.failures
            if "Homeowner" in f.test_name
        )
        assert "Regression_Ecomm" in homeowner_failure.tags
        assert "Smoke_Suite" in homeowner_failure.tags

    def test_passing_tests_excluded(self):
        """Passing tests are not included in failures."""
        agent = LogAnalyzerAgent()
        result = agent.run(SAMPLE_XML)

        names = [f.test_name for f in result.failures]
        assert "Verify Successful Customer Registration" not in names

    def test_all_passing_output(self):
        """Handles output.xml with zero failures."""
        xml = """<?xml version="1.0" encoding="UTF-8"?>
        <robot generator="Robot 7.4.1" generated="2026-03-04T10:00:00" schemaversion="5">
          <suite id="s1" name="All Pass" source="/test.robot">
            <test id="s1-t1" name="Test 1" line="1">
              <status status="PASS" start="2026-03-04T10:00:00" elapsed="1.0"></status>
            </test>
          </suite>
          <statistics><total><stat pass="1" fail="0" skip="0">All Tests</stat></total></statistics>
        </robot>"""
        with tempfile.NamedTemporaryFile(suffix=".xml", mode="w", delete=False) as f:
            f.write(xml)
            f.flush()
            agent = LogAnalyzerAgent()
            result = agent.run(f.name)
            assert result.run_summary.failed == 0
            assert len(result.failures) == 0
            os.unlink(f.name)

    def test_nonexistent_file_exits(self):
        """Exits gracefully when file doesn't exist."""
        agent = LogAnalyzerAgent()
        with pytest.raises(SystemExit):
            agent.run("/nonexistent/output.xml")

    def test_elapsed_seconds_parsed(self):
        """Elapsed time is correctly parsed as float."""
        agent = LogAnalyzerAgent()
        result = agent.run(SAMPLE_XML)

        for failure in result.failures:
            assert isinstance(failure.elapsed_seconds, float)
            assert failure.elapsed_seconds >= 0

    def test_result_serializable(self):
        """LogAnalysisResult can be serialized to JSON."""
        agent = LogAnalyzerAgent()
        result = agent.run(SAMPLE_XML)
        json_str = result.model_dump_json()
        assert len(json_str) > 100

        # Roundtrip
        parsed = LogAnalysisResult.model_validate_json(json_str)
        assert parsed.run_summary.total == result.run_summary.total
        assert len(parsed.failures) == len(result.failures)
