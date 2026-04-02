"""
LangGraph node functions — thin wrappers around existing MARIS agents.

Each node function:
1. Takes the shared MARISState TypedDict
2. Runs the corresponding agent
3. Returns a dict of state updates
"""

from typing import Any

from agents.bug_classifier import BugClassifierAgent
from agents.code_patcher import CodePatcherAgent
from agents.config import MARISConfig
from agents.fix_suggester import FixSuggesterAgent
from agents.log_analyzer import LogAnalyzerAgent
from agents.models import PipelineState
from agents.reporter import ReporterAgent
from agents.utils.terminal import BOLD, CYAN, GREEN, c


def log_analyzer_node(state: dict) -> dict:
    """Agent 1: Parse output.xml and extract failures."""
    print(c("\n[LangGraph] Running log_analyzer node...", CYAN, BOLD))
    agent = LogAnalyzerAgent()
    result = agent.run(state["xml_path"])
    return {"log_analysis": result}


def bug_classifier_node(state: dict) -> dict:
    """Agent 2: Classify each failure using Claude."""
    print(c("\n[LangGraph] Running bug_classifier node...", CYAN, BOLD))
    config = state.get("config") or MARISConfig()
    agent = BugClassifierAgent(model=config.classifier_model)
    result = agent.run(state["log_analysis"])
    return {"classification": result}


def fix_suggester_node(state: dict) -> dict:
    """Agent 3: Read source code and suggest fixes."""
    print(c("\n[LangGraph] Running fix_suggester node...", CYAN, BOLD))
    config = state.get("config") or MARISConfig()
    agent = FixSuggesterAgent(
        repo_root=config.repo_root,
        model=config.fix_model,
    )
    result = agent.run(state["classification"])
    return {"fix_suggestions": result}


def code_patcher_node(state: dict) -> dict:
    """Agent 4: Apply fixes, create git branch, re-run tests."""
    print(c("\n[LangGraph] Running code_patcher node...", CYAN, BOLD))
    config = state.get("config") or MARISConfig()
    agent = CodePatcherAgent(
        repo_root=config.repo_root,
        min_confidence=config.auto_patch_min_confidence,
        rerun_timeout=config.test_rerun_timeout_seconds,
    )
    result = agent.run(state["fix_suggestions"])
    return {"patching": result}


def reporter_node(state: dict) -> dict:
    """Agent 5: Generate reports and send notifications."""
    print(c("\n[LangGraph] Running reporter node...", CYAN, BOLD))
    config = state.get("config") or MARISConfig()

    # Build PipelineState from the graph state
    pipeline_state = PipelineState(
        log_analysis=state.get("log_analysis"),
        classification=state.get("classification"),
        fix_suggestions=state.get("fix_suggestions"),
        patching=state.get("patching"),
        errors=state.get("errors", []),
    )

    agent = ReporterAgent(
        output_dir=config.output_dir,
        teams_webhook_url=config.teams_webhook_url,
        slack_webhook_url=config.slack_webhook_url,
    )
    result = agent.run(pipeline_state)
    return {"report": result}


# ── Routing functions ──────────────────────────────────────────────────


def has_failures(state: dict) -> str:
    """Route based on whether there are test failures."""
    analysis = state.get("log_analysis")
    if analysis and analysis.failures:
        return "bug_classifier"
    return "reporter"


def should_patch(state: dict) -> str:
    """Route based on whether auto-patching should happen."""
    config = state.get("config") or MARISConfig()
    fix_suggestions = state.get("fix_suggestions")

    if not config.auto_patch:
        return "reporter"

    if fix_suggestions and any(
        f.is_auto_fixable and f.confidence >= config.auto_patch_min_confidence
        for f in fix_suggestions.suggested_fixes
    ):
        return "code_patcher"

    return "reporter"
