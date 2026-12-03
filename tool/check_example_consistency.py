#!/usr/bin/env python3
"""Ensure the checked-in example matches generated standalone template files."""

from pathlib import Path
import sys


if len(sys.argv) != 3:
    raise SystemExit("Usage: check_example_consistency.py <generated-dir> <example-dir>")

generated = Path(sys.argv[1])
example = Path(sys.argv[2])
ignored = {"pubspec.lock"}
differences: list[str] = []

for source in sorted(path for path in generated.rglob("*") if path.is_file()):
    relative = source.relative_to(generated)
    if relative.as_posix() in ignored:
        continue
    destination = example / relative
    if not destination.is_file():
        differences.append(f"missing {relative}")
    elif source.read_bytes() != destination.read_bytes():
        differences.append(f"differs {relative}")

if differences:
    raise SystemExit("Example is out of sync with the standalone brick:\n  " + "\n  ".join(differences))

print("The example matches all standalone brick files.")
