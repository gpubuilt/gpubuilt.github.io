# GPUBuilt site — deployment

This repository **is** the [GPUBuilt](https://gpubuilt.github.io) website, served by GitHub Pages.

## What's here

| Path | What it is |
|---|---|
| `index.html` | Landing page ("We raise games") |
| `asteroids/` | Asteroids — installable PWA |
| `keyboard-dance/` | Keyboard Dance — installable PWA |
| `icon-192.png`, `icon-512.png` | GPUBuilt brand mark (favicon / install icon) |

Each game folder carries its own `manifest.webmanifest` + `sw.js` (offline support) and icons.

## How it's hosted

GitHub Pages serves this repo at **https://gpubuilt.github.io/**:

- Landing page → `/`
- Asteroids → `/asteroids/`
- Keyboard Dance → `/keyboard-dance/`

The `.nojekyll` file makes Pages serve everything as-is (no Jekyll processing), which the
service workers and hashed game assets require.

## Updating the site

1. Edit the files.
2. Commit: `git add -A && git commit -m "describe your change"`
3. Push: `./push-to-github.sh` (add `https` as the first argument to push over HTTPS instead of SSH)

Pages redeploys automatically in about a minute. Hard-refresh (Cmd+Shift+R) to bypass the cache.

## PWA / offline behavior

Both games are installable PWAs. On a Chromebook: open the game, click **Install** (the ⊕ icon)
in the address bar — it lands on the shelf like a real app and keeps playing offline, because the
service worker caches the whole game on first visit.