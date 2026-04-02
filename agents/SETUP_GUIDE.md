# MARIS Setup Guide

## Multi-Agent Regression Intelligence System — Deployment on 3 Platforms

This guide walks through deploying MARIS on all three platforms:
1. **Python CLI** — Direct `python -m agents run output.xml`
2. **LangGraph** — Typed state graph with conditional routing + checkpointing
3. **n8n** — No-code workflow (standalone or integrated with Flowise)
4. **Flowise** — Visual AI chain builder for prompt editing

---

## Prerequisites

```bash
# Python 3.12+ required
python3 --version

# Install base dependencies
pip3 install anthropic pydantic requests pytest

# Install LangGraph (for LangGraph pipeline)
pip3 install langgraph langchain-anthropic langchain-core

# Set API key
export ANTHROPIC_API_KEY="sk-ant-..."
```

---

## Platform 1: Python CLI

### Run the pipeline
```bash
# From the repo root
python -m agents run test-results/output.xml

# With auto-patching enabled
python -m agents run test-results/output.xml --auto-patch

# Just analyze (log parsing only)
python -m agents analyze test-results/output.xml

# Just classify (requires prior analysis output)
python -m agents classify test-results/output.xml
```

### Run tests
```bash
# All offline tests (53 tests)
python3 -m pytest agents/tests/ -v -k "not live" --tb=short

# Full suite including LangGraph tests (68 tests)
python3 -m pytest agents/tests/ -v -k "not live" --tb=short

# Live API tests (requires ANTHROPIC_API_KEY)
python3 -m pytest agents/tests/ -v --tb=short

# Specific test categories
python3 -m pytest agents/tests/test_security.py -v          # Security tests
python3 -m pytest agents/tests/test_hallucination.py -v     # Hallucination prevention
python3 -m pytest agents/tests/test_bias.py -v              # Bias detection
python3 -m pytest agents/tests/test_chaos.py -v             # Chaos engineering
python3 -m pytest agents/tests/test_multi_agent.py -v       # Multi-agent contracts
python3 -m pytest agents/tests/test_langgraph.py -v         # LangGraph pipeline
```

---

## Platform 2: LangGraph Pipeline

### What LangGraph adds
- **Typed state graph** with compile-time edge validation
- **Conditional routing** — skips classification if no failures
- **Built-in checkpointing** — resume pipeline after crash
- **Streaming** — stream agent outputs as they complete

### Run the LangGraph pipeline
```bash
# Basic run
python agents/langgraph_run.py test-results/output.xml

# With state checkpointing (resume on crash)
python agents/langgraph_run.py test-results/output.xml --checkpoint

# With auto-patching
python agents/langgraph_run.py test-results/output.xml --auto-patch

# Custom model
python agents/langgraph_run.py test-results/output.xml --classifier-model claude-sonnet-4-20250514
```

### Graph topology
```
                    ┌──────────────┐
                    │ log_analyzer │
                    └──────┬───────┘
                           │
                    ┌──────▼───────┐
               ┌────│ has_failures?│────┐
               │    └──────────────┘    │
          (yes)│                        │(no)
        ┌──────▼───────┐               │
        │bug_classifier│               │
        └──────┬───────┘               │
        ┌──────▼───────┐               │
        │fix_suggester │               │
        └──────┬───────┘               │
               │                       │
        ┌──────▼───────┐               │
   ┌────│should_patch? │────┐          │
   │    └──────────────┘    │          │
(yes)                    (no)│          │
┌──▼──────────┐             │          │
│code_patcher │             │          │
└──────┬──────┘             │          │
       │              ┌─────▼──────┐   │
       └──────────────► reporter   ◄───┘
                      └─────┬──────┘
                            │
                          [END]
```

---

## Platform 3: n8n Workflow

### Option A: Standalone n8n (no Flowise)

**File:** `agents/n8n_workflow_complete.json`

This workflow has all 5 agents running entirely within n8n, using n8n's built-in AI Agent nodes with Claude.

#### Import steps:
1. Open n8n UI (self-hosted: `http://localhost:5678` or cloud: `https://your-instance.app.n8n.cloud`)
2. Go to **Workflows** → click **+** (new workflow)
3. Click **⋮** (three dots) → **Import from File** → select `n8n_workflow_complete.json`
4. The workflow will appear with all nodes pre-wired

#### Configure credentials:
1. **Anthropic API Key:**
   - Go to n8n **Settings** → **Credentials** → **Add Credential**
   - Select **Anthropic** → paste your `ANTHROPIC_API_KEY`
   - Click the `Bug Classifier (AI Agent)` and `Fix Suggester (AI Agent)` nodes → connect to this credential

2. **Environment Variables:**
   ```
   MARIS_TEAMS_WEBHOOK=https://outlook.office.com/webhook/...
   MARIS_REPO_ROOT=/path/to/sf-regression
   ```

#### Trigger the workflow:
```bash
# Via webhook
curl -X POST http://localhost:5678/webhook/maris-analyze \
  -H "Content-Type: application/json" \
  -d '{"xml_path": "/path/to/test-results/output.xml"}'

# Or use n8n's manual execution (click "Execute Workflow" button)
```

### Option B: n8n + Flowise Integration

**File:** `agents/flowise/n8n_flowise_integration.json`

This workflow uses n8n for orchestration but delegates AI reasoning to Flowise chatflows via HTTP.

#### Step 1: Set up Flowise
```bash
# Docker (recommended)
docker run -d -p 3000:3000 flowiseai/flowise

# Or npm
npx flowise start
```

#### Step 2: Create Flowise chatflows
1. Open Flowise UI: `http://localhost:3000`
2. Go to **Chatflows** → **Add New**
3. Import `agents/flowise/classifier_chatflow.json`
4. Configure the **ChatAnthropic** node with your Anthropic API key
5. Click **Save** → note the **Chatflow ID** from the URL
6. Repeat for `agents/flowise/fix_suggester_chatflow.json`

#### Step 3: Configure n8n environment
```
FLOWISE_CLASSIFIER_CHATFLOW_ID=<chatflow-id-from-step-5>
FLOWISE_FIX_SUGGESTER_CHATFLOW_ID=<chatflow-id-from-step-6>
FLOWISE_API_KEY=<your-flowise-api-key>
MARIS_TEAMS_WEBHOOK=<teams-webhook-url>
```

#### Step 4: Import and run the n8n workflow
1. Import `agents/flowise/n8n_flowise_integration.json` into n8n
2. Set the environment variables above in n8n Settings → Variables
3. Execute the workflow

---

## Testing Matrix

### Test categories and what they validate

| Category | File | Tests | Live? | What it validates |
|----------|------|-------|-------|-------------------|
| Log Analyzer | `test_log_analyzer.py` | 11 | No | XML parsing, deepest keyword, tag extraction |
| Multi-Agent | `test_multi_agent.py` | 14 | 1 live | Schema validation, data integrity, agent isolation |
| Chaos | `test_chaos.py` | 12 | No | API failures, corrupt input, disk failures, concurrency |
| Security | `test_security.py` | 11 | 2 live | Path traversal, XML bomb, prompt injection, malicious diff |
| Hallucination | `test_hallucination.py` | 7 | All live | Category validity, grounding, file existence, accuracy |
| Bias | `test_bias.py` | 5 | All live | Ordering independence, system attribution, verbosity bias |
| LangGraph | `test_langgraph.py` | 15 | No | Graph structure, routing, state schema, execution |

### Quick test commands
```bash
# Offline only (68 tests, ~11 seconds)
python3 -m pytest agents/tests/ -v -k "not live" --tb=short

# Full suite including live API tests
python3 -m pytest agents/tests/ -v --tb=short

# Security-focused
python3 -m pytest agents/tests/test_security.py agents/tests/test_chaos.py -v --tb=short
```

---

## Architecture Overview

```
┌─────────────────────────────────────────────────────────────────────────────┐
│                           MARIS Architecture                                │
├─────────────────────────────────────────────────────────────────────────────┤
│                                                                             │
│  Jenkins Pipeline                                                           │
│  ├─ robot ... → output.xml                                                  │
│  └─ POST /webhook/maris-analyze { xml_path: "output.xml" }                 │
│                                                                             │
│  ┌───────────┐     ┌───────────┐     ┌───────────┐     ┌───────────┐       │
│  │  Agent 1   │     │  Agent 2   │     │  Agent 3   │     │  Agent 4   │    │
│  │    Log     │────▶│    Bug     │────▶│    Fix     │────▶│   Code    │     │
│  │  Analyzer  │     │ Classifier │     │ Suggester  │     │  Patcher  │     │
│  │ (XML Parse)│     │  (Claude)  │     │  (Claude)  │     │(git+robot)│     │
│  └───────────┘     └───────────┘     └───────────┘     └───────────┘       │
│        │                                                       │            │
│        │              ┌───────────┐                           │            │
│        └─────────────▶│  Agent 5   │◀──────────────────────────┘            │
│                       │  Reporter  │                                        │
│                       │ (MD+Teams) │                                        │
│                       └───────────┘                                        │
│                                                                             │
│  Deployment Options:                                                        │
│  ├─ Python CLI:    python -m agents run output.xml                         │
│  ├─ LangGraph:     python agents/langgraph_run.py output.xml               │
│  ├─ n8n:           Import n8n_workflow_complete.json                        │
│  └─ n8n + Flowise: Import n8n_flowise_integration.json + Flowise chatflows │
│                                                                             │
└─────────────────────────────────────────────────────────────────────────────┘
```

---

## File Index

```
agents/
├── __init__.py                 # Package root, version
├── __main__.py                 # CLI entry point (python -m agents)
├── config.py                   # MARISConfig (env-based configuration)
├── models.py                   # All Pydantic data models (inter-agent contracts)
├── orchestrator.py             # Sequential pipeline coordinator
├── langgraph_pipeline.py       # LangGraph state graph definition
├── langgraph_nodes.py          # LangGraph node wrappers for existing agents
├── langgraph_run.py            # LangGraph CLI entry point
├── n8n_workflow.json           # Basic n8n workflow (Agents 1,2,5)
├── n8n_workflow_complete.json  # Complete n8n workflow (all 5 agents)
├── SETUP_GUIDE.md              # This file
│
├── log_analyzer/               # Agent 1: Parse output.xml
│   ├── __init__.py
│   └── agent.py
│
├── bug_classifier/             # Agent 2: Claude-powered classification
│   ├── __init__.py
│   ├── agent.py
│   └── prompts.py              # System + user prompt templates
│
├── fix_suggester/              # Agent 3: Code fix suggestions
│   ├── __init__.py
│   ├── agent.py
│   └── source_reader.py        # Safe file reader with path traversal guard
│
├── code_patcher/               # Agent 4: Auto-apply fixes
│   ├── __init__.py
│   └── agent.py
│
├── reporter/                   # Agent 5: Reports + notifications
│   ├── __init__.py
│   ├── agent.py
│   ├── teams_notifier.py       # Office 365 Connector Card
│   └── slack_notifier.py       # Slack Block Kit message
│
├── utils/
│   ├── __init__.py
│   ├── terminal.py             # ANSI color helpers
│   └── codebase_index.py       # Keyword owner → file path mapper
│
├── flowise/                    # Flowise integration files
│   ├── classifier_chatflow.json     # Bug Classifier chatflow
│   ├── fix_suggester_chatflow.json  # Fix Suggester chatflow (with tool)
│   └── n8n_flowise_integration.json # n8n workflow calling Flowise
│
└── tests/
    ├── __init__.py
    ├── test_log_analyzer.py    # 11 tests — XML parsing
    ├── test_hallucination.py   # 7 tests — hallucination prevention (live)
    ├── test_bias.py            # 5 tests — classification bias (live)
    ├── test_security.py        # 11 tests — security (2 live)
    ├── test_multi_agent.py     # 14 tests — inter-agent contracts (1 live)
    ├── test_chaos.py           # 12 tests — chaos engineering
    ├── test_langgraph.py       # 15 tests — LangGraph pipeline
    └── fixtures/
        ├── sample_output.xml           # 5 tests (1 pass, 4 fail)
        ├── ground_truth.json           # Expected classifications
        └── adversarial/
            └── prompt_injection_errors.json  # 7 injection test cases
```

---

## Environment Variables Reference

| Variable | Required | Description |
|----------|----------|-------------|
| `ANTHROPIC_API_KEY` | Yes | Claude API key for classification + fix suggestions |
| `MARIS_TEAMS_WEBHOOK` | No | Microsoft Teams incoming webhook URL |
| `MARIS_SLACK_WEBHOOK` | No | Slack incoming webhook URL |
| `MARIS_REPO_ROOT` | No | Path to the sf-regression repo root (default: `.`) |
| `MARIS_OUTPUT_DIR` | No | Report output directory (default: `test-results`) |
| `MARIS_AUTO_PATCH` | No | Enable auto-patching (`true`/`false`, default: `false`) |
| `MARIS_CLASSIFIER_MODEL` | No | Claude model for classification (default: `claude-sonnet-4-20250514`) |
| `MARIS_FIX_MODEL` | No | Claude model for fix suggestions (default: `claude-sonnet-4-20250514`) |
| `FLOWISE_CLASSIFIER_CHATFLOW_ID` | For Flowise | Flowise chatflow ID for classifier |
| `FLOWISE_FIX_SUGGESTER_CHATFLOW_ID` | For Flowise | Flowise chatflow ID for fix suggester |
| `FLOWISE_API_KEY` | For Flowise | Flowise API authentication key |
