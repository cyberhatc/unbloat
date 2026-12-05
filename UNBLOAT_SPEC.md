# UNBLOAT — Project Spec (for OpenCode)

A one-button browser game that satirizes the bloated web. Built for the **Minimalist Hack / 100KB Jam** (Devpost). Deadline: **Dec 7, 2026, 10:00 AM EST**. The goal is to WIN: small, polished, funny, instantly playable.

## 1. Hard constraints (non-negotiable)

1. **One single file: `index.html`** (HTML + CSS + JS inline). No frameworks, no libraries, no CDN, no fonts to download, no images, no audio files.
2. **Zero network requests.** Must work 100% offline when opened via `file://`. No fetch, no analytics, no external URLs.
3. **Size budget:** whole shipped project must be under 100 KB. **Target: index.html ≤ 16 KB minified** (hard cap 30 KB). Smaller is a flex.
4. **Exactly ONE interactive control.** Input is: Spacebar, Enter, mouse click, or screen tap — all do the same single action. No menus, no buttons, no mute toggle, no settings, no links, no inputs. The HUD is display-only. Restart = press the same one button.
5. Vanilla JS (ES2017 ok), `<canvas>` for rendering. System font stack only (`monospace` / `system-ui`).
6. Works on desktop and mobile (touch), any screen size, no scrolling or pinch-zoom.

This project qualifies for all three tracks (100KB Club, One-Button Wonder, Offline Survival). Devpost entry will be filed under **One-Button Wonder** and mention the others.

## 2. Concept

The player starts on a hideous, bloated web page: cookie banners, newsletter popups, chat widgets, autoplay ads. A HUD shows **PAGE WEIGHT: 50.0 MB**. Popups keep spawning and make the page heavier. With ONE button the player fires a "delete" pulse to remove popups as a scanner line sweeps across the page. Goal: shrink the page below **100 KB**. If weight hits **100 MB**, the browser crashes and the player loses.

As weight drops, the page visually "unbloats" from garish chaos to clean minimalist black and white. The ending screen reveals the game's own file size, as the punchline.

## 3. Core mechanics

- **Scanner:** a vertical band (about 6% of screen width) sweeps left↔right across the page continuously. Speed ramps up with difficulty.
- **Popups:** rectangles with a fake title bar and a fake ✕, drawn in canvas, placed at random positions (avoid overlapping HUD). Each has a weight in MB and a lifetime-free presence (they stay until deleted).
- **The button:** pressing fires a delete pulse. It deletes every popup whose rectangle intersects the scanner band at that instant. Cooldown of ~0.35 s after each press (visualised by the scanner dimming), so mashing is punished. A press that hits nothing = "MISS" and a longer cooldown (~0.6 s).
- **Bloat growth:** every live popup adds weight over time (e.g. +0.15 MB/s each). Spawn rate ramps over time.
- **Weight changes:** deleting a popup subtracts its weight (animate the counter rolling down). Deleting several in one press gives a combo multiplier (x2, x3…) on the subtraction and a bigger sound and shake.
- **Win:** page weight < 100 KB → "UNBLOATED" ending, then a "HARD MODE" run can begin on next press (faster, more traps, ends at crash).
- **Lose:** weight ≥ 100 MB → "OUT OF MEMORY — TAB CRASHED" screen with fake crash face (ASCII).
- **Score:** popups deleted + best combo + time. Show best score (localStorage, wrapped in try/catch; silently skip if unavailable).

### Popup types (keep each tiny in code)

| Type | Look / text | Weight | Behaviour |
|---|---|---|---|
| Cookie banner | wide bar, "We value your privacy 🍪" | 3 MB | static |
| Newsletter | square, "Subscribe! 10% off!" | 2 MB | static |
| Chat widget | small circle bubble, "Hi! 👋 Need help?" | 1 MB | bobs up and down |
| Autoplay ad | rectangle with flashing color, "ADVERTISEMENT" | 4 MB | slides sideways slowly |
| Fake-close popup | ✕ jitters, "Are you sure you want to leave?" | 2 MB | moves away from scanner direction slightly |
| **TRAP: "Accept all (recommended)"** | friendly green card | **−** (penalty +5 MB if deleted) | spawns mixed with bad ones; the player must time presses so the scanner does NOT cover it (or accept the tradeoff) |

Unlock types progressively (cookie, newsletter first; chat, ad later; fake-close and trap in the later phases) so early game is learnable in seconds.

## 4. Visual design

Canvas fills the viewport (handle devicePixelRatio and resize). Visual style changes by weight phase, with smooth lerp transitions:

- **40–100 MB:** garish. Clashing neon background, rotating marquee text "★ WELCOME TO MY WEBSITE ★", comic-ish system font, hit-counter, cluttered ASCII banners, slight screen jitter.
- **10–40 MB:** muted colors, fewer decorations.
- **1–10 MB:** clean light background, thin lines, simple sans text.
- **< 1 MB:** pure white background, black monospace text. Minimalist zen.
- **Win screen:** big text `UNBLOATED`, `Final weight: 98 KB`, and `This game: ~XX.X KB` (see §7).

Juice (cheap and effective): screen shake on deletes, particle bursts (small squares) when popups die, combo text pop-ups, scanner glow, counter roll animation, a flashing red vignette when weight > 85 MB.

Title/start screen: shows a fake "Loading... 50 MB" bar that finishes instantly with a joke ("Just kidding. Press SPACE / tap to start."), and a one-line instruction: "ONE BUTTON. DELETE THE BLOAT."

## 5. Audio

Web Audio API only, synthesised with oscillators (no files). Start the AudioContext on the first button press (browser autoplay policy). Sounds: delete blip (pitch rises with combo), miss buzz, trap hit sad tone, spawn tick (very quiet), win jingle (short arpeggio), crash noise (noise burst). No sound toggle UI (keep one control). Keep all volumes polite.

## 6. Code structure

Single `index.html`, with readable source kept in `src/index.src.html` and a build step producing the minified `index.html`.

```
/src/index.src.html   # readable, commented source
/build.sh             # minify + size report + inject size
/index.html           # final minified output (committed)
/README.md            # how to play, track, size, build instructions
/.github/workflows/pages.yml   # optional: deploy to GitHub Pages
```

JS inside should be organised as small pure functions: `update(dt)`, `draw()`, `spawn()`, `press()`, `phase(weight)`, `sfx.*`. Use a fixed timestep or clamped dt. No global leaks beyond a single state object.

## 7. Build pipeline and size reporting

`build.sh` must:
1. Minify HTML/CSS/JS (use `npx html-minifier-terser` with `--minify-js --minify-css --collapse-whitespace --remove-comments`, or terser for JS plus manual inline).
2. Inject the final size into the end screen (placeholder `__SIZE__` replaced by a rounded value like `12.4`). Compute after minifying and round to 0.1 KB so the injected digits do not change the result materially.
3. Print: raw bytes, gzip -9 bytes, and a PASS/FAIL against the 100 KB limit and the 16 KB target.
4. Output to `/index.html`.

## 8. Acceptance criteria / test checklist

- Opens and plays correctly from `file://` with the network disabled.
- Works in latest Chrome, Firefox, Safari (desktop) and Chrome/Safari on mobile.
- Spacebar, Enter, click and tap all trigger the same action; no other input is required or present.
- No console errors or warnings. No external requests (verify in DevTools Network tab: only the document).
- Final `index.html` ≤ 16 KB (hard cap 30 KB); whole repo well under 100 KB excluding `.git`.
- A full winning run takes roughly 60–120 seconds; a loss happens in under 90 seconds if the player does nothing.
- Difficulty is learnable in the first 10 seconds and gets tense by the end.
- 60 FPS on a mid-range phone; no memory growth over several minutes (cap particles and popups).
- Game state resets cleanly on restart.

## 9. Deployment and submission support

- Create a public repo (e.g. `unbloat`) and deploy via GitHub Pages from the root, so the live URL serves `index.html`.
- README must state: the chosen track (One-Button Wonder, also satisfies 100KB Club and Offline Survival), exact final file size, how to play, how to build.
- Also write `DEVPOST.md` containing a ready-to-paste Devpost project description (inspiration, what it does, how it is built, constraints met, final size) and a 2-minute demo video script (0:00 hook with the bloated page, 0:20 one-button explanation, 0:40 gameplay and trap, 1:10 the unbloat transformation, 1:35 reveal of file size and track, 1:50 outro).

## 10. Priorities if time is short

1. Core loop (scanner, popups, press, weight, win/lose) — must work first.
2. Phase-based visual transformation and the file-size reveal — the punchline.
3. Sound and juice.
4. Trap popup and extra popup types.
5. Hard mode, high score, README/DEVPOST docs.

Work in that order. After each step, make sure the game is playable and report the current minified size.
