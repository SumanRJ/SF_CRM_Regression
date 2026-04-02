"""
Agent 2: Bug Classifier

Takes structured failures from Agent 1 and classifies each one
using the Claude API with domain-specific prompts.
"""

import json
import re

import anthropic

from agents.models import (
    AffectedSystem,
    ClassificationResult,
    ClassifiedFailure,
    FailureCategory,
    LogAnalysisResult,
    Priority,
    TestFailure,
)
from agents.utils.terminal import BOLD, CYAN, GREEN, RED, YELLOW, c

from .prompts import CLASSIFIER_SYSTEM_PROMPT, build_classifier_user_message


def _format_failure_block(index: int, failure: TestFailure) -> str:
    """Format one failure for the Claude prompt."""
    return (
        f"=== FAILURE {index} ===\n"
        f"Test Name    : {failure.test_name}\n"
        f"Suite        : {failure.suite_name}\n"
        f"Tags         : {', '.join(failure.tags)}\n"
        f"Elapsed      : {failure.elapsed_seconds}s\n"
        f"Failing KW   : {failure.failing_keyword}"
        + (f" (from {failure.keyword_owner})" if failure.keyword_owner else "")
        + f"\nError Message: {failure.error_message}"
    )


def _extract_json_array(text: str) -> list[dict]:
    """Try to extract a JSON array from Claude's response text."""
    # Direct parse
    try:
        parsed = json.loads(text)
        if isinstance(parsed, list):
            return parsed
        if isinstance(parsed, dict):
            return [parsed]
    except json.JSONDecodeError:
        pass

    # Find JSON array in the text
    match = re.search(r"\[[\s\S]*\]", text)
    if match:
        try:
            return json.loads(match.group())
        except json.JSONDecodeError:
            pass

    return []


def _map_classification(
    raw: dict, failure: TestFailure
) -> ClassifiedFailure:
    """Map a raw JSON classification dict to a ClassifiedFailure model."""
    # Category
    raw_cat = raw.get("category", "UNKNOWN").upper()
    try:
        category = FailureCategory(raw_cat)
    except ValueError:
        category = FailureCategory.UNKNOWN

    # System
    raw_sys = raw.get("affected_system", "N/A")
    try:
        affected_system = AffectedSystem(raw_sys)
    except ValueError:
        affected_system = AffectedSystem.NA

    # Priority
    raw_pri = raw.get("priority", "MEDIUM").upper()
    try:
        priority = Priority(raw_pri)
    except ValueError:
        priority = Priority.MEDIUM

    return ClassifiedFailure(
        test_failure=failure,
        category=category,
        affected_system=affected_system,
        priority=priority,
        root_cause=raw.get("root_cause", "Unable to determine"),
        suggested_fix_summary=raw.get("suggested_fix_summary", "Manual investigation required"),
        confidence=float(raw.get("confidence", 0.5)),
    )


class BugClassifierAgent:
    """Agent 2: Classify test failures using Claude API."""

    def __init__(self, model: str = "claude-sonnet-4-20250514"):
        self.client = anthropic.Anthropic()
        self.model = model

    def run(
        self, analysis: LogAnalysisResult, batch_size: int = 10
    ) -> ClassificationResult:
        print(c("\n[Agent 2: Bug Classifier] Classifying failures...", CYAN, BOLD))

        if not analysis.failures:
            print(c("  No failures to classify.", GREEN))
            return ClassificationResult(
                run_summary=analysis.run_summary,
                classifications=[],
            )

        all_classifications: list[ClassifiedFailure] = []

        # Process in batches
        for batch_start in range(0, len(analysis.failures), batch_size):
            batch = analysis.failures[batch_start : batch_start + batch_size]
            batch_num = (batch_start // batch_size) + 1
            total_batches = (len(analysis.failures) + batch_size - 1) // batch_size

            print(
                c(f"  Batch {batch_num}/{total_batches} "
                  f"({len(batch)} failures)...", YELLOW)
            )

            # Build failure blocks
            failure_blocks = [
                _format_failure_block(batch_start + i + 1, f)
                for i, f in enumerate(batch)
            ]

            user_msg = build_classifier_user_message(
                suite_name=analysis.run_summary.suite_name,
                total=analysis.run_summary.total,
                passed=analysis.run_summary.passed,
                failed=analysis.run_summary.failed,
                failure_blocks=failure_blocks,
            )

            try:
                response = self.client.messages.create(
                    model=self.model,
                    max_tokens=4096,
                    temperature=0,
                    system=CLASSIFIER_SYSTEM_PROMPT,
                    messages=[{"role": "user", "content": user_msg}],
                )
                response_text = response.content[0].text

                # Parse classifications
                raw_classifications = _extract_json_array(response_text)

                for i, failure in enumerate(batch):
                    if i < len(raw_classifications):
                        classified = _map_classification(
                            raw_classifications[i], failure
                        )
                    else:
                        classified = ClassifiedFailure(
                            test_failure=failure,
                            category=FailureCategory.UNKNOWN,
                            affected_system=AffectedSystem.NA,
                            priority=Priority.MEDIUM,
                            root_cause="Classification response incomplete",
                            suggested_fix_summary="Manual investigation required",
                            confidence=0.0,
                        )
                    all_classifications.append(classified)

            except Exception as e:
                print(c(f"  Classification error: {e}", RED))
                # Fall back to UNKNOWN for this batch
                for failure in batch:
                    all_classifications.append(
                        ClassifiedFailure(
                            test_failure=failure,
                            category=FailureCategory.UNKNOWN,
                            affected_system=AffectedSystem.NA,
                            priority=Priority.MEDIUM,
                            root_cause=f"Error during classification: {e}",
                            suggested_fix_summary="Retry classification",
                            confidence=0.0,
                        )
                    )

        # Print summary
        print(c(f"\n  Classification complete:", GREEN, BOLD))
        cat_counts: dict[str, int] = {}
        for cf in all_classifications:
            cat_counts[cf.category.value] = cat_counts.get(cf.category.value, 0) + 1
        for cat, count in sorted(cat_counts.items()):
            print(f"    {cat}: {count}")

        return ClassificationResult(
            run_summary=analysis.run_summary,
            classifications=all_classifications,
        )
