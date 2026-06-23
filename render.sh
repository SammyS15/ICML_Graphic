#!/bin/bash
# Re-export the announcement graphics to PNG (macOS, headless Chrome).
# Usage: ./render.sh   (run from inside the ICML_Graphic folder)
set -e
cd "$(dirname "$0")"

CHROME="/Applications/Google Chrome.app/Contents/MacOS/Google Chrome"
if [ ! -x "$CHROME" ]; then
  echo "Google Chrome not found at: $CHROME"
  echo "Edit the CHROME path in this script to point at your Chrome/Chromium."
  exit 1
fi

render () {  # $1 = html file, $2 = output png
  "$CHROME" --headless=new --disable-gpu --hide-scrollbars \
    --force-device-scale-factor=2 --window-size=1200,1200 \
    --virtual-time-budget=5000 \
    --screenshot="$PWD/$2" "file://$PWD/$1" >/dev/null 2>&1
  echo "  → $2"
}

echo "Rendering…"
render announcement-icml.html mira-icml2026-icml.png
echo "Done."
