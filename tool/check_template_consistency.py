#!/usr/bin/env python3
"""Keep duplicated generated guidance, lint profiles, and dependency pins aligned."""

from collections import defaultdict
from pathlib import Path
import re


ROOT = Path(__file__).resolve().parents[1]
STANDALONE = ROOT / "flutter_clean_architecture" / "__brick__"
MELOS = ROOT / "flutter_clean_architecture_melos" / "__brick__"


def require_equal_files(paths: list[Path], label: str) -> None:
    contents = [path.read_bytes() for path in paths]
    if any(content != contents[0] for content in contents[1:]):
        raise SystemExit(f"Shared {label} differs between templates: {paths}")


skill_files = sorted((STANDALONE / "skills").rglob("SKILL.md"))
if not skill_files:
    raise SystemExit("No generated skills found")
for standalone_skill in skill_files:
    relative = standalone_skill.relative_to(STANDALONE)
    melos_skill = MELOS / relative
    if not melos_skill.is_file():
        raise SystemExit(f"Melos template is missing {relative}")
    require_equal_files([standalone_skill, melos_skill], str(relative))

analysis_options = [
    STANDALONE / "analysis_options.yaml",
    MELOS / "analysis_options.yaml",
    MELOS / "apps" / "{{project_name}}" / "analysis_options.yaml",
    MELOS / "packages" / "core" / "analysis_options.yaml",
    MELOS / "packages" / "features" / "analysis_options.yaml",
    MELOS / "packages" / "app_bootstrap" / "analysis_options.yaml",
]
require_equal_files(analysis_options, "lint profile")

versions: dict[str, set[str]] = defaultdict(set)
dependency_line = re.compile(r"^\s{2}([A-Za-z0-9_]+):\s+\^([0-9]+\.[0-9]+\.[0-9]+)\s*$")
for pubspec in [
    *STANDALONE.rglob("pubspec.yaml"),
    *MELOS.rglob("pubspec.yaml"),
]:
    for line in pubspec.read_text(encoding="utf-8").splitlines():
        match = dependency_line.match(line)
        if match:
            versions[match.group(1)].add(match.group(2))

for package in (
    "bloc_test",
    "dio",
    "equatable",
    "flutter_bloc",
    "flutter_lints",
    "fpdart",
    "get_it",
    "go_router",
    "material_ui",
):
    if len(versions[package]) > 1:
        raise SystemExit(f"Inconsistent {package} constraints: {sorted(versions[package])}")

print("Template skills, lint profiles, and shared package constraints are aligned.")
