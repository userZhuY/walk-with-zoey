# walk with Zoey

A garden-style interactive personal website built as a single static page.

## Preview

Served with GitHub Pages from the root of this repository:

- Entry page: `index.html`
- All images, audio and scripts: `assets/`
- `.nojekyll` disables Jekyll so files are served verbatim.

## Features

- Reveal intro, cursor-following lantern glow
- Six clickable swaying flowers
- Four-act discrete transitions: cover → life → pink ribbons / work → leave a note
- Photo polaroids, ribbon curtain, works gallery, background music toggle
- Sticky-note guestbook (backed by the WorkBuddy cloud database when served from its original domain)

## Local preview

```bash
python -m http.server 8000
```

Then open `http://localhost:8000/`.
