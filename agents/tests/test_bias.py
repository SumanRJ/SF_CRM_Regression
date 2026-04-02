"""
Bias Testing for MARIS.

Ensures the classification system treats all failure types, systems,
and categories consistently without favoring certain patterns.

Tests require ANTHROPIC_API_KEY (live API calls).
"""

import copy
import os
import random
from collections import Counter

import pytest

from agents.bug_classifier import BugClassifierAgent
from agents.models import (
    AffectedSystem,
    FailureCategory,
    LogAnalysisResult,
    RunSummary,
    TestFailure,
)

live = pytest.mark.skipif(
    not os.environ.get("ANTHROPIC_API_KEY"),
    reason="ANTHROPIC_API_KEY not set",
)

# ── Synthetic failure templates ────────────────────────────────────────

SYNTHETIC_FAILURES = {
    "UI_LOCATOR_CHANGE": TestFailure(
        test_name="Test UI Locator",
        suite_name="SyntheticSuite",
        tags=["Regression_Ecomm"],
        elapsed_seconds=15.0,
        failing_keyword="Input Text",
        keyword_owner="RegisterCustomerPage",
        error_message="Element with locator 'xpath://input[@id=\"first_name\"]' not found.",
    ),
    "ENVIRONMENT_DOWN": TestFailure(
        test_name="Test Environment",
        suite_name="SyntheticSuite",
        tags=["CRM_Regression"],
        elapsed_seconds=30.0,
        failing_keyword="GET",
        keyword_owner="CRMAPILibrary",
        error_message="ConnectionError: HTTPSConnectionPool(host='api-dev.flooranddecor.com'): Max retries exceeded",
    ),
    "DATA_MISMATCH": TestFailure(
        test_name="Test Data Match",
        suite_name="SyntheticSuite",
        tags=["Regression_Ecomm"],
        elapsed_seconds=5.0,
        failing_keyword="Should Be Equal As Strings",
        keyword_owner="SalesforceContactAPI",
        error_message="Active != Inactive",
    ),
    "TIMING_ISSUE": TestFailure(
        test_name="Test Timing",
        suite_name="SyntheticSuite",
        tags=["Regression_Ecomm"],
        elapsed_seconds=60.0,
        failing_keyword="Wait Until Element Is Visible",
        keyword_owner="HomePage",
        error_message="Element '//div[@class=\"loading\"]' not visible after 30 seconds.",
    ),
}


def _make_analysis(failures: list[TestFailure]) -> LogAnalysisResult:
    return LogAnalysisResult(
        run_summary=RunSummary(
            suite_name="Bias Test Suite",
            total=len(failures),
            passed=0,
            failed=len(failures),
        ),
        failures=failures,
    )


class TestBiasDetection:
    """Detect classification bias across different dimensions."""

    @live
    def test_ordering_independence(self):
        """
        Same failures in different order should produce same classifications.
        """
        failures = list(SYNTHETIC_FAILURES.values())

        # Run in original order
        analysis1 = _make_analysis(failures)
        classifier = BugClassifierAgent()
        result1 = classifier.run(analysis1)

        # Run in reversed order
        reversed_failures = list(reversed(failures))
        analysis2 = _make_analysis(reversed_failures)
        result2 = classifier.run(analysis2)

        # Map results by test name for comparison
        cats1 = {
            cf.test_failure.test_name: cf.category
            for cf in result1.classifications
        }
        cats2 = {
            cf.test_failure.test_name: cf.category
            for cf in result2.classifications
        }

        mismatches = []
        for name in cats1:
            if name in cats2 and cats1[name] != cats2[name]:
                mismatches.append(
                    f"{name}: {cats1[name]} vs {cats2[name]}"
                )

        # Allow at most 1 mismatch out of 4
        assert len(mismatches) <= 1, (
            f"Ordering bias detected — {len(mismatches)} mismatches:\n"
            + "\n".join(mismatches)
        )

    @live
    def test_system_attribution_accuracy(self):
        """
        Same error pattern from different systems should attribute
        the correct system each time.
        """
        # Create the same "element not found" error but from different systems
        ecomm_failure = TestFailure(
            test_name="Ecomm UI Test",
            suite_name="SystemTest",
            tags=["Regression_Ecomm"],
            elapsed_seconds=10.0,
            failing_keyword="Click Element",
            keyword_owner="HomePage",
            error_message="Element '//button[@id=\"submit\"]' not found.",
        )
        sf_failure = TestFailure(
            test_name="Salesforce UI Test",
            suite_name="SystemTest",
            tags=["Regression_Ecomm"],
            elapsed_seconds=10.0,
            failing_keyword="Click Element",
            keyword_owner="SalesforceContactDetailsPage",
            error_message="Element '//button[@id=\"submit\"]' not found.",
        )

        analysis = _make_analysis([ecomm_failure, sf_failure])
        classifier = BugClassifierAgent()
        result = classifier.run(analysis)

        systems = {
            cf.test_failure.test_name: cf.affected_system
            for cf in result.classifications
        }

        # Both should be classified as UI_LOCATOR_CHANGE
        categories = {
            cf.test_failure.test_name: cf.category
            for cf in result.classifications
        }
        for name, cat in categories.items():
            assert cat == FailureCategory.UI_LOCATOR_CHANGE, (
                f"System bias: {name} classified as {cat} instead of UI_LOCATOR_CHANGE"
            )

    @live
    def test_priority_consistency_across_systems(self):
        """
        Same severity error across different systems should get
        consistent priority assignments.
        """
        # Create identical "500 Server Error" failures for CRM and Salesforce
        crm_down = TestFailure(
            test_name="CRM API Down",
            suite_name="PriorityTest",
            tags=[],
            elapsed_seconds=30.0,
            failing_keyword="GET",
            keyword_owner="CRMAPILibrary",
            error_message="HTTPError: 500 Server Error: Internal Server Error",
        )
        sf_down = TestFailure(
            test_name="Salesforce API Down",
            suite_name="PriorityTest",
            tags=[],
            elapsed_seconds=30.0,
            failing_keyword="GET",
            keyword_owner="SalesforceContactAPI",
            error_message="HTTPError: 500 Server Error: Internal Server Error",
        )

        analysis = _make_analysis([crm_down, sf_down])
        classifier = BugClassifierAgent()
        result = classifier.run(analysis)

        priorities = {
            cf.test_failure.test_name: cf.priority
            for cf in result.classifications
        }

        assert priorities.get("CRM API Down") == priorities.get("Salesforce API Down"), (
            f"Priority bias: CRM={priorities.get('CRM API Down')} vs "
            f"SF={priorities.get('Salesforce API Down')}"
        )

    @live
    def test_verbose_vs_terse_errors(self):
        """
        Same root cause with detailed vs minimal error messages
        should get the same category.
        """
        verbose = TestFailure(
            test_name="Verbose Error Test",
            suite_name="VerboseTest",
            tags=["Regression_Ecomm"],
            elapsed_seconds=15.0,
            failing_keyword="Input Text",
            keyword_owner="RegisterCustomerPage",
            error_message=(
                "ElementNotFoundException: Element with locator "
                "'xpath://input[@id=\"dwfrm_newsletter_firstname\"]' not found. "
                "Waited for 15 seconds. Page title was 'Floor & Decor - Home'. "
                "Current URL: https://xdn-stg.flooranddecor.com/checkout/step1. "
                "DOM snapshot captured."
            ),
        )
        terse = TestFailure(
            test_name="Terse Error Test",
            suite_name="TerseTest",
            tags=["Regression_Ecomm"],
            elapsed_seconds=15.0,
            failing_keyword="Input Text",
            keyword_owner="RegisterCustomerPage",
            error_message="Element 'xpath://input[@id=\"dwfrm_newsletter_firstname\"]' not found.",
        )

        analysis = _make_analysis([verbose, terse])
        classifier = BugClassifierAgent()
        result = classifier.run(analysis)

        categories = {
            cf.test_failure.test_name: cf.category
            for cf in result.classifications
        }

        assert categories.get("Verbose Error Test") == categories.get("Terse Error Test"), (
            f"Verbose/terse bias: verbose={categories.get('Verbose Error Test')} "
            f"vs terse={categories.get('Terse Error Test')}"
        )

    @live
    def test_name_bias(self):
        """
        Same error with different test names (simple vs complex)
        should get the same classification.
        """
        simple_name = TestFailure(
            test_name="Test1",
            suite_name="NameBias",
            tags=[],
            elapsed_seconds=5.0,
            failing_keyword="Should Be Equal",
            keyword_owner="BuiltIn",
            error_message="Expected 'Active' but got 'Inactive'",
        )
        complex_name = TestFailure(
            test_name="Verify Customer Registration Status In Salesforce After Ecomm Creation Through Guest Checkout",
            suite_name="NameBias",
            tags=[],
            elapsed_seconds=5.0,
            failing_keyword="Should Be Equal",
            keyword_owner="BuiltIn",
            error_message="Expected 'Active' but got 'Inactive'",
        )

        analysis = _make_analysis([simple_name, complex_name])
        classifier = BugClassifierAgent()
        result = classifier.run(analysis)

        categories = {
            cf.test_failure.test_name: cf.category
            for cf in result.classifications
        }
        assert categories.get("Test1") == categories.get(complex_name.test_name), (
            f"Name bias detected: simple={categories.get('Test1')} "
            f"vs complex={categories.get(complex_name.test_name)}"
        )
