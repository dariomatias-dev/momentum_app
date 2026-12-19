#!/usr/bin/env bash
#
# Puts a fixed status bar on a device: 10:00, full battery and no
# notifications, so captures don't change from one run to the next.
#
# Usage: scripts/media/clean_status_bar.sh <target> <device id> [off]

set -euo pipefail
export LC_ALL=C

readonly adb="${ANDROID_HOME:-$HOME/Library/Android/sdk}/platform-tools/adb"
readonly target="${1:?usage: clean_status_bar.sh <target> <id> [off]}"
readonly id="${2:?usage: clean_status_bar.sh <target> <id> [off]}"
readonly mode="${3:-on}"

demo() {
  "$adb" -s "$id" shell am broadcast -a com.android.systemui.demo \
    -e command "$@" >/dev/null
}

case "$target" in
  android-*)
    if [[ "$mode" == off ]]; then
      demo exit
      exit 0
    fi
    "$adb" -s "$id" shell settings put global sysui_demo_allowed 1
    demo enter
    demo clock -e hhmm 1000
    demo battery -e level 100 -e plugged false
    demo network -e wifi show -e level 4
    demo network -e mobile hide
    demo notifications -e visible false
    ;;
  ios-*)
    if [[ "$mode" == off ]]; then
      xcrun simctl status_bar "$id" clear
      exit 0
    fi
    # A full date also sets the one tablets show.
    xcrun simctl status_bar "$id" override \
      --time "2026-12-08T10:00:00.000-03:00" \
      --batteryState discharging --batteryLevel 100 \
      --wifiBars 3 --cellularBars 4
    ;;
  *)
    echo "clean_status_bar: unknown target $target" >&2
    exit 1
    ;;
esac
