#!/usr/bin/env bash
#
# Captures every screen on each target into docs/media/<target>/: light and
# dark on the phones, light on the tablets, and the foldable closed and open.
#
# Usage: scripts/media/screenshots.sh [target...]

set -euo pipefail
export LC_ALL=C

readonly here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
readonly root="$(cd "$here/../.." && pwd)"
readonly adb="${ANDROID_HOME:-$HOME/Library/Android/sdk}/platform-tools/adb"
# Screens per theme.
readonly screens=6

capture() {
  local target="$1" id="$2" file="$3"
  # Each time: a device that just booted may drop the first request.
  "$here/clean_status_bar.sh" "$target" "$id"
  sleep 1
  case "$target" in
    android-*)
      # Through a file: with two displays, a warning comes on the output.
      "$adb" -s "$id" shell screencap -p /sdcard/shot.png </dev/null >/dev/null 2>&1
      "$adb" -s "$id" pull /sdcard/shot.png "$file" </dev/null >/dev/null
      ;;
    ios-*) xcrun simctl io "$id" screenshot "$file" </dev/null >/dev/null 2>&1 ;;
  esac
}

# Folding locks the screen, where the app can't draw.
posture() {
  "$adb" -s "$1" emu "$2" >/dev/null
  sleep 5
  "$adb" -s "$1" shell 'input keyevent KEYCODE_WAKEUP; wm dismiss-keyguard'
  sleep 2
}

# run <target> <id> <themes> <suffix>
run() {
  local target="$1" id="$2" themes="$3" suffix="$4"
  local out="$root/docs/media/$target" log taken=0 expected line name
  log="$(mktemp)"
  expected=$((screens * $(tr ',' '\n' <<<"$themes" | grep -c .)))
  mkdir -p "$out"

  while IFS= read -r line; do
    printf '%s\n' "$line" >>"$log"
    case "$line" in
      *"SHOT "*)
        name="${line##*SHOT }"
        name="${name//$'\r'/}"
        capture "$target" "$id" "$out/$name.png"
        taken=$((taken + 1))
        echo "$target/$name.png"
        ;;
    esac
  done < <(cd "$root" && fvm flutter test integration_test/screenshot_test.dart \
    -d "$id" --dart-define=THEMES="$themes" --dart-define=SUFFIX="$suffix" \
    </dev/null 2>&1)

  "$here/clean_status_bar.sh" "$target" "$id" off
  if ((taken != expected)) || ! grep -q 'All tests passed' "$log"; then
    echo "screenshots: $target gave $taken of $expected, log in $log" >&2
    return 1
  fi
  rm -f "$log"
}

[[ $# -gt 0 ]] ||
  set -- android-phone android-tablet android-foldable ios-phone ios-tablet

for target in "$@"; do
  id="$("$here/devices.sh" up "$target" | awk '{print $2}')"
  # A failed run must not leave the device on, with its bar overridden.
  trap '"$here/clean_status_bar.sh" "$target" "$id" off || true
    "$here/devices.sh" down "$target"' EXIT
  case "$target" in
    *-phone) run "$target" "$id" light,dark "" ;;
    *-tablet) run "$target" "$id" light "" ;;
    android-foldable)
      posture "$id" fold
      run "$target" "$id" light _closed
      posture "$id" unfold
      run "$target" "$id" light _open
      ;;
  esac
  "$here/devices.sh" down "$target"
  trap - EXIT
done
