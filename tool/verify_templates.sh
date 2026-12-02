#!/usr/bin/env bash
set -euo pipefail

repo_root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
generated_root="$(mktemp -d)"
trap 'rm -rf "$generated_root"' EXIT

cd "$repo_root"
python3 -m json.tool renovate.json >/dev/null
python3 tool/check_template_consistency.py
mason get

standalone_dir="$generated_root/standalone"
melos_dir="$generated_root/melos"

mason make flutter_clean_architecture \
  --project_name sample_app \
  --project_description "Generated standalone CI fixture" \
  --organization com.example \
  --output-dir "$standalone_dir"

mason make flutter_clean_architecture_melos \
  --project_name sample_app \
  --project_description "Generated Melos CI fixture" \
  --organization com.example \
  --output-dir "$melos_dir"

python3 tool/validate_generated.py "$standalone_dir" "$melos_dir"

(
  cd "$standalone_dir"
  flutter pub get
  dart format --output=none --set-exit-if-changed lib test
  flutter analyze
  flutter test
)

(
  cd "$melos_dir"
  flutter pub get
  dart run melos bootstrap
  dart format --output=none --set-exit-if-changed .
  dart run melos run check
)
