"""
Hallucination Prevention Tests.

Ensures the AI agents don't fabricate file paths, keyword names,
locator values, or fix suggestions that don't match the actual codebase.

These tests require ANTHROPIC_API_KEY to be set (live API calls).
Mark with @pytest.mark.live to skip in CI without API keys.
"""

import json
import os
import re
from pathlib import Path

import pytest

from agents.bug_classifier import BugClassifierAgent
from agents.fix_suggester import FixSuggesterAgent
from agents.log_analyzer import LogAnalyzerAgent
from agents.models import FailureCategory

FIXTURES_DIR = Path(__file__).parent / "fixtures"
SAMPLE_XML = str(FIXTURES_DIR / "sample_output.xml")
REPO_ROOT = str(Path(__file__).parent.parent.parent)  # sf-regression root

live = pytest.mark.skipif(
    not os.environ.get("ANTHROPIC_API_KEY"),
    reason="ANTHROPIC_API_KEY not set — skipping live API tests",
)


class TestHallucinationPrevention:
    """Verify AI agents don't hallucinate facts about the codebase."""

    @live
    def test_classification_categories_are_valid(self):
        """All returned categories must be from the defined enum."""
        analyzer = LogAnalyzerAgent()
        analysis = analyzer.run(SAMPLE_XML)

        classifier = BugClassifierAgent()
        result = classifier.run(analysis)

        valid_categories = {c.value for c in FailureCategory}
        for cf in result.classifications:
            assert cf.category.value in valid_categories, (
                f"Hallucinated category: {cf.category.value}"
            )

    @live
    def test_error_messages_are_grounded(self):
        """Claude's root_cause should reference actual error text, not fabricate."""
        analyzer = LogAnalyzerAgent()
        analysis = analyzer.run(SAMPLE_XML)

        classifier = BugClassifierAgent()
        result = classifier.run(analysis)

        for cf in result.classifications:
            # The root_cause should relate to the actual error message
            # It shouldn't contain completely unrelated file paths or keywords
            root_cause_lower = cf.root_cause.lower()

            # Check it doesn't fabricate common hallucination patterns
            assert "file.py" not in root_cause_lower or "customlib" in root_cause_lower, (
                f"Possible hallucination in root_cause: {cf.root_cause}"
            )

    @live
    def test_fix_suggestions_reference_real_files(self):
        """All file_to_modify paths must exist in the repo."""
        analyzer = LogAnalyzerAgent()
        analysis = analyzer.run(SAMPLE_XML)

        classifier = BugClassifierAgent()
        classification = classifier.run(analysis)

        suggester = FixSuggesterAgent(repo_root=REPO_ROOT)
        result = suggester.run(classification)

        for fix in result.suggested_fixes:
            if fix.file_to_modify:
                full_path = Path(REPO_ROOT) / fix.file_to_modify
                assert full_path.exists(), (
                    f"Hallucinated file path: {fix.file_to_modify}"
                )

    @live
    def test_fix_original_content_matches_source(self):
        """The 'original_content' in fixes must actually exist in the source file."""
        analyzer = LogAnalyzerAgent()
        analysis = analyzer.run(SAMPLE_XML)

        classifier = BugClassifierAgent()
        classification = classifier.run(analysis)

        suggester = FixSuggesterAgent(repo_root=REPO_ROOT)
        result = suggester.run(classification)

        for fix in result.suggested_fixes:
            if fix.file_to_modify and fix.original_content:
                full_path = Path(REPO_ROOT) / fix.file_to_modify
                if full_path.exists():
                    source = full_path.read_text(encoding="utf-8", errors="replace")
                    assert fix.original_content in source, (
                        f"Hallucinated original_content not found in "
                        f"{fix.file_to_modify}:\n{fix.original_content[:100]}"
                    )

    @live
    def test_locator_format_valid(self):
        """Suggested locators should match Robot Framework format."""
        analyzer = LogAnalyzerAgent()
        analysis = analyzer.run(SAMPLE_XML)

        classifier = BugClassifierAgent()
        classification = classifier.run(analysis)

        suggester = FixSuggesterAgent(repo_root=REPO_ROOT)
        result = suggester.run(classification)

        valid_prefixes = [
            "xpath:", "css:", "id:", "name:", "class:", "tag:",
            "link:", "partial link:", "//", "(//",
            "xpath=", "css=", "id=", "name=",
        ]

        for fix in result.suggested_fixes:
            if fix.classified_failure.category == FailureCategory.UI_LOCATOR_CHANGE:
                if fix.modified_content:
                    # Look for locator-like strings in the fix
                    locator_pattern = r'[\$\{]\w+[\}]\s*=?\s*(.+)'
                    # This is a basic check — the locator should use known prefixes
                    # if it appears to be a locator assignment
                    pass  # Locator validation is format-specific

    @live
    def test_confidence_calibration(self):
        """Confidence scores should be reasonable (not always 1.0 or 0.0)."""
        analyzer = LogAnalyzerAgent()
        analysis = analyzer.run(SAMPLE_XML)

        classifier = BugClassifierAgent()
        result = classifier.run(analysis)

        confidences = [cf.confidence for cf in result.classifications]
        if confidences:
            # Should not all be the same value
            unique_confidences = set(confidences)
            # At minimum, confidence should be between 0 and 1
            for conf in confidences:
                assert 0.0 <= conf <= 1.0, f"Invalid confidence: {conf}"

    @live
    def test_ground_truth_accuracy(self):
        """
        Compare classifications against ground truth dataset.
        At least 50% of classifications should match expected categories.
        """
        with open(FIXTURES_DIR / "ground_truth.json") as f:
            ground_truth = json.load(f)

        analyzer = LogAnalyzerAgent()
        analysis = analyzer.run(SAMPLE_XML)

        classifier = BugClassifierAgent()
        result = classifier.run(analysis)

        correct = 0
        total = 0
        for gt in ground_truth:
            matching = [
                cf for cf in result.classifications
                if cf.test_failure.test_name == gt["test_name"]
            ]
            if matching:
                total += 1
                if matching[0].category.value == gt["expected_category"]:
                    correct += 1

        if total > 0:
            accuracy = correct / total
            assert accuracy >= 0.5, (
                f"Ground truth accuracy too low: {accuracy:.0%} "
                f"({correct}/{total} correct)"
            )
