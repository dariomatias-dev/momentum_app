#!/usr/bin/env bash
#
# Fails when line coverage in an lcov report falls below a minimum.
#
# Generated sources are excluded: they mirror hand-written declarations, and
# counting them drags the number away from the code a test could actually
# cover.
#
# Usage: scripts/check_coverage.sh <lcov-file> <minimum-percent> [path-regex]
#
#   path-regex  Count only source files whose path matches it. Used to hold
#               the feature domains to a stricter minimum than the app.

set -euo pipefail

export LC_ALL=C

readonly usage="usage: check_coverage.sh <lcov-file> <minimum-percent> [path-regex]"
readonly lcov_file="${1:?$usage}"
readonly minimum="${2:?$usage}"
readonly only="${3:-}"

if [[ ! -f "$lcov_file" ]]; then
  echo "No coverage report at $lcov_file. Run 'fvm flutter test --coverage' first." >&2
  exit 1
fi

awk -v minimum="$minimum" -v only="$only" '
  /^SF:/ {
    file = substr($0, 4)
    skip = (file ~ /\.g\.dart$/) ||
           (file ~ /\.freezed\.dart$/) ||
           (file ~ /lib\/l10n\//) ||
           # Drift table declarations: read by the generator to emit
           # *.g.dart, never executed at runtime.
           (file ~ /lib\/src\/core\/database\/tables\//) ||
           (only != "" && file !~ only)
    next
  }
  /^DA:/ {
    if (skip) next
    split(substr($0, 4), fields, ",")
    total++
    if (fields[2] > 0) hit++
  }
  END {
    scope = (only == "") ? "" : " in " only
    if (total == 0) {
      if (only != "") {
        printf "Line coverage%s: no matching files yet.\n", scope
        exit 0
      }
      print "No coverable lines found. Is the report empty?" > "/dev/stderr"
      exit 1
    }
    percent = 100 * hit / total
    printf "Line coverage%s: %.1f%% (%d/%d), minimum %s%%\n", scope, percent, hit, total, minimum
    if (percent + 0.05 < minimum) {
      printf "Coverage fell below the minimum.\n" > "/dev/stderr"
      exit 1
    }
  }
' "$lcov_file"
