#!/usr/bin/env python3
"""Validate a lockstep Mason brick tag and assemble release notes."""

from pathlib import Path
import re
import sys


ROOT = Path(__file__).resolve().parents[1]
BRICKS = ("flutter_clean_architecture", "flutter_clean_architecture_melos")
SEMVER_TAG = re.compile(r"v(0|[1-9][0-9]*)\.(0|[1-9][0-9]*)\.(0|[1-9][0-9]*)\Z")


def _brick_version(brick_dir: Path) -> str:
    match = re.search(
        r"^version:\s*['\"]?([^'\"\s]+)",
        (brick_dir / "brick.yaml").read_text(encoding="utf-8"),
        re.MULTILINE,
    )
    if match is None:
        raise ValueError(f"Missing version in {brick_dir / 'brick.yaml'}")
    return match.group(1)


def _changelog_section(brick_dir: Path, version: str) -> str:
    changelog = (brick_dir / "CHANGELOG.md").read_text(encoding="utf-8")
    lines = changelog.splitlines()
    heading = f"## {version}"
    try:
        start = lines.index(heading)
    except ValueError as error:
        changelog_path = brick_dir / "CHANGELOG.md"
        raise ValueError(f"Missing {heading} section in {changelog_path}") from error

    end = next(
        (
            index
            for index in range(start + 1, len(lines))
            if lines[index].startswith("## ")
        ),
        len(lines),
    )
    content = "\n".join(lines[start + 1 : end]).strip()
    if not content:
        raise ValueError(f"Empty {heading} section in {brick_dir / 'CHANGELOG.md'}")
    return content


def build_release_notes(tag: str, root: Path = ROOT) -> str:
    match = SEMVER_TAG.fullmatch(tag)
    if match is None:
        raise ValueError(f"Release tag must use vMAJOR.MINOR.PATCH format: {tag}")
    version = ".".join(match.groups())

    sections: list[str] = []
    for brick in BRICKS:
        brick_dir = root / brick
        actual_version = _brick_version(brick_dir)
        if actual_version != version:
            version_message = (
                f"{brick}/brick.yaml has version {actual_version}; "
                f"tag requires {version}"
            )
            raise ValueError(
                version_message
            )
        sections.append(
            f"## {brick}\n\n{_changelog_section(brick_dir, version)}"
        )

    return f"# Mason bricks {tag}\n\n" + "\n\n".join(sections) + "\n"


def main(argv: list[str]) -> int:
    if len(argv) != 3:
        print("Usage: prepare_release.py <tag> <release-notes-path>", file=sys.stderr)
        return 2

    tag, output_path = argv[1:]
    try:
        notes = build_release_notes(tag)
    except ValueError as error:
        print(error, file=sys.stderr)
        return 1

    Path(output_path).write_text(notes, encoding="utf-8")
    return 0


if __name__ == "__main__":
    raise SystemExit(main(sys.argv))
