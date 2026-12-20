#!/usr/bin/env bash
#
# Checks the documentation: every document has the same sections in the three
# languages, the paths it names exist and the media stay small.
#
# Usage: scripts/check_docs.sh

set -euo pipefail

export LC_ALL=C

cd "$(dirname "${BASH_SOURCE[0]}")/.."

failed=0
fail() {
  echo "check_docs: $1" >&2
  failed=1
}

# The documents written in the three languages, by their English file.
documents() {
  {
    echo README.md
    find docs packages/*/README.md -name '*.md' 2>/dev/null
  } | grep -vE '\.(es|pt-BR)\.md$' | grep -v '^docs/media/' | sort -u
}

# The levels of the headings, leaving out the comments of code blocks.
outline() {
  awk '/^```/ { code = !code; next }
    !code && /^##?#? / { sub(/ .*/, ""); print }' "$1"
}

while IFS= read -r english; do
  [[ -f "$english" ]] || continue
  files=("$english")
  for language in es pt-BR; do
    translation="${english%.md}.$language.md"
    if [[ ! -f "$translation" ]]; then
      fail "$english has no $translation"
      continue
    fi
    files+=("$translation")
    [[ "$(outline "$english")" == "$(outline "$translation")" ]] ||
      fail "$translation has other sections than $english"
  done

  # A path may be written from the root or from the package of the document.
  base=.
  [[ "$english" == packages/*/README.md ]] && base="$(dirname "$english")"
  for file in "${files[@]}"; do
    while IFS= read -r path; do
      [[ -z "$path" || -e "$path" || -e "$base/$path" ]] ||
        fail "$file names $path, which does not exist"
    done < <(grep -oE '`(lib|test|scripts|packages|docs)/[^` <>*{}]*`' "$file" |
      tr -d '`' | sed -E 's/:[0-9]+$//' | sort -u)
  done
done < <(documents)

# Media are kept in git, so each has a size it may not pass, in megabytes.
while IFS= read -r file; do
  [[ -z "$file" ]] && continue
  case "$file" in
    *.gif) limit=5 ;;
    *) limit=8 ;;
  esac
  (($(wc -c <"$file") <= limit * 1024 * 1024)) ||
    fail "$file is over $limit MB"
done < <(find docs/media -type f \( -name '*.gif' -o -name '*.png' \
  -o -name '*.mp4' \) 2>/dev/null)

((failed == 0)) || exit 1
echo "Documentation is consistent."
