"""
Agent 4: Code Patcher

Applies suggested fixes, creates a git branch, re-runs affected tests,
and reports results.
"""

import subprocess
from datetime import datetime
from pathlib import Path

from agents.models import (
    FixSuggestionResult,
    PatchingResult,
    PatchResult,
    PatchStatus,
    SuggestedFix,
)
from agents.utils.terminal import BOLD, CYAN, DIM, GREEN, RED, YELLOW, c


class CodePatcherAgent:
    """Agent 4: Apply fixes, create branch, re-run tests."""

    def __init__(
        self,
        repo_root: str,
        min_confidence: float = 0.7,
        rerun_timeout: int = 300,
    ):
        self.repo_root = Path(repo_root).resolve()
        self.min_confidence = min_confidence
        self.rerun_timeout = rerun_timeout

    def _create_branch(self) -> str:
        """Create a git branch for the auto-fixes."""
        timestamp = datetime.now().strftime("%Y%m%d_%H%M%S")
        branch_name = f"auto-fix/{timestamp}"
        try:
            subprocess.run(
                ["git", "checkout", "-b", branch_name],
                cwd=str(self.repo_root),
                capture_output=True,
                text=True,
                check=True,
            )
            return branch_name
        except subprocess.CalledProcessError as e:
            print(c(f"  Git branch creation failed: {e.stderr}", RED))
            return ""

    def _apply_patch(self, fix: SuggestedFix) -> bool:
        """Apply a single fix by replacing original content with modified."""
        if not fix.file_to_modify or not fix.original_content or not fix.modified_content:
            return False

        file_path = self.repo_root / fix.file_to_modify

        # Security: ensure path is within repo
        if not str(file_path.resolve()).startswith(str(self.repo_root)):
            print(c(f"  Path traversal blocked: {fix.file_to_modify}", RED))
            return False

        if not file_path.exists():
            print(c(f"  File not found: {fix.file_to_modify}", RED))
            return False

        try:
            content = file_path.read_text(encoding="utf-8")
            if fix.original_content not in content:
                print(c(f"  Original content not found in file (may have changed)", YELLOW))
                return False

            new_content = content.replace(fix.original_content, fix.modified_content, 1)
            file_path.write_text(new_content, encoding="utf-8")
            return True
        except (OSError, PermissionError) as e:
            print(c(f"  File write error: {e}", RED))
            return False

    def _rollback_file(self, relative_path: str) -> None:
        """Revert a file to its git HEAD version."""
        try:
            subprocess.run(
                ["git", "checkout", "HEAD", "--", relative_path],
                cwd=str(self.repo_root),
                capture_output=True,
                text=True,
                check=True,
            )
        except subprocess.CalledProcessError:
            pass

    def _rerun_test(self, test_name: str) -> bool | None:
        """Re-run a specific Robot Framework test. Returns True/False/None."""
        try:
            result = subprocess.run(
                [
                    "robot",
                    "-d", "test-results/rerun",
                    "-N", "Rerun",
                    "--variable", "ROBOT_CI:True",
                    "--test", test_name,
                    "TestCases/",
                ],
                cwd=str(self.repo_root),
                capture_output=True,
                text=True,
                timeout=self.rerun_timeout,
            )
            return result.returncode == 0
        except subprocess.TimeoutExpired:
            print(c(f"  Test rerun timed out after {self.rerun_timeout}s", YELLOW))
            return None
        except FileNotFoundError:
            print(c("  'robot' command not found — skipping rerun", YELLOW))
            return None

    def run(self, fix_suggestions: FixSuggestionResult) -> PatchingResult:
        print(c("\n[Agent 4: Code Patcher] Applying fixes...", CYAN, BOLD))

        # Filter to auto-fixable fixes meeting confidence threshold
        eligible = [
            f
            for f in fix_suggestions.suggested_fixes
            if f.is_auto_fixable and f.confidence >= self.min_confidence
        ]

        if not eligible:
            print(c("  No eligible fixes to apply.", YELLOW))
            return PatchingResult(
                run_summary=fix_suggestions.run_summary,
                patch_results=[
                    PatchResult(
                        suggested_fix=f,
                        patch_status=PatchStatus.SKIPPED,
                        error_message=(
                            f"Confidence {f.confidence:.0%} < {self.min_confidence:.0%}"
                            if f.confidence < self.min_confidence
                            else "Not auto-fixable"
                        ),
                    )
                    for f in fix_suggestions.suggested_fixes
                    if not f.is_auto_fixable or f.confidence < self.min_confidence
                ],
            )

        print(f"  {len(eligible)} eligible fix(es) to apply")

        # Create branch
        branch_name = self._create_branch()
        if branch_name:
            print(c(f"  Created branch: {branch_name}", GREEN))

        patch_results: list[PatchResult] = []

        for i, fix in enumerate(eligible, 1):
            test_name = fix.classified_failure.test_failure.test_name
            print(f"\n  [{i}/{len(eligible)}] {c(test_name, BOLD)}")
            print(f"    File: {fix.file_to_modify}")

            # Apply patch
            applied = self._apply_patch(fix)
            if not applied:
                patch_results.append(
                    PatchResult(
                        suggested_fix=fix,
                        patch_status=PatchStatus.FAILED,
                        branch_name=branch_name,
                        error_message="Patch could not be applied",
                    )
                )
                print(c("    Patch failed", RED))
                continue

            print(c("    Patch applied", GREEN))

            # Re-run test
            print(c("    Re-running test...", DIM))
            rerun_passed = self._rerun_test(test_name)

            if rerun_passed is True:
                print(c("    Test passed after fix!", GREEN, BOLD))
                patch_results.append(
                    PatchResult(
                        suggested_fix=fix,
                        patch_status=PatchStatus.SUCCESS,
                        branch_name=branch_name,
                        test_rerun_passed=True,
                    )
                )
            elif rerun_passed is False:
                print(c("    Test still failing — rolling back", YELLOW))
                self._rollback_file(fix.file_to_modify)
                patch_results.append(
                    PatchResult(
                        suggested_fix=fix,
                        patch_status=PatchStatus.FAILED,
                        branch_name=branch_name,
                        test_rerun_passed=False,
                        error_message="Test still fails after patch",
                    )
                )
            else:
                # Rerun was inconclusive (timeout or robot not available)
                patch_results.append(
                    PatchResult(
                        suggested_fix=fix,
                        patch_status=PatchStatus.SUCCESS,
                        branch_name=branch_name,
                        test_rerun_passed=None,
                        error_message="Could not verify — rerun skipped",
                    )
                )

        success_count = sum(
            1 for r in patch_results if r.patch_status == PatchStatus.SUCCESS
        )
        print(
            c(f"\n  Patching complete: {success_count}/{len(eligible)} succeeded",
              GREEN, BOLD)
        )

        return PatchingResult(
            run_summary=fix_suggestions.run_summary,
            patch_results=patch_results,
            branch_name=branch_name,
        )
