#!/usr/bin/env bash
#
# Runs the same quality gate CI enforces, on the packages a change touched.
#
# The steps mirror the CI workflow, so a green run here means CI has no new
# reason to fail: generated output, localizations, formatting, analysis,
# tests and the coverage minimums, for the app and for packages/app_ui
# independently.
#
# Scope is derived from the working tree: only the packages with pending
# changes are checked. Outside a git repository there is nothing to diff
# against, so everything is checked.
#
# On success the workspace hash is recorded in .dart_tool/verify_stamp, so a
# later check can tell whether the tree still matches a passing run.
#
# A change to a document or to its media also runs scripts/check_docs.sh.
#
# Code generation runs on every invocation, and the run fails when it changed
# anything: CI regenerates from a clean checkout and rejects the build when
# the result differs from what was committed.
#
# Usage: scripts/verify.sh [--all | --app | --app-ui] [--skip-tests]
#
#   --all         Check the app and packages/app_ui, ignoring what changed.
#   --app         Check only the app. Used by the CI job of the same name.
#   --app-ui      Check only packages/app_ui. Used by its CI job.
#   --skip-tests  Generation, formatting and analysis only. For a quick
#                 mid-change check, never as the final gate.

set -euo pipefail

export LC_ALL=C

readonly app_minimum=90
readonly app_ui_minimum=95
readonly domain_minimum=100

readonly script_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
root="$(git -C "$script_dir" rev-parse --show-toplevel 2>/dev/null || true)"
in_git=true
if [[ -z "$root" ]]; then
  root="$(dirname "$script_dir")"
  in_git=false
fi
readonly root in_git
cd "$root"

check_all=false
only_app=false
only_app_ui=false
skip_tests=false

for arg in "$@"; do
  case "$arg" in
    --all) check_all=true ;;
    --app) only_app=true ;;
    --app-ui) only_app_ui=true ;;
    --skip-tests) skip_tests=true ;;
    -h|--help)
      sed -n '2,29p' "$0" | sed 's/^# \{0,1\}//'
      exit 0
      ;;
    *)
      echo "verify.sh: unknown option '$arg'" >&2
      exit 2
      ;;
  esac
done

if command -v fvm >/dev/null 2>&1; then
  flutter=(fvm flutter)
  dart=(fvm dart)
elif [[ "${CI:-}" == "true" ]]; then
  # CI installs the SDK pinned in .fvmrc directly, so the plain tools on the
  # PATH are already the right version.
  flutter=(flutter)
  dart=(dart)
else
  echo "verify.sh: fvm not found. Install it, then run 'fvm install'." >&2
  exit 1
fi
readonly flutter dart

step() {
  printf '\n\033[1m==> %s\033[0m\n' "$1"
}

generated_files() {
  find lib packages -type f \
    \( -name '*.g.dart' -o -name '*.freezed.dart' \
       -o -path 'lib/l10n/app_localizations*.dart' \) \
    -not -path '*/.dart_tool/*' -not -path '*/build/*' 2>/dev/null \
    | sort
}

# Fingerprints every generated file, so a regeneration that changes one can
# be told apart from one that confirms them all.
generated_fingerprint() {
  generated_files | while IFS= read -r file; do shasum "$file"; done | shasum
}

readonly has_l10n="$([[ -f lib/l10n/app_en.arb ]] && echo true || echo false)"

step "generate code and localizations"
before_generation="$(generated_fingerprint)"
"${dart[@]}" run build_runner build --delete-conflicting-outputs
if "$has_l10n"; then
  "${flutter[@]}" gen-l10n
fi

if [[ "$(generated_fingerprint)" != "$before_generation" ]]; then
  cat >&2 <<'MESSAGE'

Generated output was out of date and has just been refreshed. Review the
changes and commit them: CI regenerates from a clean checkout and fails when
the result differs from what the branch carries.
MESSAGE
  if "$in_git"; then
    git status --porcelain -- '*.g.dart' '*.freezed.dart' \
      'lib/l10n/app_localizations*.dart' >&2
  fi
  exit 1
fi

# The golden comparator is duplicated because packages/app_ui cannot import
# the app's tests; a copy that drifts would judge the two suites differently.
readonly comparator=test/helpers/parity_comparator.dart
readonly comparator_copy=packages/app_ui/test/helpers/parity_comparator.dart
if [[ -f "$comparator" || -f "$comparator_copy" ]]; then
  step "golden comparator copies"
  if ! cmp -s "$comparator" "$comparator_copy"; then
    echo "$comparator and $comparator_copy differ. Keep them identical." >&2
    exit 1
  fi
  echo "Identical."
fi

changed_paths() {
  git status --porcelain -uall -- \
    lib test integration_test packages \
    pubspec.yaml analysis_options.yaml l10n.yaml build.yaml dart_test.yaml \
    | sed -e 's/^...//' -e 's/.* -> //' -e 's/^"//' -e 's/"$//'
}

check_app=false
check_app_ui=false

if "$only_app" || "$only_app_ui"; then
  check_app="$only_app"
  check_app_ui="$only_app_ui"
elif "$check_all" || ! "$in_git"; then
  check_app=true
  check_app_ui=true
else
  while IFS= read -r path; do
    [[ -z "$path" ]] && continue
    case "$path" in
      packages/app_ui/*) check_app_ui=true ;;
      packages/*) ;;
      *) check_app=true ;;
    esac
  done < <(changed_paths)
fi

if "$check_all" || ! "$in_git" ||
  [[ -n "$(git status --porcelain -- '*.md' docs)" ]]; then
  step "documentation"
  "$script_dir/check_docs.sh"
fi

if ! "$check_app" && ! "$check_app_ui"; then
  echo "Nothing to verify: no pending changes under lib, test, packages, or the root manifests."
  echo "Pass --all to run the full gate anyway."
  exit 0
fi

# Lists the test files the gate runs in a package: every `*_test.dart` except
# the parity ones, which need reference images only a prepared machine has.
gate_test_files() {
  [[ -d "$1/test" ]] || return 0
  find "$1/test" -name '*_test.dart' -print0 \
    | xargs -0 grep -L "@Tags(\['parity'\])" 2>/dev/null || true
}

# Runs formatting, analysis, tests and the coverage gate for one package.
#
#   $1  directory to run in, relative to the repo root
#   $2  minimum line coverage percentage
#   $3  human-readable name, for the step headings
verify_package() {
  local dir="$1" minimum="$2" name="$3"
  local sources=()
  local source

  for source in lib test integration_test; do
    [[ -d "$dir/$source" ]] && sources+=("$source")
  done

  step "$name: format"
  (cd "$dir" && "${dart[@]}" format --output=none --set-exit-if-changed "${sources[@]}")

  step "$name: analyze"
  (cd "$dir" && "${flutter[@]}" analyze)

  if "$skip_tests"; then
    step "$name: tests skipped (--skip-tests)"
    return
  fi

  if [[ -z "$(gate_test_files "$dir")" ]]; then
    step "$name: no tests yet, test and coverage skipped"
    return
  fi

  step "$name: test"
  rm -rf "$dir/coverage"
  # Parity tests compare against reference images that only exist on a
  # prepared machine, so the gate leaves them out.
  (cd "$dir" && "${flutter[@]}" test --coverage --exclude-tags parity)

  step "$name: coverage (minimum ${minimum}%)"
  "$script_dir/check_coverage.sh" "$dir/coverage/lcov.info" "$minimum"
}

if "$check_app_ui"; then
  verify_package packages/app_ui "$app_ui_minimum" "app_ui"
fi

if "$check_app"; then
  if "$has_l10n"; then
    step "momentum: localizations"
    "$script_dir/check_l10n.sh"
  fi

  verify_package . "$app_minimum" "momentum"

  if ! "$skip_tests"; then
    step "momentum: domain coverage (minimum ${domain_minimum}%)"
    "$script_dir/check_coverage.sh" coverage/lcov.info "$domain_minimum" \
      'lib/src/features/[^/]+/domain/'
  fi
fi

if "$skip_tests"; then
  printf '\n\033[1mPartial run: tests were skipped, no stamp recorded.\033[0m\n'
  exit 0
fi

# A run limited to one package says nothing about the other, so it leaves
# the stamp alone.
if ! "$only_app" && ! "$only_app_ui"; then
  mkdir -p .dart_tool
  "$script_dir/workspace_hash.sh" > .dart_tool/verify_stamp
fi

printf '\n\033[1;32mAll checks passed.\033[0m\n'
