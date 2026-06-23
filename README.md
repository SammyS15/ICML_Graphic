# MIRA — ICML 2026 announcement graphic

Self-contained announcement graphics for **MIRA** (ICML 2026 Spotlight). Everything
needed lives in this folder, so you can copy/share it as-is.

## Files

```
announcement.html        Main poster — your photo as the hero
announcement-icml.html   Alternate — ICML logo as the hero (instead of photo)
mira-icml2026.png        Rendered export of announcement.html        (2400×2400)
mira-icml2026-icml.png   Rendered export of announcement-icml.html   (2400×2400)
render.sh                Re-exports both HTML files to PNG (macOS)
assets/
  seoul.jpg              Background photo (see credit below)
  profile.jpeg           Headshot
  logos/                 Institution / funder logos
```

## Editing

Open `announcement.html` in any browser to preview. Everything is plain HTML/CSS —
no build step. Common edits, all near the top of the file:

- **Text** — title, subtitle, authors, the eyebrow, and the gold "Spotlight" badge
  are plain HTML in the `<div class="content">` block.
- **Colours** — defined inline in the `<style>` block (the blue→cyan gradient is on
  `.title`; the ambient glow is on `.overlay`).
- **Photo** — replace `assets/profile.jpeg`.
- **Logos** — the bottom strip is the `<div class="logobar">`; add/remove `<img>` tags
  pointing at files in `assets/logos/`.

## Exporting a PNG (for LinkedIn, etc.)

The PNGs are produced by screenshotting the HTML with headless Chrome at 2× scale.

**macOS:** run `./render.sh` (you may need `chmod +x render.sh` once).

**Manually / other OS:** point headless Chrome at the file —

```bash
chrome --headless=new --hide-scrollbars --force-device-scale-factor=2 \
  --window-size=1200,1200 --virtual-time-budget=5000 \
  --screenshot=out.png "file:,/announcement-icml.html"
```

(On Windows/Linux replace `chrome` with the path to Chrome/Chromium. `--force-device-scale-factor=3` gives a larger 3600×3600 export.)

The canvas is 1200×1200 (square — ideal for a LinkedIn image post). To change the
shape, edit `#stage { width / height }` in the `<style>` **and** match
`--window-size=W,H` in the render command.

## Credit

Seoul skyline photo: **Takipoint123 / Wikimedia Commons, CC BY-SA 4.0** (credited on
the graphic). If you change the background, update that line.
