"""
Pydantic data models for inter-agent communication.

Every agent consumes and produces well-defined models,
making the pipeline composable and testable.
"""

from __future__ import annotations

from datetime import datetime
from enum import Enum
from typing import Optional

from pydantic import BaseModel, Field


# ── Enums ──────────────────────────────────────────────────────────────


class FailureCategory(str, Enum):
    UI_LOCATOR_CHANGE = "UI_LOCATOR_CHANGE"
    API_SCHEMA_CHANGE = "API_SCHEMA_CHANGE"
    ENVIRONMENT_DOWN = "ENVIRONMENT_DOWN"
    DATA_MISMATCH = "DATA_MISMATCH"
    TIMING_ISSUE = "TIMING_ISSUE"
    TEST_DATA_POLLUTION = "TEST_DATA_POLLUTION"
    MISSING_DEPENDENCY = "MISSING_DEPENDENCY"
    UNKNOWN = "UNKNOWN"


class AffectedSystem(str, Enum):
    ECOMMERCE = "Ecommerce"
    CRM = "CRM"
    SALESFORCE = "Salesforce"
    MYPROJECT = "MyProject"
    IME = "IME"
    PROJECT_SERVICE = "ProjectService"
    POSTGRESQL = "PostgreSQL"
    SFTP = "SFTP"
    DESIGN_SCHEDULER = "DesignScheduler"
    NA = "N/A"


class Priority(str, Enum):
    HIGH = "HIGH"
    MEDIUM = "MEDIUM"
    LOW = "LOW"


class PatchStatus(str, Enum):
    SUCCESS = "SUCCESS"
    FAILED = "FAILED"
    SKIPPED = "SKIPPED"
    NOT_ATTEMPTED = "NOT_ATTEMPTED"


# ── Agent 1: Log Analyzer ─────────────────────────────────────────────


class TestFailure(BaseModel):
    """Single test failure extracted from output.xml."""

    test_name: str
    suite_name: str
    tags: list[str] = Field(default_factory=list)
    elapsed_seconds: float
    failing_keyword: str
    keyword_owner: str = ""
    error_message: str
    full_keyword_chain: list[str] = Field(default_factory=list)


class RunSummary(BaseModel):
    """Overall run statistics from output.xml."""

    suite_name: str
    source_file: str = ""
    generated: str = ""
    total: int
    passed: int
    failed: int


class LogAnalysisResult(BaseModel):
    """Output of Agent 1: Log Analyzer."""

    run_summary: RunSummary
    failures: list[TestFailure]
    analyzed_at: datetime = Field(default_factory=datetime.now)


# ── Agent 2: Bug Classifier ───────────────────────────────────────────


class ClassifiedFailure(BaseModel):
    """Single failure with AI-powered classification."""

    test_failure: TestFailure
    category: FailureCategory
    affected_system: AffectedSystem
    priority: Priority
    root_cause: str
    suggested_fix_summary: str
    confidence: float = Field(ge=0.0, le=1.0, default=0.8)


class ClassificationResult(BaseModel):
    """Output of Agent 2: Bug Classifier."""

    run_summary: RunSummary
    classifications: list[ClassifiedFailure]
    classified_at: datetime = Field(default_factory=datetime.now)


# ── Agent 3: Fix Suggester ────────────────────────────────────────────


class SourceFileContext(BaseModel):
    """A relevant source file read for analysis."""

    file_path: str
    relevant_lines: str
    line_start: int = 0
    line_end: int = 0


class SuggestedFix(BaseModel):
    """A specific code fix suggested by the AI agent."""

    classified_failure: ClassifiedFailure
    source_files_analyzed: list[SourceFileContext] = Field(default_factory=list)
    fix_description: str
    file_to_modify: str = ""
    original_content: str = ""
    modified_content: str = ""
    confidence: float = Field(ge=0.0, le=1.0, default=0.5)
    is_auto_fixable: bool = False


class FixSuggestionResult(BaseModel):
    """Output of Agent 3: Fix Suggester."""

    run_summary: RunSummary
    suggested_fixes: list[SuggestedFix] = Field(default_factory=list)
    unfixable_failures: list[ClassifiedFailure] = Field(default_factory=list)
    suggested_at: datetime = Field(default_factory=datetime.now)


# ── Agent 4: Code Patcher ─────────────────────────────────────────────


class PatchResult(BaseModel):
    """Result of applying a single patch."""

    suggested_fix: SuggestedFix
    patch_status: PatchStatus
    branch_name: str = ""
    test_rerun_passed: Optional[bool] = None
    error_message: str = ""


class PatchingResult(BaseModel):
    """Output of Agent 4: Code Patcher."""

    run_summary: RunSummary
    patch_results: list[PatchResult] = Field(default_factory=list)
    branch_name: str = ""
    patched_at: datetime = Field(default_factory=datetime.now)


# ── Agent 5: Reporter ─────────────────────────────────────────────────


class ReportResult(BaseModel):
    """Output of Agent 5: Reporter."""

    markdown_report: str = ""
    json_report: dict = Field(default_factory=dict)
    report_file_path: str = ""
    teams_notification_sent: bool = False
    slack_notification_sent: bool = False
    reported_at: datetime = Field(default_factory=datetime.now)


# ── Pipeline State ─────────────────────────────────────────────────────


class PipelineState(BaseModel):
    """Tracks full pipeline state across all agents."""

    log_analysis: Optional[LogAnalysisResult] = None
    classification: Optional[ClassificationResult] = None
    fix_suggestions: Optional[FixSuggestionResult] = None
    patching: Optional[PatchingResult] = None
    report: Optional[ReportResult] = None
    pipeline_started_at: datetime = Field(default_factory=datetime.now)
    pipeline_completed_at: Optional[datetime] = None
    errors: list[str] = Field(default_factory=list)
