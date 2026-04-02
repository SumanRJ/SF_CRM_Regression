"""
Source file reader — resolves keyword owners to file paths and reads content.
"""

import os
from pathlib import Path

from agents.utils.codebase_index import build_keyword_owner_index


class SourceReader:
    """Reads source files relevant to a failure based on keyword_owner."""

    def __init__(self, repo_root: str):
        self.repo_root = Path(repo_root).resolve()
        self._index = build_keyword_owner_index(str(self.repo_root))

    def resolve_file(self, keyword_owner: str) -> str | None:
        """Resolve a keyword owner name to a relative file path."""
        return self._index.get(keyword_owner)

    def read_file(self, relative_path: str) -> str | None:
        """
        Read a file from the repo safely. Returns None if the file
        doesn't exist or is outside the repo root (path traversal guard).
        """
        full_path = (self.repo_root / relative_path).resolve()

        # Security: ensure the path stays within repo root
        if not str(full_path).startswith(str(self.repo_root)):
            return None

        if not full_path.exists():
            return None

        try:
            return full_path.read_text(encoding="utf-8", errors="replace")
        except (OSError, PermissionError):
            return None

    def read_for_keyword_owner(self, keyword_owner: str) -> tuple[str, str] | None:
        """
        Given a keyword owner, resolve to file path and read contents.
        Returns (relative_path, content) or None.
        """
        rel_path = self.resolve_file(keyword_owner)
        if not rel_path:
            return None

        content = self.read_file(rel_path)
        if content is None:
            return None

        return (rel_path, content)
