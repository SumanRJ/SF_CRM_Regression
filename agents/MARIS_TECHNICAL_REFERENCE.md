# MARIS Python CLI — Complete Technical Reference

> A beginner-friendly, detailed explanation of every Python file in the MARIS
> (Multi-Agent Regression Intelligence System) codebase.

---

## Table of Contents

1. [What Is MARIS?](#1-what-is-maris)
2. [What Is Pydantic?](#2-what-is-pydantic)
3. [The Big Picture — How Data Flows](#3-the-big-picture)
4. [File-by-File Deep Dive](#4-file-by-file-deep-dive)
   - [agents/\_\_init\_\_.py](#agentsinitpy)
   - [agents/models.py](#agentsmodelspy)
   - [agents/config.py](#agentsconfigpy)
   - [agents/\_\_main\_\_.py](#agentsmainpy)
   - [agents/orchestrator.py](#agentsorchestratorpy)
   - [agents/log\_analyzer/agent.py](#agentslog_analyzeragentpy)
   - [agents/bug\_classifier/agent.py + prompts.py](#agentsbug_classifieragentpy--promptspy)
   - [agents/fix\_suggester/agent.py + source\_reader.py](#agentsfix_suggesteragentpy--source_readerpy)
   - [agents/code\_patcher/agent.py](#agentscode_patcheragentpy)
   - [agents/reporter/agent.py + notifiers](#agentsreporteragentpy--notifiers)
   - [agents/utils/terminal.py + codebase\_index.py](#agentsutilsterminalpy--codebase_indexpy)
5. [How Everything Connects](#5-how-everything-connects)
6. [Glossary](#6-glossary)

---

## 1. What Is MARIS?

MARIS is a **5-agent pipeline** that automatically analyzes Robot Framework test failures:

```
output.xml → Agent 1 (parse) → Agent 2 (classify) → Agent 3 (suggest fix)
                                                          ↓
              Teams/Slack ← Agent 5 (report) ← Agent 4 (auto-patch)
```

Each agent does one job, passes its output to the next, and every piece of data
exchanged between agents is a **typed Pydantic model** — meaning the system catches
mistakes at the boundary rather than deep inside an agent.

---

## 2. What Is Pydantic?

### The Problem Pydantic Solves

In plain Python, a dictionary has no rules:

```python
# Anything goes — no validation
failure = {
    "test_name": 123,          # Should be a string, but Python won't complain
    "priority": "SUPER_HIGH",  # Not a valid priority, but Python won't complain
    # forgot "error_message"   # Missing required field, but Python won't complain
}
```

Bugs from bad data surface late, deep inside your code, and are hard to trace.

### What Pydantic Does

Pydantic lets you define a **data class with rules**. If the data doesn't match
the rules, it raises an error **immediately** — before any agent runs:

```python
from pydantic import BaseModel, Field

class TestFailure(BaseModel):
    test_name: str                              # Must be a string
    suite_name: str                             # Must be a string
    tags: list[str] = Field(default_factory=list)  # List of strings, defaults to []
    elapsed_seconds: float                      # Must be a number
    failing_keyword: str                        # Must be a string
    error_message: str                          # Must be a string

# ✅ This works:
good = TestFailure(
    test_name="Verify Login",
    suite_name="Auth Suite",
    elapsed_seconds=3.2,
    failing_keyword="Click Element",
    error_message="Element not found"
)

# ❌ This FAILS immediately with a clear error:
bad = TestFailure(
    test_name=123,  # ValidationError: Input should be a valid string
)
```

### Key Pydantic Concepts Used in MARIS

| Concept | Example | What It Does |
|---------|---------|-------------|
| `BaseModel` | `class TestFailure(BaseModel)` | The base class — any class inheriting from it gets automatic validation |
| Type hints | `test_name: str` | Declares what type each field must be |
| `Field()` | `Field(default_factory=list)` | Sets defaults, constraints, descriptions |
| `Field(ge=0.0, le=1.0)` | `confidence: float = Field(ge=0.0, le=1.0)` | Constrains a number to a range (0.0–1.0) |
| `str Enum` | `class Priority(str, Enum)` | Restricts a field to specific allowed values (HIGH, MEDIUM, LOW) |
| `Optional[X]` | `Optional[bool] = None` | The field can be X or None |
| `.model_dump()` | `failure.model_dump()` | Converts the model to a plain dictionary |
| `.model_dump_json()` | `failure.model_dump_json()` | Converts the model to a JSON string |

### Why It Matters for Multi-Agent Systems

When Agent 1 passes data to Agent 2, the Pydantic model is the **contract**:
- Agent 1 **must** produce data matching `LogAnalysisResult`
- Agent 2 **must** receive data matching `LogAnalysisResult`
- If the shapes don't match → instant, clear error — not a silent bug

---

## 3. The Big Picture

```
You run:  python -m agents run test-results/output.xml

What happens inside:

__main__.py          →  Parses CLI arguments (which command, which flags)
    ↓
orchestrator.py      →  Creates all 5 agents, runs them in sequence
    ↓
┌─ Agent 1 ──────────────────────────────────────────────────────────┐
│  log_analyzer/agent.py                                             │
│  INPUT:  output.xml file path                                      │
│  DOES:   Parses XML, finds failing tests, extracts error messages  │
│  OUTPUT: LogAnalysisResult (RunSummary + list of TestFailure)      │
└────────────────────────────────────────────────────────────────────┘
    ↓  passes LogAnalysisResult
┌─ Agent 2 ──────────────────────────────────────────────────────────┐
│  bug_classifier/agent.py                                           │
│  INPUT:  LogAnalysisResult                                         │
│  DOES:   Sends failures to Claude API → gets category + priority   │
│  OUTPUT: ClassificationResult (list of ClassifiedFailure)          │
└────────────────────────────────────────────────────────────────────┘
    ↓  passes ClassificationResult
┌─ Agent 3 ──────────────────────────────────────────────────────────┐
│  fix_suggester/agent.py                                            │
│  INPUT:  ClassificationResult                                      │
│  DOES:   Reads source .robot files, sends code + error to Claude   │
│          → gets specific code fix suggestions                      │
│  OUTPUT: FixSuggestionResult (list of SuggestedFix)                │
└────────────────────────────────────────────────────────────────────┘
    ↓  passes FixSuggestionResult
┌─ Agent 4 ──────────────────────────────────────────────────────────┐
│  code_patcher/agent.py                  (OPTIONAL — needs --auto-patch) │
│  INPUT:  FixSuggestionResult                                       │
│  DOES:   Creates git branch, applies patches, re-runs tests       │
│          Rolls back if re-run fails                                │
│  OUTPUT: PatchingResult (list of PatchResult)                      │
└────────────────────────────────────────────────────────────────────┘
    ↓  passes entire PipelineState
┌─ Agent 5 ──────────────────────────────────────────────────────────┐
│  reporter/agent.py                                                 │
│  INPUT:  Full PipelineState (all previous results)                 │
│  DOES:   Generates markdown report, JSON report, sends Teams/Slack │
│  OUTPUT: ReportResult (file paths, notification status)            │
└────────────────────────────────────────────────────────────────────┘
```

---

## 4. File-by-File Deep Dive

---

### `agents/__init__.py`

**Purpose:** Marks the `agents/` folder as a Python package.

```python
"""MARIS — Multi-Agent Regression Intelligence System."""
__version__ = "1.0.0"
```

**Why it exists:**
Without `__init__.py`, Python doesn't recognize `agents/` as a package, and
`from agents.models import TestFailure` would fail. The `__version__` variable
gives us a single source of truth for the package version.

---

### `agents/models.py`

**Purpose:** Defines ALL data structures (Pydantic models) that agents exchange.
This is the "contract" file — it's the single source of truth for what data
looks like at every stage of the pipeline.

**What's inside (in order):**

#### Enums (Restricted Value Lists)

```python
class FailureCategory(str, Enum):
    UI_LOCATOR_CHANGE = "UI_LOCATOR_CHANGE"     # Button/link HTML changed
    API_SCHEMA_CHANGE = "API_SCHEMA_CHANGE"     # API response format changed
    ENVIRONMENT_DOWN = "ENVIRONMENT_DOWN"        # Server is down/unreachable
    DATA_MISMATCH = "DATA_MISMATCH"             # Expected ≠ actual value
    TIMING_ISSUE = "TIMING_ISSUE"               # StaleElement, race condition
    TEST_DATA_POLLUTION = "TEST_DATA_POLLUTION"  # Leftover data from prior run
    MISSING_DEPENDENCY = "MISSING_DEPENDENCY"    # Library/keyword not found
    UNKNOWN = "UNKNOWN"                          # Can't determine
```

These are `str, Enum` — meaning they're both strings AND enum members.
So `FailureCategory.UI_LOCATOR_CHANGE == "UI_LOCATOR_CHANGE"` is `True`.
This lets them serialize cleanly to JSON.

Similarly: `AffectedSystem`, `Priority` (HIGH/MEDIUM/LOW), `PatchStatus`.

#### Agent 1 Output Models

| Model | Fields | Purpose |
|-------|--------|---------|
| `TestFailure` | test_name, suite_name, tags, elapsed_seconds, failing_keyword, keyword_owner, error_message, full_keyword_chain | One test that failed |
| `RunSummary` | suite_name, total, passed, failed | Overall run stats |
| `LogAnalysisResult` | run_summary, failures (list), analyzed_at | Everything Agent 1 produces |

#### Agent 2 Output Models

| Model | Fields | Purpose |
|-------|--------|---------|
| `ClassifiedFailure` | test_failure (nested TestFailure), category, affected_system, priority, root_cause, suggested_fix_summary, confidence | One failure with AI classification |
| `ClassificationResult` | run_summary, classifications (list), classified_at | Everything Agent 2 produces |

#### Agent 3 Output Models

| Model | Fields | Purpose |
|-------|--------|---------|
| `SourceFileContext` | file_path, relevant_lines, line_start, line_end | A source file that was read |
| `SuggestedFix` | classified_failure, source_files_analyzed, fix_description, file_to_modify, original_content, modified_content, confidence, is_auto_fixable | A specific code fix |
| `FixSuggestionResult` | run_summary, suggested_fixes (list), unfixable_failures (list) | Everything Agent 3 produces |

#### Agent 4 Output Models

| Model | Fields | Purpose |
|-------|--------|---------|
| `PatchResult` | suggested_fix, patch_status, branch_name, test_rerun_passed | Result of applying one patch |
| `PatchingResult` | run_summary, patch_results (list), branch_name | Everything Agent 4 produces |

#### Agent 5 Output Models

| Model | Fields | Purpose |
|-------|--------|---------|
| `ReportResult` | markdown_report, json_report, report_file_path, teams_notification_sent, slack_notification_sent | Everything Agent 5 produces |

#### Pipeline State

```python
class PipelineState(BaseModel):
    log_analysis: Optional[LogAnalysisResult] = None
    classification: Optional[ClassificationResult] = None
    fix_suggestions: Optional[FixSuggestionResult] = None
    patching: Optional[PatchingResult] = None
    report: Optional[ReportResult] = None
    errors: list[str] = Field(default_factory=list)
```

This is the "master object" that accumulates results from all agents.
Each field starts as `None` and gets filled as that agent completes.
The `errors` list collects any problems that occurred along the way.

---

### `agents/config.py`

**Purpose:** Centralizes all configuration into one typed object.

**Class: `MARISConfig`**

| Field | Default | What it controls |
|-------|---------|-----------------|
| `repo_root` | `"."` | Where the test codebase lives |
| `output_dir` | `"test-results"` | Where reports get saved |
| `classifier_model` | `"claude-sonnet-4-20250514"` | Which Claude model classifies bugs |
| `fix_model` | `"claude-sonnet-4-20250514"` | Which Claude model suggests fixes |
| `auto_patch` | `False` | Whether to auto-apply code fixes |
| `auto_patch_min_confidence` | `0.8` | Minimum AI confidence to auto-patch |
| `teams_webhook_url` | `""` | Microsoft Teams notification URL |
| `slack_webhook_url` | `""` | Slack notification URL |
| `max_failures_to_process` | `50` | Safety cap on failure count |
| `batch_size` | `10` | Failures per Claude API call |

**Key method: `from_env()`** — Builds a MARISConfig by reading environment variables:
```python
config = MARISConfig.from_env()
# Reads: ANTHROPIC_API_KEY, MARIS_TEAMS_WEBHOOK, MARIS_AUTO_PATCH, etc.
```

This pattern means you can configure MARIS entirely through environment variables
(useful for CI/CD, Docker, Kubernetes).

---

### `agents/__main__.py`

**Purpose:** The CLI (Command Line Interface) entry point.

When you type `python -m agents`, Python looks for `__main__.py` inside the
`agents` package and runs it. This file uses `argparse` to define three commands:

| Command | What it does |
|---------|-------------|
| `python -m agents run output.xml` | Full 5-agent pipeline |
| `python -m agents analyze output.xml` | Agent 1 only (log parsing) |
| `python -m agents classify output.xml` | Agent 1 + Agent 2 (parse + classify) |

**Key flags:**
- `--auto-patch` — Enables Agent 4 (code patching)
- `--teams-webhook URL` — Sends report to Teams
- `--slack-webhook URL` — Sends report to Slack
- `--json` — Outputs results as JSON (for piping to other tools)
- `--classifier-model` / `--fix-model` — Choose which Claude model to use

**How it works:**
1. Parses arguments with `argparse`
2. Builds a `MARISConfig` from the parsed flags
3. Calls the appropriate function (`cmd_run`, `cmd_analyze`, or `cmd_classify`)
4. Sets exit code: 0 = all tests passed, 1 = failures detected

---

### `agents/orchestrator.py`

**Purpose:** The conductor — creates all agents and runs them in sequence.

**Class: `MARISOrchestrator`**

```python
def __init__(self, config: MARISConfig):
    # Creates one instance of each agent
    self.log_analyzer = LogAnalyzerAgent()
    self.bug_classifier = BugClassifierAgent(model=config.classifier_model)
    self.fix_suggester = FixSuggesterAgent(config.repo_root, model=config.fix_model)
    self.code_patcher = CodePatcherAgent(config.repo_root, ...)
    self.reporter = ReporterAgent(config.output_dir, ...)
```

**Main method: `run_full_pipeline(xml_path) → PipelineState`**

```
Stage 1: self.log_analyzer.run(xml_path)          → state.log_analysis
Stage 2: self.bug_classifier.run(log_analysis)     → state.classification
Stage 3: self.fix_suggester.run(classification)    → state.fix_suggestions
Stage 4: self.code_patcher.run(fix_suggestions)    → state.patching     (if auto_patch)
Stage 5: self.reporter.run(state)                  → state.report       (always runs)
```

**Error handling:** Each stage is wrapped in `try/except`. If Agent 2 crashes,
the error gets logged to `state.errors`, and the pipeline continues to Agent 5
(Reporter) — so you still get a partial report rather than nothing.

---

### `agents/log_analyzer/agent.py`

**Purpose:** Agent 1 — Parses Robot Framework `output.xml` and extracts failures.

**No AI involved** — this is pure XML parsing using Python's built-in `xml.etree.ElementTree`.

**Key function: `_find_failing_keywords(element, chain)`**

Robot Framework XML is deeply nested. A test can have keywords, which have
sub-keywords, which have sub-sub-keywords. This recursive function walks
all the way down to find the **deepest** failing keyword — that's where
the actual error happened:

```
Test: "Verify Customer Login"
  └─ Keyword: "Login To Ecommerce"        ← status=FAIL (wrapper)
       └─ Keyword: "Enter Credentials"     ← status=FAIL (wrapper)
            └─ Keyword: "Click Element"    ← status=FAIL ★ DEEPEST — this is the real error
```

**What it extracts per failure:**
- `test_name` — e.g., "Verify Customer Login"
- `suite_name` — e.g., "CustomerCreationTestCases"
- `tags` — e.g., ["Smoke_Suite", "Regression_Ecomm"]
- `elapsed_seconds` — how long the test ran
- `failing_keyword` — e.g., "Click Element" (the deepest failing keyword)
- `keyword_owner` — e.g., "EcommPageObjects" (which Robot file owns this keyword)
- `error_message` — e.g., "Element with locator '//button[@id='login']' not found"

---

### `agents/bug_classifier/agent.py` + `prompts.py`

**Purpose:** Agent 2 — Sends failures to Claude AI and gets back structured classifications.

#### `prompts.py` — The Prompt Templates

**`CLASSIFIER_SYSTEM_PROMPT`** is a long string that tells Claude:
1. "You are an expert QA engineer for Floor & Decor"
2. Here are all the systems (Ecommerce, CRM, Salesforce, etc.)
3. Here are all the Robot Framework libraries used
4. "Respond ONLY with a valid JSON array"
5. Here's the exact JSON schema you must follow
6. Here are the 8 category definitions with examples

This prompt is critical — it's the "instructions" that make Claude's output
predictable and parseable.

**`build_classifier_user_message()`** — Formats the actual failure data into
a message that gets sent alongside the system prompt.

#### `agent.py` — The Classifier Agent

**Class: `BugClassifierAgent`**

**How it works:**
1. Takes the `LogAnalysisResult` from Agent 1
2. **Batches** failures (10 per API call) — sending 50 failures one-by-one
   would be 50 API calls; batching makes it 5
3. For each batch, calls `anthropic.Anthropic().messages.create()` with:
   - The system prompt from `prompts.py`
   - The user message with formatted failure data
4. Parses Claude's JSON response
5. Maps raw JSON to `ClassifiedFailure` Pydantic models
6. If Claude returns an invalid category, defaults to `UNKNOWN`
7. If the API call fails entirely, marks all failures as `UNKNOWN`

**JSON extraction fallback:**
Claude sometimes wraps JSON in markdown code blocks (```json ... ```).
The `_extract_json_array()` function handles both cases — raw JSON and
markdown-wrapped JSON.

---

### `agents/fix_suggester/agent.py` + `source_reader.py`

**Purpose:** Agent 3 — For each classified failure, reads the actual source code
and asks Claude to suggest a specific fix.

#### `source_reader.py` — Safe File Reader

**Class: `SourceReader`**

This reads `.robot` source files from your repo, but with security:

```python
def read_file(self, relative_path):
    full_path = os.path.join(self.repo_root, relative_path)
    real_path = os.path.realpath(full_path)

    # SECURITY: Block path traversal attacks
    if not real_path.startswith(os.path.realpath(self.repo_root)):
        return None  # Someone tried "../../etc/passwd" — blocked

    return open(real_path).read()
```

**Why path traversal protection matters:**
The `keyword_owner` comes from the XML, which could theoretically be tampered
with. Without this guard, a malicious `keyword_owner` like `../../etc/passwd`
could read system files.

It also uses the **codebase index** to translate keyword owner names
(like `"EcommPageObjects"`) into file paths
(like `"PageObjects/EcommPageObjects/EcommPage.robot"`).

#### `agent.py` — The Fix Suggester Agent

**For each classified failure:**
1. Looks up the source file using `SourceReader`
2. Reads the file contents (the actual Robot Framework code)
3. Sends to Claude: "Here's the error + here's the source code → suggest a fix"
4. Claude responds with:
   - `fix_description` — what to change and why
   - `original_lines` — the exact lines to replace
   - `modified_lines` — the replacement lines
   - `confidence` — 0.0 to 1.0
   - `is_auto_fixable` — can a script safely apply this?

**Skips unfixable categories:**
ENVIRONMENT_DOWN and MISSING_DEPENDENCY can't be fixed by changing test code
(the server is down, or a library is missing), so they're skipped.

---

### `agents/code_patcher/agent.py`

**Purpose:** Agent 4 — Actually applies the suggested fixes and verifies they work.

**This is the OPTIONAL agent** — only runs when `--auto-patch` is passed.

**Class: `CodePatcherAgent`**

**What it does (for each eligible fix):**

```
1. git checkout -b auto-fix/1709571234     ← Create a new branch
2. Read the target file
3. Find `original_content` in the file
4. Replace with `modified_content`
5. Run: robot --test "Test Name" TestFile.robot
6. If test passes → keep the change (SUCCESS)
7. If test fails  → git checkout -- file.robot (ROLLBACK)
```

**Safety measures:**
- Only patches fixes with `confidence ≥ min_confidence` (default 0.8)
- Only patches fixes marked `is_auto_fixable = True`
- Path traversal guard (same as SourceReader)
- Rolls back individual files if re-run fails (doesn't blow away the branch)
- Timeout on test re-runs (default 300 seconds)

---

### `agents/reporter/agent.py` + notifiers

**Purpose:** Agent 5 — Generates human-readable reports and sends notifications.

#### `agent.py` — Report Generator

**Two output formats:**

1. **Markdown report** (`maris_report_20260304_143022.md`):
   - Summary table (total/passed/failed/pass rate)
   - Classification table (test | category | system | priority | root cause)
   - Fix suggestions with before/after code blocks
   - Patch results (if auto-patching ran)
   - Recommended action plan grouped by priority

2. **JSON report** (`maris_report_20260304_143022.json`):
   - Machine-readable export of all pipeline data
   - Useful for downstream automation or dashboards

**After generating reports, sends notifications:**
- Teams (if `teams_webhook_url` is configured)
- Slack (if `slack_webhook_url` is configured)

#### `teams_notifier.py` — Microsoft Teams

Builds an **Office 365 Connector Card** (a rich card with title, facts, sections):
- Red theme if failures, green if all passed
- Facts: Total Tests, Passed, Failed, Pass Rate
- Top 5 failures with priority emojis (🔴🟡🟢)
- POSTs the JSON card to the Teams webhook URL

#### `slack_notifier.py` — Slack

Builds a **Block Kit message** (Slack's rich message format):
- Header block with emoji
- Fields: Total, Pass Rate, Passed, Failed
- Section for each top failure
- Context footer
- POSTs to the Slack webhook URL

---

### `agents/utils/terminal.py` + `codebase_index.py`

#### `terminal.py` — Terminal Colors

Simple ANSI escape code helpers for colored terminal output:

```python
RED = "\033[91m"
GREEN = "\033[92m"
BOLD = "\033[1m"
RESET = "\033[0m"

def c(text, *codes):
    """Wrap text in ANSI color codes."""
    return "".join(codes) + text + RESET

# Usage:
print(c("4 tests failed", RED, BOLD))   # Prints in bold red
print(c("All tests passed", GREEN))     # Prints in green
```

#### `codebase_index.py` — Keyword Owner Mapper

**Problem:** Agent 3 needs to read the source file that contains the failing keyword.
Robot Framework tells us the `keyword_owner` (e.g., `"EcommPageObjects"`), but
we need the actual file path (e.g., `"PageObjects/EcommPageObjects/EcommPage.robot"`).

**Solution:** `build_keyword_owner_index(repo_root)` scans `PageObjects/` and
`Resources/` recursively, builds a dictionary:

```python
{
    "EcommPageObjects": "PageObjects/EcommPageObjects/EcommPage.robot",
    "SalesforcePageObjects": "PageObjects/SalesforcePageObjects/SFPage.robot",
    "CRMLibrary": "Resources/CRM/CRMLibrary.robot",
    ...
}
```

Also has `infer_system()` — guesses which system a failure affects based on
the keyword owner name (e.g., "Ecomm" in the name → Ecommerce system).

---

## 5. How Everything Connects

```
                    ┌──────────────────────────┐
                    │    __main__.py            │
                    │  (parses CLI arguments)   │
                    └──────────┬───────────────┘
                               │ creates
                    ┌──────────▼───────────────┐
                    │    config.py              │
                    │  (MARISConfig object)     │
                    └──────────┬───────────────┘
                               │ passed to
                    ┌──────────▼───────────────┐
                    │    orchestrator.py        │
                    │  (creates all 5 agents,  │
                    │   runs them in order)     │
                    └──────────┬───────────────┘
                               │ runs
         ┌─────────────────────┼─────────────────────┐
         ▼                     ▼                     ▼
   ┌───────────┐     ┌───────────────┐     ┌──────────────┐
   │  Agent 1  │     │   Agent 2     │     │   Agent 3    │
   │  log_     │────▶│   bug_        │────▶│   fix_       │──▶ ...
   │  analyzer │     │   classifier  │     │   suggester  │
   └───────────┘     └───────────────┘     └──────────────┘
         │                   │                     │
         │ uses              │ uses                │ uses
         ▼                   ▼                     ▼
   ┌───────────┐     ┌───────────────┐     ┌──────────────┐
   │ models.py │     │  prompts.py   │     │source_reader │
   │ (data     │     │  (Claude      │     │ (reads .robot│
   │  shapes)  │     │   prompts)    │     │  files)      │
   └───────────┘     └───────────────┘     └──────────────┘
                                                   │ uses
                                           ┌───────▼──────┐
                                           │codebase_index│
                                           │(keyword→file │
                                           │ path mapper) │
                                           └──────────────┘
```

---

## 6. Glossary

| Term | Meaning |
|------|---------|
| **Pydantic** | Python library for data validation using type hints |
| **BaseModel** | Pydantic base class — any subclass gets automatic validation |
| **Enum** | A fixed set of allowed values (like a dropdown menu in code) |
| **TypedDict** | Python's built-in typed dictionary (used by LangGraph, not Pydantic) |
| **argparse** | Python's built-in CLI argument parser |
| **`__main__.py`** | Special file that runs when you do `python -m package_name` |
| **`__init__.py`** | Special file that marks a folder as a Python package |
| **Orchestrator** | The coordinator that runs agents in the right order |
| **Pipeline** | A sequence of processing steps where output of one → input of next |
| **Webhook** | A URL that accepts HTTP POST requests to trigger actions |
| **Connector Card** | Microsoft Teams' rich message format (JSON-based) |
| **Block Kit** | Slack's rich message format (JSON-based) |
| **ANSI escape codes** | Special text sequences that make terminal text colored/bold |
| **Path traversal** | Security attack: using `../` to read files outside allowed directory |
| **Batch** | Grouping multiple items into one API call for efficiency |
| **Confidence** | AI's self-reported certainty (0.0 = guessing, 1.0 = sure) |
| **Auto-fixable** | A fix that can be safely applied by code without human review |
