#!/usr/bin/env bash
#
# Makes the preview of a video for the READMEs: 360 px wide, next to it.
#
# Usage: scripts/media/to_gif.sh <video.mp4>...

set -euo pipefail
export LC_ALL=C

command -v ffmpeg >/dev/null || {
  echo "to_gif: ffmpeg is needed" >&2
  exit 1
}

for video in "$@"; do
  ffmpeg -y -loglevel error -i "$video" -vf \
    "fps=12,scale=360:-1:flags=lanczos,split[a][b];[a]palettegen=max_colors=128[p];[b][p]paletteuse=dither=bayer:bayer_scale=4" \
    "${video%.mp4}.gif"
done
