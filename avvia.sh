#!/bin/sh
# Avvia Overink in una finestra a schermo intero del browser
DIR="$(cd "$(dirname "$0")" && pwd)"
URL="file://$(printf '%s' "$DIR/index.html" | sed 's/ /%20/g')"
PROFILO="$HOME/.config/overink-browser"
for B in chromium chromium-browser google-chrome google-chrome-stable brave-browser microsoft-edge vivaldi; do
  if command -v "$B" >/dev/null 2>&1; then
    exec "$B" --app="$URL" --start-fullscreen --allow-file-access-from-files \
      --autoplay-policy=no-user-gesture-required --ignore-gpu-blocklist --user-data-dir="$PROFILO" >/dev/null 2>&1
  fi
done
if command -v firefox >/dev/null 2>&1; then exec firefox --new-window "$URL"; fi
if command -v firefox-esr >/dev/null 2>&1; then exec firefox-esr --new-window "$URL"; fi
exec xdg-open "$URL"
