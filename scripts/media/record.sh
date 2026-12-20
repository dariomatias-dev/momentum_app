#!/usr/bin/env bash
#
# Records the same tour on each target, unfolding halfway on the foldable: the
# video into build/media/<target>/, out of git, and its GIF preview into
# docs/media/<target>/.
#
# Usage: scripts/media/record.sh [target...]

set -euo pipefail
export LC_ALL=C

readonly here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
readonly root="$(cd "$here/../.." && pwd)"
readonly adb="${ANDROID_HOME:-$HOME/Library/Android/sdk}/platform-tools/adb"
readonly on_device=/sdcard/demo.mp4

command -v ffmpeg >/dev/null || {
  echo "record: ffmpeg is needed" >&2
  exit 1
}

recorder=""

# The recording sizes keep within what the encoder of an emulator takes.
start_recording() {
  local target="$1" id="$2" raw="$3" size=()
  case "$target" in
    android-tablet) size=(--size 1280x800) ;;
    android-foldable) size=(--size 1038x1076) ;;
  esac
  case "$target" in
    android-*)
      "$adb" -s "$id" shell screenrecord --bit-rate 8000000 \
        ${size[@]+"${size[@]}"} "$on_device" </dev/null >/dev/null 2>&1 &
      ;;
    ios-*)
      xcrun simctl io "$id" recordVideo --codec=h264 --force "$raw" \
        </dev/null >/dev/null 2>&1 &
      ;;
  esac
  recorder=$!
}

stop_recording() {
  local target="$1" id="$2" raw="$3"
  [[ -n "$recorder" ]] || return 0
  case "$target" in
    android-*)
      "$adb" -s "$id" shell pkill -2 screenrecord </dev/null || true
      wait "$recorder" 2>/dev/null || true
      sleep 1
      "$adb" -s "$id" pull "$on_device" "$raw" </dev/null >/dev/null
      ;;
    ios-*)
      kill -INT "$recorder"
      wait "$recorder" 2>/dev/null || true
      ;;
  esac
  recorder=""
}

# Folding locks the screen, where the app can't draw and the test would hang.
posture() {
  "$adb" -s "$1" emu "$2" </dev/null >/dev/null
  sleep 1
  "$adb" -s "$1" shell 'input keyevent KEYCODE_WAKEUP; wm dismiss-keyguard' \
    </dev/null
}

# How long to cut from the start, to leave a moment before the first move.
still_lead() {
  ffmpeg -nostats -loglevel error -i "$1" -vf \
    "fps=30,freezedetect=n=0.0005:d=0.5,metadata=print:file=-" -f null - |
    awk -F= '/freeze_start/ { start = $2 }
      /freeze_end/ && !done { done = 1; if (start < 1) lead = $2 - 1.2 }
      END { print (lead > 0 ? lead : 0) }'
}

# Smaller than the screen and in a format every browser plays.
h264() {
  local input="$1" output="$2"
  shift 2
  ffmpeg -y -loglevel error -i "$input" -an "$@" \
    -c:v libx264 -crf 27 -pix_fmt yuv420p -movflags +faststart "$output"
}

# The stillness at the start is only measurable once the frames are regular.
encode() {
  h264 "$1" "$1.regular.mp4" -vf \
    "fps=30,scale='if(gt(iw,ih),min(1280,iw),min(720,iw))':-2"
  local lead
  lead="$(still_lead "$1.regular.mp4")"
  h264 "$1.regular.mp4" "$2" -ss "$lead"
}

# record <target> <id> <scene>
record() {
  local target="$1" id="$2" scene="$3"
  local out="$root/build/media/$target" preview="$root/docs/media/$target"
  local work log line
  work="$(mktemp -d)"
  local part="$work/raw.mp4"
  log="$work/test.log"
  mkdir -p "$out" "$preview"
  "$here/clean_status_bar.sh" "$target" "$id"
  sleep 3
  "$here/clean_status_bar.sh" "$target" "$id"

  while IFS= read -r line; do
    printf '%s\n' "$line" >>"$log"
    case "${line//$'\r'/}" in
      *"CUE start") start_recording "$target" "$id" "$part" ;;
      *"CUE stop") stop_recording "$target" "$id" "$part" ;;
      *"CUE unfold") posture "$id" unfold ;;
      *"CUE fold")
        # Left out of the video: folding shows the lock screen.
        stop_recording "$target" "$id" "$part"
        posture "$id" fold
        sleep 1
        part="$work/closed.mp4"
        start_recording "$target" "$id" "$part"
        ;;
    esac
  done < <(cd "$root" && fvm flutter test \
    "integration_test/demo/${scene}_test.dart" -d "$id" </dev/null 2>&1)

  stop_recording "$target" "$id" "$part"
  "$here/clean_status_bar.sh" "$target" "$id" off
  if ! grep -q 'All tests passed' "$log" || [[ ! -s "$work/raw.mp4" ]]; then
    echo "record: $target failed, log in $log" >&2
    return 1
  fi
  if [[ -s "$work/closed.mp4" ]]; then
    printf "file '%s'\n" "$work/raw.mp4" "$work/closed.mp4" >"$work/parts.txt"
    ffmpeg -y -loglevel error -f concat -safe 0 -i "$work/parts.txt" \
      -c copy "$work/joined.mp4"
    mv "$work/joined.mp4" "$work/raw.mp4"
  fi
  encode "$work/raw.mp4" "$out/$scene.mp4"
  "$here/to_gif.sh" "$out/$scene.mp4"
  mv "$out/$scene.gif" "$preview/$scene.gif"
  rm -rf "$work"
  echo "docs/media/$target/$scene.gif, build/media/$target/$scene.mp4"
}

[[ $# -gt 0 ]] ||
  set -- android-phone android-foldable

for target in "$@"; do
  id="$("$here/devices.sh" up "$target" | awk '{print $2}')"
  # A failed run must not leave the device on, with its bar overridden.
  trap '"$here/clean_status_bar.sh" "$target" "$id" off || true
    "$here/devices.sh" down "$target"' EXIT
  if [[ "$target" == android-foldable ]]; then
    posture "$id" fold
    sleep 4
    record "$target" "$id" fold
    posture "$id" unfold
  else
    record "$target" "$id" tour
  fi
  "$here/devices.sh" down "$target"
  trap - EXIT
done
