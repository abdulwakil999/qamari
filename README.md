# qamari — Moon & Sun

A single-page Arabic love-message experience: a day/night sky, a glowing
figure, and a spoken Arabic message revealed word-by-word when "Play" is
pressed.

## What's here

- **`web/index.html`** — the app. Fully self-contained (no build step, no
  external services besides an optional Google Fonts stylesheet): open it
  directly in any browser.
- **`www/index.html`** — a copy of the same file used as the Capacitor web
  asset for the Android build (kept in sync with `web/index.html`).
- **`android/`** — a Capacitor Android project that wraps `www/index.html`
  in a native WebView shell, so it installs and runs as a normal Android app.
- **`dist/MoonAndSun.apk`** *(not committed — see below)* — the built debug
  APK, produced by `npm run build:android`.

## What changed from the original

- Fixed a handful of Arabic grammar/consistency issues in the message
  (tense mismatch with "إذ" before a future-tense verb, missing kasra
  diacritics on two feminine pronoun suffixes) without altering the
  meaning, wording order, or the rest of the content.
- Added an ambient soundscape, synthesized live with the Web Audio API (no
  external audio files): a soft filtered-noise "cool breeze" bed for day,
  and sparse high, twinkling tones for night. It crossfades with the
  day/night cycle and gently ducks under the Arabic narration while it
  plays.
- The day/night cycle now runs every **20 seconds** (was 10s).
- The transition now reflects across the *entire* site, including the
  message overlay — previously the overlay was a fixed dark panel even in
  daytime; it now themes itself (background, text color, highlighted-word
  color) to match whichever cycle is active, live, while the Arabic is
  playing.
- Visual polish: rotating sun rays, slowly drifting clouds, occasional
  shooting stars at night, and a subtle vignette — all additive, nothing
  about the figure, layout, buttons, or message logic was altered.

## Running it

Just open `web/index.html` in a browser. Click "Play" once (or anywhere on
the page) to let the browser's autoplay policy unlock audio.

## Building the Android APK yourself

Requires Node.js, the Android SDK (`ANDROID_HOME`), and a JDK.

```bash
npm install
npm run build:android
# APK lands at android/app/build/outputs/apk/debug/app-debug.apk
```

Build artifacts (`node_modules/`, `android/build/`, `*.apk`, etc.) are
gitignored, since APKs are large binaries that don't belong in source
control — rebuild with the command above whenever you need a fresh one.
