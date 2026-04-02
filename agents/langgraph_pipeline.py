"""
LangGraph pipeline definition for MARIS.

Builds a compiled StateGraph with conditional routing:
  log_analyzer → [has_failures?] → bug_classifier → fix_suggester
                                              → [should_patch?] → code_patcher → reporter
                                                                → reporter
                       (no failures) ─────────────────────────────→ reporter → END
"""

from __future__ import annotations

from typing import Annotated, Any, Optional

from langgraph.graph import END, StateGraph
from langgraph.graph.message import add_messages

from agents.config import MARISConfig
from agents.models import (
    ClassificationResult,
    FixSuggestionResult,
    LogAnalysisResult,
    PatchingResult,
    ReportResult,
)

from .langgraph_nodes import (
    bug_classifier_node,
    code_patcher_node,
    fix_suggester_node,
    has_failures,
    log_analyzer_node,
    reporter_node,
    should_patch,
)


# ── State schema ──────────────────────────────────────────────────────
# LangGraph uses TypedDict for state. We store the same data as our
# Pydantic PipelineState but in a format LangGraph can manage.

from typing import TypedDict


class MARISState(TypedDict, total=False):
    """Shared state passed between all graph nodes."""

    # Input
    xml_path: str
    config: MARISConfig

    # Agent outputs (populated as pipeline progresses)
    log_analysis: Optional[LogAnalysisResult]
    classification: Optional[ClassificationResult]
    fix_suggestions: Optional[FixSuggestionResult]
    patching: Optional[PatchingResult]
    report: Optional[ReportResult]

    # Error tracking
    errors: list[str]


# ── Graph builder ─────────────────────────────────────────────────────


def build_maris_graph() -> StateGraph:
    """
    Build and return the compiled MARIS LangGraph pipeline.

    Graph topology:
        log_analyzer
            ↓
        has_failures? ──(no)──→ reporter → END
            ↓ (yes)
        bug_classifier
            ↓
        fix_suggester
            ↓
        should_patch? ──(no)──→ reporter → END
            ↓ (yes)
        code_patcher
            ↓
        reporter → END
    """
    graph = StateGraph(MARISState)

    # ── Add nodes ──────────────────────────────────────────────────
    graph.add_node("log_analyzer", log_analyzer_node)
    graph.add_node("bug_classifier", bug_classifier_node)
    graph.add_node("fix_suggester", fix_suggester_node)
    graph.add_node("code_patcher", code_patcher_node)
    graph.add_node("reporter", reporter_node)

    # ── Set entry point ────────────────────────────────────────────
    graph.set_entry_point("log_analyzer")

    # ── Conditional edge: has failures? ────────────────────────────
    graph.add_conditional_edges(
        "log_analyzer",
        has_failures,
        {
            "bug_classifier": "bug_classifier",
            "reporter": "reporter",
        },
    )

    # ── Sequential edges ───────────────────────────────────────────
    graph.add_edge("bug_classifier", "fix_suggester")

    # ── Conditional edge: should auto-patch? ───────────────────────
    graph.add_conditional_edges(
        "fix_suggester",
        should_patch,
        {
            "code_patcher": "code_patcher",
            "reporter": "reporter",
        },
    )

    graph.add_edge("code_patcher", "reporter")

    # ── Terminal edge ──────────────────────────────────────────────
    graph.add_edge("reporter", END)

    return graph


def compile_maris_pipeline(checkpointer=None):
    """
    Build, compile, and return the MARIS pipeline.

    Args:
        checkpointer: Optional LangGraph checkpointer for state persistence.
                      Use MemorySaver() for in-memory, SqliteSaver for disk.
    """
    graph = build_maris_graph()
    return graph.compile(checkpointer=checkpointer)
