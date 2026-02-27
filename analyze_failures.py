#!/usr/bin/env python3
"""
Intelligent Failure Analyzer for Floor & Decor Robot Framework Regression Suite.

Parses Robot Framework output.xml, extracts all test failures with full context,
and uses the Claude API to classify each failure by root cause and suggest fixes.

Usage:
    python3 analyze_failures.py                            # uses test-results/output.xml
    python3 analyze_failures.py test-results/output.xml   # explicit path
    python3 analyze_failures.py --json                     # also save JSON report
    python3 analyze_failures.py --no-save                  # print only, don't save report
"""

import argparse
import json
import os
import sys
import xml.etree.ElementTree as ET
from datetime import datetime
from pathlib import Path

import anthropic

# ── Terminal colours ──────────────────────────────────────────────────────────
RED     = "\033[91m"
GREEN   = "\033[92m"
YELLOW  = "\033[93m"
BLUE    = "\033[94m"
CYAN    = "\033[96m"
BOLD    = "\033[1m"
DIM     = "\033[2m"
RESET   = "\033[0m"

def c(text, *codes):
    return "".join(codes) + str(text) + RESET


# ── XML parsing ───────────────────────────────────────────────────────────────

def find_deepest_failing_keyword(element, depth=0):
    """
    Recursively walks keyword children to find the innermost keyword that failed.
    Returns (kw_name, kw_owner, fail_message, elapsed).
    """
    deepest = None
    for kw in element.findall("kw"):
        kw_status = kw.find("status")
        if kw_status is not None and kw_status.get("status") == "FAIL":
            fail_msg = ""
            for msg in kw.findall("msg"):
                if msg.get("level") == "FAIL":
                    fail_msg = msg.text or ""
                    break
            candidate = {
                "name":    kw.get("name", ""),
                "owner":   kw.get("owner", ""),
                "message": fail_msg,
                "elapsed": kw_status.get("elapsed", "0"),
            }
            # Try to go deeper
            deeper = find_deepest_failing_keyword(kw, depth + 1)
            deepest = deeper if deeper else candidate
    return deepest


def parse_output_xml(xml_path: str) -> dict:
    """Parse output.xml and return a structured dict of the run results."""
    if not Path(xml_path).exists():
        print(c(f"✗  File not found: {xml_path}", RED, BOLD))
        sys.exit(1)

    tree = ET.parse(xml_path)
    root = tree.getroot()

    # ── Overall stats ─────────────────────────────────────────────────────────
    stats_el  = root.find(".//statistics/total/stat")
    total     = int(stats_el.get("pass", 0)) + int(stats_el.get("fail", 0)) if stats_el is not None else 0
    passed    = int(stats_el.get("pass", 0)) if stats_el is not None else 0
    failed    = int(stats_el.get("fail", 0)) if stats_el is not None else 0

    # ── Suite info ────────────────────────────────────────────────────────────
    suite_el  = root.find("suite")
    suite_name = suite_el.get("name", "Unknown") if suite_el is not None else "Unknown"
    source     = suite_el.get("source", "")       if suite_el is not None else ""

    # ── Generated timestamp ───────────────────────────────────────────────────
    generated = root.get("generated", "")

    # ── Extract failed tests ──────────────────────────────────────────────────
    failures = []
    for test in root.iter("test"):
        test_status = test.find("status")
        if test_status is None or test_status.get("status") != "FAIL":
            continue

        tags     = [t.text for t in test.findall(".//tag") if t.text]
        elapsed  = float(test_status.get("elapsed", 0))

        # Walk keyword tree to find the deepest failing keyword
        deepest_kw = find_deepest_failing_keyword(test)

        # Top-level error message from the test status element
        top_msg = test_status.get("message", "")

        # Use deepest keyword's message if available, else fall back to top-level
        error_message = (deepest_kw["message"] if deepest_kw and deepest_kw["message"]
                         else top_msg)

        failures.append({
            "name":            test.get("name", ""),
            "tags":            tags,
            "elapsed_seconds": round(elapsed, 2),
            "failing_keyword": deepest_kw["name"]    if deepest_kw else "Unknown",
            "keyword_owner":   deepest_kw["owner"]   if deepest_kw else "",
            "error_message":   error_message,
        })

    return {
        "suite_name":  suite_name,
        "source_file": source,
        "generated":   generated,
        "total":       total,
        "passed":      passed,
        "failed":      failed,
        "failures":    failures,
    }


# ── Claude analysis ───────────────────────────────────────────────────────────

SYSTEM_PROMPT = """You are an expert QA engineer specializing in Robot Framework test suites
for Floor & Decor's e-commerce and CRM platform.

The test suite integrates with these systems:
- **Ecommerce** (Selenium browser tests against https://xdn-stg.flooranddecor.com)
- **CRM** (Elasticsearch REST API at api-dev.flooranddecor.com/crm-elasticsearch-services)
- **Salesforce** (REST API at flooranddecor--devint.sandbox.my.salesforce.com)
- **MyProject App** (Selenium browser + REST APIs)
- **IME API** (Integration Management Engine at api-dev.flooranddecor.com/ime-customer-feed-service)
- **Universal Project Service** (REST + GraphQL at api-dev.flooranddecor.com/universal-project-service)
- **PostgreSQL** (Azure-hosted ATC requests database)
- **SFTP** (sftp-dev.floordecor.com for CSV batch operations)

Tests use these Robot Framework libraries:
- SeleniumLibrary (browser automation with Chrome)
- RequestsLibrary (REST API calls)
- DatabaseLibrary (PostgreSQL queries)
- SSHLibrary (SFTP operations)

Failure categories to use (pick exactly one per failure):
- UI_LOCATOR_CHANGE    → Selenium element not found / locator broken (HTML changed on website)
- API_SCHEMA_CHANGE    → Unexpected key/value in API response / JSON structure changed
- ENVIRONMENT_DOWN     → Connection refused, timeout, 500/503 error reaching external system
- DATA_MISMATCH        → Assertion failed, returned value doesn't match expected value
- TIMING_ISSUE         → StaleElementReference, page not loaded, sleep too short, race condition
- TEST_DATA_POLLUTION  → Duplicate record / customer already exists from a previous failed run
- MISSING_DEPENDENCY   → Missing library, import error, keyword not found
- UNKNOWN              → Cannot determine from the error message alone

For EACH failure you must output a structured block with exactly these fields:
  CATEGORY: <one of the categories above>
  SYSTEM: <Ecommerce | CRM | Salesforce | MyProject | IME | ProjectService | PostgreSQL | SFTP | N/A>
  ROOT_CAUSE: <one clear sentence explaining why it failed>
  FIX: <specific actionable fix — include the file name and what to change>
  PRIORITY: <HIGH | MEDIUM | LOW>

After all individual analyses, output a SUMMARY section with:
- A markdown table of all failures (Test Name | Category | System | Priority)
- Overall health assessment
- Ordered action plan (what to fix first)"""


def analyze_with_claude(run_data: dict) -> str:
    """Send failures to Claude and return the analysis text."""
    client = anthropic.Anthropic()

    if not run_data["failures"]:
        return c("✅  No failures to analyze — all tests passed!", GREEN, BOLD)

    # Build the failure payload
    failure_blocks = []
    for i, f in enumerate(run_data["failures"], 1):
        block = (
            f"=== FAILURE {i} ===\n"
            f"Test Name    : {f['name']}\n"
            f"Tags         : {', '.join(f['tags'])}\n"
            f"Elapsed      : {f['elapsed_seconds']}s\n"
            f"Failing KW   : {f['failing_keyword']}"
            + (f" (from {f['keyword_owner']})" if f["keyword_owner"] else "") + "\n"
            f"Error Message: {f['error_message']}"
        )
        failure_blocks.append(block)

    user_message = (
        f"Suite      : {run_data['suite_name']}\n"
        f"Source     : {run_data['source_file']}\n"
        f"Run Time   : {run_data['generated']}\n"
        f"Total Tests: {run_data['total']}  |  "
        f"Passed: {run_data['passed']}  |  "
        f"Failed: {run_data['failed']}\n\n"
        + "\n\n".join(failure_blocks)
        + "\n\nPlease analyze every failure above."
    )

    print(c("\n⏳  Sending failures to Claude for analysis…", CYAN))

    response = client.messages.create(
        model="claude-opus-4-5",
        max_tokens=4096,
        system=SYSTEM_PROMPT,
        messages=[{"role": "user", "content": user_message}],
    )
    return response.content[0].text


# ── Output helpers ────────────────────────────────────────────────────────────

def print_run_header(run_data: dict):
    width = 70
    print("\n" + c("═" * width, BLUE))
    print(c("  🤖  INTELLIGENT FAILURE ANALYZER", BOLD, BLUE))
    print(c("  Floor & Decor — Robot Framework Regression Suite", DIM))
    print(c("═" * width, BLUE))
    print(f"  Suite   : {c(run_data['suite_name'], BOLD)}")
    print(f"  Run at  : {run_data['generated']}")

    status_color = GREEN if run_data["failed"] == 0 else RED
    print(
        f"  Results : "
        f"{c(run_data['total'], BOLD)} total  |  "
        f"{c(run_data['passed'], GREEN, BOLD)} passed  |  "
        f"{c(run_data['failed'], status_color, BOLD)} failed"
    )
    print(c("─" * width, BLUE) + "\n")


def print_analysis(analysis_text: str):
    print(c("\n📋  ANALYSIS REPORT", BOLD, CYAN))
    print(c("─" * 70, CYAN))
    print(analysis_text)
    print(c("─" * 70, CYAN))


def save_report(analysis_text: str, run_data: dict, output_dir: str, save_json: bool):
    out = Path(output_dir)
    out.mkdir(parents=True, exist_ok=True)

    timestamp = datetime.now().strftime("%Y%m%d_%H%M%S")

    # ── Plain text report ─────────────────────────────────────────────────────
    txt_path = out / f"failure_analysis_{timestamp}.txt"
    with open(txt_path, "w") as f:
        f.write(f"Suite   : {run_data['suite_name']}\n")
        f.write(f"Run at  : {run_data['generated']}\n")
        f.write(f"Results : {run_data['total']} total | "
                f"{run_data['passed']} passed | {run_data['failed']} failed\n")
        f.write("=" * 70 + "\n\n")
        f.write(analysis_text)
    print(c(f"\n💾  Text report saved  → {txt_path}", GREEN))

    # Also write/overwrite the canonical latest file (easy to reference in Jenkins)
    latest_path = out / "failure_analysis_latest.txt"
    with open(latest_path, "w") as f:
        f.write(analysis_text)

    # ── JSON report (optional) ────────────────────────────────────────────────
    if save_json:
        json_path = out / f"failure_analysis_{timestamp}.json"
        payload = {
            "suite_name":  run_data["suite_name"],
            "generated":   run_data["generated"],
            "total":       run_data["total"],
            "passed":      run_data["passed"],
            "failed":      run_data["failed"],
            "failures":    run_data["failures"],
            "analysis":    analysis_text,
            "analyzed_at": datetime.now().isoformat(),
        }
        with open(json_path, "w") as f:
            json.dump(payload, f, indent=2)
        print(c(f"💾  JSON report saved  → {json_path}", GREEN))


# ── Entry point ───────────────────────────────────────────────────────────────

def main():
    parser = argparse.ArgumentParser(
        description="Intelligent Failure Analyzer for Robot Framework output.xml"
    )
    parser.add_argument(
        "xml_path",
        nargs="?",
        default="test-results/output.xml",
        help="Path to Robot Framework output.xml (default: test-results/output.xml)",
    )
    parser.add_argument(
        "--output-dir",
        default="test-results",
        help="Directory to save reports (default: test-results)",
    )
    parser.add_argument(
        "--json",
        action="store_true",
        dest="save_json",
        help="Also save a JSON version of the report",
    )
    parser.add_argument(
        "--no-save",
        action="store_true",
        help="Print analysis only — do not save any report files",
    )
    args = parser.parse_args()

    # Validate API key
    if not os.environ.get("ANTHROPIC_API_KEY"):
        print(c("✗  ANTHROPIC_API_KEY environment variable is not set.", RED, BOLD))
        print(c("   Export it with: export ANTHROPIC_API_KEY=your_key_here", DIM))
        sys.exit(1)

    # Parse output.xml
    print(c(f"\n📂  Parsing {args.xml_path}…", CYAN))
    run_data = parse_output_xml(args.xml_path)

    # Print header
    print_run_header(run_data)

    # Short-circuit if nothing failed
    if run_data["failed"] == 0:
        print(c("✅  All tests passed — nothing to analyze.\n", GREEN, BOLD))
        sys.exit(0)

    # Print extracted failure summary before sending to Claude
    print(c(f"Found {run_data['failed']} failure(s):\n", YELLOW, BOLD))
    for i, f in enumerate(run_data["failures"], 1):
        print(f"  {c(i, BOLD, YELLOW)}.  {c(f['name'], BOLD)}")
        print(f"     KW: {f['failing_keyword']}"
              + (f" ({f['keyword_owner']})" if f["keyword_owner"] else ""))
        print(c(f"     ✗  {f['error_message'][:120]}", RED))
        print()

    # Call Claude
    analysis = analyze_with_claude(run_data)

    # Print analysis
    print_analysis(analysis)

    # Save reports
    if not args.no_save:
        save_report(analysis, run_data, args.output_dir, args.save_json)

    # Exit with non-zero if there were failures (useful for CI)
    sys.exit(1 if run_data["failed"] > 0 else 0)


if __name__ == "__main__":
    main()
