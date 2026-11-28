#!/usr/bin/env bash
# Build the theme from src/ and publish it to T3 Code as an environment theme.
#
#   ./install.sh            build, publish, and switch T3 Code to the theme
#   ./install.sh --build    only build dist/ (no publish)
#
# Writes are atomic (temp file + rename), per T3 Code's appearance docs,
# so the app never reads a half-written theme.
set -euo pipefail

THEME_ID="one-dark-pro-painting"
ROOT="$(cd "$(dirname "$0")" && pwd)"
THEMES_DIR="${T3_THEMES_DIR:-$HOME/.t3/userdata/themes}"
DIST="$ROOT/dist"

command -v jq >/dev/null || { echo "jq is required" >&2; exit 1; }

mkdir -p "$DIST"

# Concatenate CSS in filename order (00-base, 10-…, 99-motion).
CSS="$(cat "$ROOT"/src/css/*.css)"
if [ "${#CSS}" -gt 100000 ]; then
  echo "CSS is ${#CSS} chars; T3 Code allows 100,000." >&2
  exit 1
fi

jq --arg css "$CSS" '. + {css: $css}' "$ROOT/src/theme.json" > "$DIST/$THEME_ID.json"
cp "$ROOT/src/background.jpg" "$DIST/$THEME_ID.jpg"
echo "Built $DIST/$THEME_ID.json (${#CSS} chars of CSS)"

[ "${1:-}" = "--build" ] && exit 0

mkdir -p "$THEMES_DIR"
for ext in jpg json; do
  tmp="$THEMES_DIR/.$THEME_ID.$ext.tmp"
  cp "$DIST/$THEME_ID.$ext" "$tmp"
  mv -f "$tmp" "$THEMES_DIR/$THEME_ID.$ext"
done
echo "Published to $THEMES_DIR"

if command -v t3 >/dev/null; then
  t3 theme set "$THEME_ID"
else
  echo "t3 CLI not found; select the theme in Settings → Appearance." >&2
fi
