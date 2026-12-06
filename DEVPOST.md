# UNBLOAT: Devpost Submission

## Track
**One-Button Wonder** (also satisfies **100KB Club** and **Offline Survival**)

## Final file size
- `index.html`: **18.46 KB** (18901 bytes) minified, single file
- Gzip -9: 7.53 KB
- Zero external assets, zero network requests
- Live: https://cyberhatc.github.io/unbloat/
- Code: https://github.com/cyberhatc/unbloat

## Project description (ready to paste)

### Inspiration
Modern websites can weigh 50 MB just to show a cookie banner. This hackathon asked for under 100 KB, so I made the web's bloat the enemy: UNBLOAT is a tiny arcade game where the page is bloated and you are the delete key.

### What it does
You start on a chaotic page that weighs **50 MB**. Cookie banners, newsletter popups, chat widgets, autoplay ads, captchas and fake "PC INFECTED" warnings keep spawning, and every one makes the page heavier. A scanner sweeps across the screen. With the **one button** (Space / Enter / click / tap) you delete everything under the scanner. Get the page below **100 KB** to win. If it reaches 100 MB, the tab crashes.

The whole idea is that the *game itself* behaves like a web page:
- **Heavy page = laggy game.** Above 60 MB the scanner stutters and a live FPS counter drops. As you clean up, it gets smooth again.
- **The page unbloats as you win.** It goes from garish neon, to muted, to clean, to pure white and black. The soundtrack thins out with it, from chaotic chiptune to a single note.
- **Traps and decisions.** A friendly green "Accept all (recommended)" card adds +4 MB if you delete it. Captchas need two presses. Infected popups breed new popups.
- **The punchline:** the win screen reveals this game's own size and that about 2768 copies of it would fit in one 50 MB page.

There is also a Hard Mode, ranks (Bloat Intern to Minimalist Monk), and saved best score and time.

### How I built it
- One `index.html` with inline CSS/JS, rendered on `<canvas>`, vanilla JS, system fonts only
- Web Audio API oscillators for every sound and the procedural soundtrack (no audio files)
- One shared input action for keyboard, mouse and touch
- `build.sh` minifies with `html-minifier-terser`, injects the real byte size into the game, reports raw and gzip size, and fails the build if any external URL sneaks in
- Balance tuned with a bot simulation in headless Chromium (win rates and timings across skill levels, idle loss time, mobile and desktop)

### Constraints met
- **One-Button Wonder:** exactly one control. Space/Enter/click/tap are the same action. No menus, toggles, settings or links. Even restart is the same button.
- **100KB Club:** shipped `index.html` is 18.46 KB.
- **Offline Survival:** single standalone file, works from `file://` with zero network requests.

### How to run
Open the live link, or download `index.html` and open it in any modern browser. No install, no server.

## Why it fits the judging criteria
- **Creativity and originality:** the game mocks the exact problem the hackathon is about, and the lag/unbloat mechanics make the theme playable instead of just decorative.
- **Constraint mastery:** satisfies all three tracks at once at 18.46 KB, and shows its own size.
- **Execution and polish:** responsive canvas, touch and keyboard, screen shake, particles, combo feedback, procedural music, reduced-motion support.
- **Fun and utility:** 60 to 120 second rounds, a hard mode, and a punchline people want to show friends.

## 2-minute demo video script

**0:00-0:15 Hook**
- Show the title screen, then the first seconds of play: neon page, popups, `PAGE WEIGHT 50.0 MB`.
- Say: "The modern web is bloated. So I made a game about deleting it."

**0:15-0:35 One button**
- Say: "This is UNBLOAT, my entry for One-Button Wonder. There is exactly one control. Space, Enter, click or tap are all the same button."
- Point at the scanner. Say: "Press when it covers junk."

**0:35-1:05 Gameplay and tricks**
- Delete several popups with one press to show the combo.
- Almost hit the green "Accept all (recommended)" card. Say: "This one looks helpful. It adds weight."
- Show the captcha needing two presses.

**1:05-1:35 The page is the game**
- Let the weight get high: point at the FPS counter dropping and the scanner stuttering. Say: "A heavy page lags. Even the game lags."
- Clean up and show the page unbloating from neon to white while the music thins out.

**1:35-1:55 Reveal**
- Reach the win screen. Say: "Final weight under 100 KB. And this whole game is 18.46 KB, one file, zero requests. About 2768 copies would fit in a single 50 MB web page."
- Say: "It covers One-Button Wonder, 100KB Club and Offline Survival."

**1:55-2:00 Outro**
- Press the button once more for Hard Mode. Say: "One button. One file. Zero bloat."
