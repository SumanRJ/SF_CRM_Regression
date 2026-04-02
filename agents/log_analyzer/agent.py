"""
Agent 1: Log Analyzer

Parses Robot Framework output.xml and extracts structured failure data.
"""

import sys
import xml.etree.ElementTree as ET
from pathlib import Path

from agents.models import LogAnalysisResult, RunSummary, TestFailure
from agents.utils.terminal import BOLD, CYAN, GREEN, RED, YELLOW, c


def _find_failing_keywords(element, chain: list[str] | None = None):
    """
    Recursively walk keyword children to find the innermost keyword that
    failed.  Returns (deepest_kw_dict, full_keyword_chain).
    """
    if chain is None:
        chain = []

    deepest = None
    deepest_chain: list[str] = []

    for kw in element.findall("kw"):
        kw_status = kw.find("status")
        if kw_status is None or kw_status.get("status") != "FAIL":
            continue

        fail_msg = ""
        for msg in kw.findall("msg"):
            if msg.get("level") == "FAIL":
                fail_msg = msg.text or ""
                break

        current_chain = chain + [kw.get("name", "")]
        candidate = {
            "name": kw.get("name", ""),
            "owner": kw.get("owner", ""),
            "message": fail_msg,
            "elapsed": kw_status.get("elapsed", "0"),
        }

        # Try to go deeper
        deeper, deeper_chain_inner = _find_failing_keywords(kw, current_chain)
        if deeper:
            deepest = deeper
            deepest_chain = deeper_chain_inner
        else:
            deepest = candidate
            deepest_chain = current_chain

    return deepest, deepest_chain


def parse_output_xml(xml_path: str) -> LogAnalysisResult:
    """Parse a Robot Framework output.xml and return structured results."""
    path = Path(xml_path)
    if not path.exists():
        print(c(f"File not found: {xml_path}", RED, BOLD))
        sys.exit(1)

    tree = ET.parse(str(path))
    root = tree.getroot()

    # ── Overall stats ──────────────────────────────────────────────────
    stats_el = root.find(".//statistics/total/stat")
    passed = int(stats_el.get("pass", 0)) if stats_el is not None else 0
    failed = int(stats_el.get("fail", 0)) if stats_el is not None else 0
    total = passed + failed

    # ── Suite info ─────────────────────────────────────────────────────
    suite_el = root.find("suite")
    suite_name = suite_el.get("name", "Unknown") if suite_el is not None else "Unknown"
    source = suite_el.get("source", "") if suite_el is not None else ""
    generated = root.get("generated", "")

    run_summary = RunSummary(
        suite_name=suite_name,
        source_file=source,
        generated=generated,
        total=total,
        passed=passed,
        failed=failed,
    )

    # ── Extract failed tests ───────────────────────────────────────────
    failures: list[TestFailure] = []
    for test in root.iter("test"):
        test_status = test.find("status")
        if test_status is None or test_status.get("status") != "FAIL":
            continue

        tags = [t.text for t in test.findall(".//tag") if t.text]
        elapsed = float(test_status.get("elapsed", 0))

        # Walk keyword tree to find the deepest failing keyword
        deepest_kw, kw_chain = _find_failing_keywords(test)

        # Top-level error message from test status
        top_msg = test_status.text or ""

        # Use deepest keyword's message if available
        error_message = (
            deepest_kw["message"]
            if deepest_kw and deepest_kw.get("message")
            else top_msg
        )

        # Determine the parent suite name for this test
        parent = test
        parent_suite = suite_name
        # Walk up to find the nearest suite element
        for s in root.iter("suite"):
            for t in s.findall("test"):
                if t is test:
                    parent_suite = s.get("name", suite_name)

        failures.append(
            TestFailure(
                test_name=test.get("name", ""),
                suite_name=parent_suite,
                tags=tags,
                elapsed_seconds=round(elapsed, 2),
                failing_keyword=deepest_kw["name"] if deepest_kw else "Unknown",
                keyword_owner=deepest_kw["owner"] if deepest_kw else "",
                error_message=error_message,
                full_keyword_chain=kw_chain,
            )
        )

    return LogAnalysisResult(run_summary=run_summary, failures=failures)


class LogAnalyzerAgent:
    """Agent 1: Parse Robot Framework output.xml into structured failure data."""

    def run(self, xml_path: str) -> LogAnalysisResult:
        print(c(f"\n[Agent 1: Log Analyzer] Parsing {xml_path}...", CYAN, BOLD))

        result = parse_output_xml(xml_path)

        print(
            c(f"  Suite: {result.run_summary.suite_name}", BOLD)
        )
        print(
            f"  Results: {c(result.run_summary.total, BOLD)} total | "
            f"{c(result.run_summary.passed, GREEN, BOLD)} passed | "
            f"{c(result.run_summary.failed, RED, BOLD)} failed"
        )

        if result.failures:
            print(c(f"\n  Found {len(result.failures)} failure(s):", YELLOW))
            for i, f in enumerate(result.failures, 1):
                print(f"    {i}. {c(f.test_name, BOLD)}")
                print(f"       KW: {f.failing_keyword} ({f.keyword_owner})")
                print(c(f"       {f.error_message[:100]}", RED))
        else:
            print(c("  All tests passed!", GREEN, BOLD))

        return result
