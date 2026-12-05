#!/usr/bin/env bash
# UNBLOAT build: minify src -> index.html, inject real size, report bytes, verify "zero requests".
set -euo pipefail
cd "$(dirname "$0")"

SRC="src/index.src.html"
OUT="index.html"
TMP="src/.tmp.html"
MIN="src/.tmp.min.html"

minify() {
  npx --yes html-minifier-terser \
    --collapse-whitespace --remove-comments --remove-optional-tags \
    --remove-redundant-attributes --remove-script-type-attributes \
    --remove-tag-whitespace --use-short-doctype \
    --minify-css true --minify-js true -o "$MIN" "$TMP"
}

# rank thresholds (seconds) are plain constants; size is injected in two passes
fill() { sed -e "s/__SIZE__/$1/g" -e 's/__R1__/55/g' -e 's/__R2__/85/g' -e 's/__R3__/120/g' "$SRC" > "$TMP"; }

fill 99.9; minify
B=$(wc -c < "$MIN")
KB=$(python3 -c "import math;print('%.1f'%(math.ceil($B/102.4)/10.0))")   # round UP so we never under-report
fill "$KB"; minify
cp "$MIN" "$OUT"; rm -f "$TMP" "$MIN"

BYTES=$(wc -c < "$OUT")
GZIP=$(gzip -9 -c "$OUT" | wc -c)
echo "== UNBLOAT build =="
echo "Source:   $(wc -c < "$SRC") bytes"
echo "Minified: $BYTES bytes ($(python3 -c "print('%.2f'%($BYTES/1024))") KB)  [injected size label: $KB KB]"
echo "Gzip -9:  $GZIP bytes ($(python3 -c "print('%.2f'%($GZIP/1024))") KB)"
echo "Target:   20480 bytes  - $([ "$BYTES" -le 20480 ] && echo PASS || echo 'OVER (still fine if < 102400)')"
echo "Hard cap: 102400 bytes - $([ "$BYTES" -le 102400 ] && echo PASS || echo FAIL)"
# Zero-requests check: no URL-ish references except the SVG xmlns inside the favicon data URI
LEFT=$(grep -oE "(https?:)?//[A-Za-z0-9._/-]+" "$OUT" | grep -v "www.w3.org/2000/svg" || true)
[ -z "$LEFT" ] && echo "Network:  PASS (no external URLs)" || { echo "Network:  FAIL"; echo "$LEFT"; exit 1; }
