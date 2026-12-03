#!/usr/bin/env python3
"""Check generated Mason output for unresolved variables and key scaffold files."""

from pathlib import Path
import re
import sys


def validate(root: Path, required: tuple[str, ...]) -> None:
    missing = [path for path in required if not (root / path).is_file()]
    if missing:
        raise SystemExit(f"{root}: missing expected files: {', '.join(missing)}")

    unresolved = []
    for path in root.rglob("*"):
        if not path.is_file():
            continue
        try:
            content = path.read_text(encoding="utf-8")
        except UnicodeDecodeError:
            continue
        if "{{" in content or "}}" in content:
            unresolved.append(str(path.relative_to(root)))

    if unresolved:
        raise SystemExit(
            f"{root}: unresolved Mason template markers in: {', '.join(unresolved)}"
        )

    agent_instructions = (root / "AGENTS.md").read_text(encoding="utf-8")
    skill_references = re.findall(r"`(skills/[^`]+)`", agent_instructions)
    missing_skills = [
        reference for reference in skill_references if not (root / reference).is_file()
    ]
    if missing_skills:
        raise SystemExit(
            f"{root}: AGENTS.md references missing skills: {', '.join(missing_skills)}"
        )


if len(sys.argv) != 3:
    raise SystemExit("Usage: validate_generated.py <standalone-dir> <melos-dir>")

validate(
    Path(sys.argv[1]),
    (
        "pubspec.yaml",
        "lib/main.dart",
        "lib/features/tasks/domain/use_cases/get_tasks.dart",
        "test/features/tasks/tasks_cubit_test.dart",
        "test/features/tasks/task_repository_impl_test.dart",
        "test/widget_test.dart",
        "AGENTS.md",
        ".github/copilot-instructions.md",
        "skills/conventional-commits/SKILL.md",
    ),
)
validate(
    Path(sys.argv[2]),
    (
        "pubspec.yaml",
        "apps/sample_app/pubspec.yaml",
        "packages/app_bootstrap/lib/di/injection.dart",
        "packages/features/test/features/tasks/tasks_cubit_test.dart",
        "packages/features/test/features/tasks/task_repository_impl_test.dart",
        "AGENTS.md",
        ".github/copilot-instructions.md",
        "skills/conventional-commits/SKILL.md",
    ),
)
