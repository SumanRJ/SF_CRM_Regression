"""
Dynamic codebase index — maps Robot Framework keyword owners to file paths.

Scans PageObjects/ and Resources/ directories at startup to build
a lookup table: keyword_owner → relative file path.
"""

from pathlib import Path


def build_keyword_owner_index(repo_root: str) -> dict[str, str]:
    """
    Scan the repository for .robot files and build a mapping of
    keyword owner name (filename without extension) → relative file path.

    Robot Framework sets `keyword_owner` on each keyword to the name of the
    resource file that defines it (the filename without .robot extension).
    """
    root = Path(repo_root)
    index: dict[str, str] = {}

    scan_dirs = ["PageObjects", "Resources"]
    for scan_dir in scan_dirs:
        target = root / scan_dir
        if not target.exists():
            continue
        for robot_file in target.rglob("*.robot"):
            owner_name = robot_file.stem  # filename without extension
            rel_path = str(robot_file.relative_to(root))
            # If duplicate name, keep the first one found
            # (PageObjects take priority since they're scanned first)
            if owner_name not in index:
                index[owner_name] = rel_path

    # Also include .Robot extension (some files use capital R)
    for scan_dir in scan_dirs:
        target = root / scan_dir
        if not target.exists():
            continue
        for robot_file in target.rglob("*.Robot"):
            owner_name = robot_file.stem
            rel_path = str(robot_file.relative_to(root))
            if owner_name not in index:
                index[owner_name] = rel_path

    return index


# ── System inference ──────────────────────────────────────────────────

# Map keyword owners or directory paths to affected systems
_SYSTEM_HINTS: dict[str, str] = {
    "Ecomm": "Ecommerce",
    "HomePage": "Ecommerce",
    "LoginPage": "Ecommerce",
    "RegisterCustomerPage": "Ecommerce",
    "CatalogPage": "Ecommerce",
    "GuestCheckout": "Ecommerce",
    "DesignServices": "Ecommerce",
    "CtoConnect": "Ecommerce",
    "ContactUs": "Ecommerce",
    "CRM": "CRM",
    "Salesforce": "Salesforce",
    "MyProject": "MyProject",
    "IME": "IME",
    "ATC": "Ecommerce",
    "DesignScheduler": "DesignScheduler",
    "Postgres": "PostgreSQL",
    "SFTP": "SFTP",
}


def infer_system(keyword_owner: str, file_path: str = "") -> str:
    """Guess the affected system from a keyword owner or file path."""
    search_text = f"{keyword_owner} {file_path}"
    for hint, system in _SYSTEM_HINTS.items():
        if hint.lower() in search_text.lower():
            return system
    return "N/A"
