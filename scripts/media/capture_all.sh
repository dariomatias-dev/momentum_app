#!/usr/bin/env bash
#
# Regenerates every screenshot and video of the documentation. Each script
# boots the devices it needs and shuts them off.
#
# Usage: scripts/media/capture_all.sh

set -euo pipefail

readonly here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

"$here/screenshots.sh"
"$here/record.sh"
