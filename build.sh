#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"

SRC="src/index.src.html"
OUT="index.html"
TMP="src/.tmp.min.html"

# Minify HTML/CSS/JS
npx --yes html-minifier-terser \
  --collapse-whitespace \
  --remove-comments \
  --remove-optional-tags \
  --remove-redundant-attributes \
  --remove-script-type-attributes \
  --remove-tag-whitespace \
  --use-short-doctype \
  --minify-css true \
  --minify-js true \
  -o "$TMP" "$SRC"

# Get minified size in bytes (before size injection) to compute the size value
# We'll inject a rounded KB value for the placeholder. 
# First compute size with a placeholder of known length, then replace.
# Use python for reliable byte count.
BYTES=$(python3 -c "import os; print(os.path.getsize('$TMP'))")
# The placeholder __SIZE__ is 7 chars; the replacement like "12.4" is 4 chars - difference is small.
# Compute final size after replacing __SIZE__ with a plausible value.
# We'll do a two-pass: replace with "00.0", measure, then replace with actual.
python3 - <<'PY'
import os, math
tmp='src/.tmp.min.html'
out='index.html'
s=open(tmp,'rb').read()
# first pass with dummy
dummy=b'00.0'
s2=s.replace(b'__SIZE__', dummy)
# measure
size=len(s2)
kb=math.ceil(size/102.4)/10.0  # round up to 0.1 KB so we don't under-report
val=('%.1f'%kb).encode()
# second pass with real value
s3=s.replace(b'__SIZE__', val)
# if length changed enough to cross a 0.1KB boundary, recompute once
size2=len(s3)
kb2=math.ceil(size2/102.4)/10.0
val2=('%.1f'%kb2).encode()
s4=s.replace(b'__SIZE__', val2)
open(out,'wb').write(s4)
print('BYTES=%d'%len(s4))
print('KB=%.2f'%(len(s4)/1024))
PY

BYTES=$(python3 -c "import os; print(os.path.getsize('$OUT'))")
GZIP=$(gzip -9 -c "$OUT" | wc -c)
KB=$(python3 -c "print('%.2f' % ($BYTES/1024))")
KGZ=$(python3 -c "print('%.2f' % ($GZIP/1024))")

echo "== UNBLOAT build =="
echo "Source: $(wc -c < "$SRC") bytes (src/index.src.html)"
echo "Minified: $BYTES bytes (${KB} KB)"
echo "Gzip -9:  $GZIP bytes (${KGZ} KB)"
echo "Target:   16384 bytes (16.00 KB) — $([ $BYTES -le 16384 ] && echo PASS || echo FAIL)"
echo "Hard cap: 102400 bytes (100.00 KB) — $([ $BYTES -le 102400 ] && echo PASS || echo FAIL)"
