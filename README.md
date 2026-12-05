# UNBLOAT

A one-button browser game that satirizes the bloated web: delete cookie banners, popups, chat widgets, and autoplay ads until the page drops below 100 KB.

## Track
- **Primary:** One-Button Wonder
- **Also satisfies:** 100KB Club, Offline Survival

## Final size
- `index.html` (minified, shipped): **15.27 KB** (15635 bytes)
- Gzip -9: **6.01 KB** (6151 bytes)
- Whole project is well under 100 KB (single-file game, no assets)

## How to play
- Open `index.html` directly (`file://`) or visit the GitHub Pages URL.
- **One control only:** `Space` / `Enter` / mouse click / tap = the same action.
- A scanner sweeps across the page. Press when it covers bloat popups to delete them.
- Each popup adds weight over time. Delete bloat to shrink **PAGE WEIGHT** from 50 MB down to **< 100 KB**.
- Misses add cooldown. Hitting the green **"Accept all (recommended)"** trap adds +5 MB.
- Win: get below 100 KB. Lose: hit 100 MB (tab crash). Press the same button to restart (hard mode after a win).

## Build
Requires Node.js/npm (`npx`) and Python 3.

```bash
./build.sh
```

`build.sh` minifies `src/index.src.html` with `html-minifier-terser`, injects the final size into the win screen (`__SIZE__`), writes `index.html`, and prints raw/gzip byte counts with PASS/FAIL against the 16 KB target and 100 KB cap.

## Constraints met
- Single `index.html` (HTML + CSS + JS inline)
- Zero network requests / works fully offline (`file://`)
- Exactly one interactive control
- No frameworks, libraries, fonts, images, or audio files (Web Audio API synth only)

## Project layout
- `src/index.src.html` — readable source
- `index.html` — minified shipped build
- `build.sh` — minify + size report + size injection
- `DEVPOST.md` — Devpost description + 2-minute demo script
