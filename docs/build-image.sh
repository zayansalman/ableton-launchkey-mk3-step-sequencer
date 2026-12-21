#!/bin/bash
# Rebuilds pad-layout.png from pad-layout.html with headless Chrome.
# Set CHROME to your Chrome binary if it isn't in the macOS default location.
set -euo pipefail
HERE="$(cd "$(dirname "$0")" && pwd)"
CHROME="${CHROME:-/Applications/Google Chrome.app/Contents/MacOS/Google Chrome}"
"$CHROME" --headless --disable-gpu --hide-scrollbars --force-device-scale-factor=2 \
    --window-size=860,288 --screenshot="$HERE/pad-layout.png" "file://$HERE/pad-layout.html"
