#!/usr/bin/env bash
set -euo pipefail

repo_root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
generated_root="$(mktemp -d)"
trap 'rm -rf "$generated_root"' EXIT

cd "$repo_root"
python3 -m json.tool renovate.json >/dev/null
PYTHONDONTWRITEBYTECODE=1 python3 -m unittest discover -s tool -p 'test_*.py'
python3 tool/check_template_consistency.py
mason get

standalone_dir="$generated_root/standalone"
melos_dir="$generated_root/melos"
example_source_dir="$generated_root/example-source"

make_brick() {
  local brick="$1"
  local project_name="$2"
  local project_description="$3"
  local organization="$4"
  local output_dir="$5"
  local config_path="$generated_root/${project_name}-mason.json"

  python3 -c 'import json,sys; open(sys.argv[1], "w").write(json.dumps({"project_name": sys.argv[2], "project_description": sys.argv[3], "organization": sys.argv[4]}))' \
    "$config_path" "$project_name" "$project_description" "$organization"
  mason make "$brick" \
    --config-path "$config_path" \
    --output-dir "$output_dir" \
    --on-conflict overwrite
}

make_brick \
  flutter_clean_architecture \
  sample_app \
  "Generated standalone CI fixture" \
  com.example \
  "$standalone_dir"

make_brick \
  flutter_clean_architecture_melos \
  sample_app \
  "Generated Melos CI fixture" \
  com.example \
  "$melos_dir"

make_brick \
  flutter_clean_architecture \
  example \
  "Mason Clean Architecture example" \
  com.example \
  "$example_source_dir"

python3 tool/validate_generated.py "$standalone_dir" "$melos_dir"
python3 tool/check_example_consistency.py "$example_source_dir" "$repo_root/example"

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

(
  cd "$repo_root/example"
  flutter pub get
  dart format --output=none --set-exit-if-changed lib test
  flutter analyze
  flutter test
)
