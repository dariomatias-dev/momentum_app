#!/usr/bin/env bash
#
# Prints a hash of every source file the quality gate cares about, in its
# current working-tree state.
#
# scripts/verify.sh records this hash after a successful run, so a later
# check can tell whether the tree still matches a passing gate. Build
# outputs, coverage reports and other ignored paths are left out: they
# change on every run and would invalidate the stamp immediately.
#
# Works without a git repository: the files are then hashed directly.
#
# Usage: scripts/workspace_hash.sh

set -euo pipefail

export LC_ALL=C

readonly script_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
root="$(git -C "$script_dir" rev-parse --show-toplevel 2>/dev/null || true)"
[[ -n "$root" ]] || root="$(dirname "$script_dir")"
cd "$root"

# The code the gate compiles, analyses and tests. Documentation, workflows
# and scripts are deliberately absent, so editing a README never asks for a
# test run.
readonly sources=(
  lib
  test
  integration_test
  packages
  pubspec.yaml
  analysis_options.yaml
  l10n.yaml
  build.yaml
  dart_test.yaml
)

hash_files() {
  sort -z | xargs -0 shasum 2>/dev/null || true
}

if git rev-parse --is-inside-work-tree >/dev/null 2>&1; then
  {
    git status --porcelain -uall -- "${sources[@]}"
    git ls-files --modified --others --exclude-standard -z -- "${sources[@]}" \
      | hash_files
  } | shasum | cut -d' ' -f1
else
  existing=()
  for source in "${sources[@]}"; do
    [[ -e "$source" ]] && existing+=("$source")
  done
  find "${existing[@]}" -type f \
    -not -path '*/.dart_tool/*' -not -path '*/build/*' \
    -not -path '*/coverage/*' -print0 \
    | hash_files \
    | shasum | cut -d' ' -f1
fi
