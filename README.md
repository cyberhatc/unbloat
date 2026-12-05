# UNBLOAT

A one-button browser game about the bloated web. Delete cookie banners, popups, chat widgets and fake virus warnings until the page drops below **100 KB**. If it hits 100 MB, your tab crashes.

**Play:** https://cyberhatc.github.io/unbloat/  (or just open `index.html`, no server needed)

## Track

- **Primary:** One-Button Wonder
- **Also satisfies:** 100KB Club, Offline Survival

## Final size

- `index.html` (minified, shipped): **17.63 KB** (18057 bytes)
- Gzip -9: **7.19 KB** (7363 bytes)
- A 50 MB bloated page could hold about **2893** copies of this game.
- Single file, no assets, no libraries, zero network requests.

## How to play

One control: **Space / Enter / click / tap** all do the same thing.

- A scanner sweeps across the page. Press when it covers junk to delete it.
- Every popup makes the page heavier. Delete bloat to shrink **PAGE WEIGHT** from 50 MB to **< 100 KB**.
- Hit several popups with one press for a combo multiplier. Missing costs a longer cooldown.
- The green **"Accept all (recommended)"** card is a trap: deleting it adds +4 MB.
- **"Verify you are human"** needs two presses. **"PC INFECTED"** popups breed new popups.
- **Heavy page = laggy scanner.** Watch the FPS counter drop as the page bloats, and recover as you clean up.
- The page and the soundtrack literally *unbloat* as the weight drops: garish chaos, then muted, then clean, then a lone note on a white page.
- Win: get below 100 KB and earn a rank. Then press again for **HARD MODE**. Lose: hit 100 MB (tab crash). Best score and best time are saved locally.

## Build

Needs Node.js (`npx`) and Python 3.

```
./build.sh
```

`build.sh` minifies `src/index.src.html` with `html-minifier-terser`, injects the real final size into the game, writes `index.html`, prints raw/gzip byte counts with PASS/FAIL against the 20 KB target and the 100 KB cap, and checks the output contains no external URLs.

Balance knobs (spawn rate, growth, delete value, lag) are in the `T` object at the top of the script.

## Constraints met

- Single `index.html` (HTML + CSS + JS inline)
- Zero network requests, works fully offline (`file://`)
- Exactly one interactive control, no buttons, menus, toggles or links
- No frameworks, libraries, fonts, images or audio files (canvas + Web Audio synth only)

## Layout

- `src/index.src.html`: readable source
- `index.html`: minified shipped build
- `build.sh`: minify + size injection + size report + offline check
- `DEVPOST.md`: Devpost description + 2-minute demo script
- `UNBLOAT_SPEC.md`: the original build spec
