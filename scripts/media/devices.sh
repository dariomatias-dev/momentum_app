#!/usr/bin/env bash
#
# Creates and boots the devices the screenshots and videos are taken on, and
# prints "<target> <device id>" for each, which the other scripts read.
#
# Usage: scripts/media/devices.sh [up|down] [target...]
#
# Targets: android-phone android-tablet android-foldable ios-phone ios-tablet
# (all of them by default). A preferred model that isn't installed gives way
# to the newest of its family.

set -euo pipefail
export LC_ALL=C

readonly sdk="${ANDROID_HOME:-$HOME/Library/Android/sdk}"
readonly adb="$sdk/platform-tools/adb"
readonly tools="$sdk/cmdline-tools/latest/bin"
readonly api=36
readonly all="android-phone android-tablet android-foldable ios-phone ios-tablet"

log() { printf '%s\n' "$*" >&2; }

fail() {
  log "devices: $*"
  exit 1
}

# The console port fixes the serial of an emulator, so it is known up front.
port_of() {
  case "$1" in
    android-phone) echo 5580 ;;
    android-tablet) echo 5582 ;;
    android-foldable) echo 5584 ;;
  esac
}

# Prints the first of the wanted profiles, or the last of the family listed.
android_profile() {
  local preferred="$1" family="$2" profiles
  profiles="$("$tools/avdmanager" list device -c 2>/dev/null)"
  if grep -qx "$preferred" <<<"$profiles"; then
    echo "$preferred"
  else
    grep -E "$family" <<<"$profiles" | tail -1
  fi
}

android_up() {
  local target="$1" preferred="$2" family="$3"
  local name="momentum-$target" port serial arch image profile
  port="$(port_of "$target")"
  serial="emulator-$port"
  arch="$(uname -m | sed -e 's/arm64/arm64-v8a/' -e 's/x86_64/x86_64/')"
  image="system-images;android-$api;google_apis;$arch"

  if ! "$sdk/emulator/emulator" -list-avds | grep -qx "$name"; then
    profile="$(android_profile "$preferred" "$family")"
    [[ -n "$profile" ]] || fail "no Android profile for $target"
    [[ -d "$sdk/system-images/android-$api/google_apis/$arch" ]] ||
      "$tools/sdkmanager" "$image" >&2
    log "Creating $name ($profile)"
    echo no | "$tools/avdmanager" create avd -n "$name" -k "$image" \
      -d "$profile" >/dev/null
  fi

  if ! "$adb" devices | grep -q "^$serial[[:space:]]"; then
    log "Booting $name"
    nohup "$sdk/emulator/emulator" -avd "$name" -port "$port" -gpu host \
      -no-snapshot-save >/dev/null 2>&1 &
  fi
  "$adb" -s "$serial" wait-for-device
  until [[ "$("$adb" -s "$serial" shell getprop sys.boot_completed |
    tr -d '\r')" == 1 ]]; do
    sleep 3
  done
  echo "$target $serial"
}

# Prints the identifier of the preferred device type, or of the first listed
# of the family, which simctl lists from the newest.
ios_type() {
  local preferred="$1" family="$2" types line
  types="$(xcrun simctl list devicetypes)"
  line="$(grep -F "$preferred (com." <<<"$types" | head -1 || true)"
  [[ -n "$line" ]] || line="$(grep -E "$family" <<<"$types" | head -1 || true)"
  sed -E 's/.*\((com\.apple[^)]*)\)$/\1/' <<<"$line"
}

ios_udid() {
  # Prints nothing, successfully, when there is none yet.
  xcrun simctl list devices available |
    sed -nE "s/^ +$1 \(([0-9A-F-]{36})\).*/\1/p" |
    head -1
}

ios_up() {
  local target="$1" preferred="$2" family="$3"
  local name="momentum-$target" udid type
  udid="$(ios_udid "$name")"
  if [[ -z "$udid" ]]; then
    type="$(ios_type "$preferred" "$family")"
    [[ -n "$type" ]] || fail "no simulator type for $target"
    log "Creating $name ($type)"
    udid="$(xcrun simctl create "$name" "$type")"
  fi
  xcrun simctl bootstatus "$udid" -b >&2
  echo "$target $udid"
}

up() {
  case "$1" in
    android-phone) android_up "$1" pixel_9 '^pixel_[0-9]+$' ;;
    android-tablet) android_up "$1" pixel_tablet '^pixel_tablet$' ;;
    android-foldable) android_up "$1" pixel_9_pro_fold '^pixel.*fold$' ;;
    ios-phone) ios_up "$1" 'iPhone 16 Pro' 'iPhone [0-9]+ Pro \(' ;;
    ios-tablet) ios_up "$1" 'iPad Pro 13-inch (M4)' 'iPad Pro 13-inch' ;;
    *) fail "unknown target $1" ;;
  esac
}

down() {
  local udid
  case "$1" in
    android-*)
      "$adb" -s "emulator-$(port_of "$1")" emu kill >/dev/null 2>&1 || true
      ;;
    ios-*)
      udid="$(ios_udid "momentum-$1")"
      [[ -z "$udid" ]] || xcrun simctl shutdown "$udid" 2>/dev/null || true
      ;;
    *) fail "unknown target $1" ;;
  esac
}

action=up
case "${1:-}" in
  up | down)
    action="$1"
    shift
    ;;
esac
[[ $# -gt 0 ]] || set -- $all

for target in "$@"; do
  "$action" "$target"
done
