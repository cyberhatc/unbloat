# UNBLOAT — Devpost Submission

## Track
**One-Button Wonder** (also satisfies **100KB Club** and **Offline Survival**)

## Final file size
- `index.html`: **15.27 KB** (15635 bytes) minified
- Gzip -9: 6.01 KB
- Zero external assets / zero network requests

## Project description (ready to paste)

### Inspiration
Modern websites can feel like they take 50 MB to show a cookie banner. UNBLOAT turns that frustration into a tiny arcade game: the web page is bloated, and you are the delete key.

### What it does
UNBLOAT is a one-button browser game. You start on a chaotic, bloated page at **50.0 MB**. Cookie banners, newsletter popups, chat widgets, and autoplay ads keep spawning and making the page heavier. A scanner sweeps across the screen; press the **one button** (Space / Enter / click / tap) when the scanner is over junk to delete it. Delete enough bloat to shrink the page below **100 KB** to win. If the page hits **100 MB**, you get an OUT OF MEMORY tab crash. A green "Accept all (recommended)" trap punishes bad timing by adding +5 MB.

As the weight drops, the page visually unbloats from garish clutter to clean minimalist black-and-white. The win screen reveals the punchline: the game itself is only ~15.3 KB.

### How I built it
- Single `index.html` with inline CSS/JS, rendered on `<canvas>`
- Vanilla JS (no frameworks/libraries), system fonts only
- Web Audio API oscillators for synth SFX (no audio files)
- One shared input action for keyboard, mouse, and touch
- A small build script (`build.sh`) minifies with `html-minifier-terser`, injects the final byte size into the ending screen, and reports raw + gzip size

### Constraints met
- **One-Button Wonder:** exactly one interactive control (Space/Enter/click/tap all do the same action). No menus, toggles, settings, or links.
- **100KB Club:** final shipped `index.html` is 15.27 KB.
- **Offline Survival:** works 100% offline from `file://` with zero network requests.

### How to run
Open `index.html` in any modern browser (or use the GitHub Pages link). No install, no server required.

## 2-minute demo video script

**0:00–0:15 — Hook (bloated page)**
- Show the title screen / opening play state: garish colors, popups everywhere, HUD reads `PAGE WEIGHT: 50.0 MB`.
- Say: "The modern web is bloated. So I made a game about deleting it."

**0:15–0:35 — One-button explanation**
- Say: "This is UNBLOAT, built for One-Button Wonder. There is only one control: Space, Enter, click, or tap — they all do the same thing."
- Point at the scanner bar sweeping across the screen.
- Say: "Press when the scanner is over a popup to delete it."

**0:35–1:05 — Gameplay + trap**
- Play for a few seconds, deleting popups. Show weight dropping and combo/miss feedback.
- Deliberately hit or almost hit the green "Accept all (recommended)" card.
- Say: "The green trap looks helpful, but it adds 5 MB. Timing matters."

**1:05–1:30 — The unbloat transformation**
- Show the page getting cleaner as weight drops (garish -> muted -> clean -> minimalist).
- Say: "As the page loses weight, the UI literally unbloats."
- Reach the win screen.

**1:30–1:50 — File-size reveal + tracks**
- Zoom in on the win screen: `Final weight: <100 KB` and `This game: ~15.3 KB`.
- Say: "The punchline: the whole game is a single HTML file, about 15.3 KB, with no libraries, no assets, and zero network requests."
- Say: "It qualifies for One-Button Wonder, 100KB Club, and Offline Survival."

**1:50–2:00 — Outro**
- Quick restart tap to show instant replay / hard mode.
- Say: "One button. One file. Zero bloat. That's UNBLOAT."
