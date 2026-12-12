#!/usr/bin/env bash
#
# PostToolUse hook: formats a Dart file right after the agent writes it.
#
# Formatting is the one CI check with a single correct answer, so it is fixed
# automatically rather than reported. Generated files are left alone: they are
# rewritten by build_runner and already formatted by it.
#
# Reads the hook payload on stdin, never blocks, never fails the tool call.

set -uo pipefail

readonly payload="$(cat)"

file="$(printf '%s' "$payload" | python3 -c '
import json, sys

try:
    data = json.load(sys.stdin)
except (json.JSONDecodeError, ValueError):
    sys.exit(0)

print(data.get("tool_input", {}).get("file_path", ""))
' 2>/dev/null)"

[[ -n "$file" && -f "$file" ]] || exit 0
[[ "$file" == *.dart ]] || exit 0
[[ "$file" == *.g.dart || "$file" == *.freezed.dart ]] && exit 0

command -v fvm >/dev/null 2>&1 || exit 0

cd "${CLAUDE_PROJECT_DIR:-$(dirname "$file")}" 2>/dev/null || exit 0
fvm dart format "$file" >/dev/null 2>&1

exit 0
