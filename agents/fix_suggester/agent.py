"""
Agent 3: Fix Suggester

For each classified failure, reads the relevant source file and uses Claude
to suggest a specific fix with actual code changes.
"""

import json
import re

import anthropic

from agents.models import (
    ClassificationResult,
    ClassifiedFailure,
    FailureCategory,
    FixSuggestionResult,
    SourceFileContext,
    SuggestedFix,
)
from agents.utils.terminal import BOLD, CYAN, DIM, GREEN, RED, YELLOW, c

from .source_reader import SourceReader

# Categories that can potentially be auto-fixed
AUTO_FIXABLE_CATEGORIES = {
    FailureCategory.UI_LOCATOR_CHANGE,
    FailureCategory.TIMING_ISSUE,
    FailureCategory.DATA_MISMATCH,
}

FIX_SYSTEM_PROMPT = """\
You are an expert Robot Framework engineer for Floor & Decor's test suite.

Given a test failure and the source code of the failing keyword's file,
suggest a SPECIFIC code fix. You must respond with valid JSON only.

Response schema:
{
  "fix_description": "What the fix does and why",
  "original_lines": "The exact lines from the source file to replace (copy-paste exact text)",
  "modified_lines": "The replacement lines with the fix applied",
  "confidence": 0.0-1.0,
  "is_auto_fixable": true/false
}

Rules:
- Keep Robot Framework syntax exact (spacing matters: use 4+ spaces or tabs between keywords and arguments)
- For UI_LOCATOR_CHANGE: suggest a more robust locator (prefer data-testid, id, then css over xpath)
- For TIMING_ISSUE: replace Sleep with Wait Until Element Is Visible or increase timeout
- For DATA_MISMATCH: note whether the test expectation or the system data is wrong
- For categories you can't fix (ENVIRONMENT_DOWN, TEST_DATA_POLLUTION): set is_auto_fixable=false
- If unsure, set confidence < 0.5 and is_auto_fixable=false
- Never fabricate file paths or keyword names that don't exist in the source
"""


def _extract_json_object(text: str) -> dict | None:
    """Try to extract a JSON object from Claude's response."""
    try:
        return json.loads(text)
    except json.JSONDecodeError:
        pass

    match = re.search(r"\{[\s\S]*\}", text)
    if match:
        try:
            return json.loads(match.group())
        except json.JSONDecodeError:
            pass
    return None


class FixSuggesterAgent:
    """Agent 3: Suggest specific code fixes for classified failures."""

    def __init__(self, repo_root: str, model: str = "claude-sonnet-4-20250514"):
        self.client = anthropic.Anthropic()
        self.model = model
        self.source_reader = SourceReader(repo_root)

    def _suggest_fix_for_failure(
        self, classified: ClassifiedFailure
    ) -> SuggestedFix | None:
        """Use Claude to suggest a fix for a single classified failure."""
        failure = classified.test_failure

        # Try to read the source file
        source_context: list[SourceFileContext] = []
        source_content = ""
        file_path = ""

        result = self.source_reader.read_for_keyword_owner(failure.keyword_owner)
        if result:
            file_path, source_content = result
            source_context.append(
                SourceFileContext(
                    file_path=file_path,
                    relevant_lines=source_content,
                )
            )

        if not source_content:
            # Can't suggest a fix without source code
            return SuggestedFix(
                classified_failure=classified,
                source_files_analyzed=[],
                fix_description=f"Could not read source file for keyword owner '{failure.keyword_owner}'",
                confidence=0.0,
                is_auto_fixable=False,
            )

        # Build prompt
        user_msg = (
            f"FAILURE DETAILS:\n"
            f"Test: {failure.test_name}\n"
            f"Category: {classified.category.value}\n"
            f"System: {classified.affected_system.value}\n"
            f"Failing Keyword: {failure.failing_keyword}\n"
            f"Keyword Owner: {failure.keyword_owner}\n"
            f"Error: {failure.error_message}\n"
            f"Root Cause: {classified.root_cause}\n\n"
            f"SOURCE FILE ({file_path}):\n"
            f"```\n{source_content}\n```\n\n"
            f"Suggest a fix for this failure."
        )

        try:
            response = self.client.messages.create(
                model=self.model,
                max_tokens=2048,
                temperature=0,
                system=FIX_SYSTEM_PROMPT,
                messages=[{"role": "user", "content": user_msg}],
            )
            response_text = response.content[0].text
            fix_data = _extract_json_object(response_text)

            if not fix_data:
                return SuggestedFix(
                    classified_failure=classified,
                    source_files_analyzed=source_context,
                    fix_description="Could not parse fix suggestion from AI response",
                    confidence=0.0,
                    is_auto_fixable=False,
                )

            return SuggestedFix(
                classified_failure=classified,
                source_files_analyzed=source_context,
                fix_description=fix_data.get("fix_description", ""),
                file_to_modify=file_path,
                original_content=fix_data.get("original_lines", ""),
                modified_content=fix_data.get("modified_lines", ""),
                confidence=float(fix_data.get("confidence", 0.3)),
                is_auto_fixable=bool(fix_data.get("is_auto_fixable", False)),
            )

        except anthropic.APIError as e:
            return SuggestedFix(
                classified_failure=classified,
                source_files_analyzed=source_context,
                fix_description=f"API error: {e}",
                confidence=0.0,
                is_auto_fixable=False,
            )

    def run(self, classification: ClassificationResult) -> FixSuggestionResult:
        print(c("\n[Agent 3: Fix Suggester] Analyzing source code...", CYAN, BOLD))

        suggested_fixes: list[SuggestedFix] = []
        unfixable: list[ClassifiedFailure] = []

        for i, classified in enumerate(classification.classifications, 1):
            failure = classified.test_failure
            print(
                f"  [{i}/{len(classification.classifications)}] "
                f"{c(failure.test_name, BOLD)}"
            )

            # Skip categories that can never be auto-fixed
            if classified.category in {
                FailureCategory.ENVIRONMENT_DOWN,
                FailureCategory.MISSING_DEPENDENCY,
            }:
                print(c(f"    Skipped ({classified.category.value})", DIM))
                unfixable.append(classified)
                continue

            fix = self._suggest_fix_for_failure(classified)
            if fix:
                suggested_fixes.append(fix)
                status = (
                    c("auto-fixable", GREEN)
                    if fix.is_auto_fixable
                    else c("manual", YELLOW)
                )
                conf = f"{fix.confidence:.0%}"
                print(f"    {status} (confidence: {conf})")
                print(c(f"    {fix.fix_description[:80]}", DIM))
            else:
                unfixable.append(classified)
                print(c("    No fix suggested", RED))

        auto_count = sum(1 for f in suggested_fixes if f.is_auto_fixable)
        print(
            c(f"\n  Fix suggestion complete: {auto_count} auto-fixable, "
              f"{len(suggested_fixes) - auto_count} manual, "
              f"{len(unfixable)} skipped", GREEN, BOLD)
        )

        return FixSuggestionResult(
            run_summary=classification.run_summary,
            suggested_fixes=suggested_fixes,
            unfixable_failures=unfixable,
        )
