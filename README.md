# pablofbaez.github.io

Personal website and CV of Pablo Báez Benavides, built with [Quarto](https://quarto.org) and published to GitHub Pages by `.github/workflows/publish.yml` on every push to `master`.

## Structure

- `data/` — all lists (publications, projects, teaching, talks, awards, positions, education). Edit these to update the site **and** the CV in both languages; see `data/README.md`.
- `index.qmd`, `research.qmd`, `publications.qmd`, `teaching.qmd`, `cv.qmd` — English pages (served at `/`)
- `es/` — Spanish pages (served at `/es/`)
- `_variables.yml` — lab name, used on every page via `{{< var lab >}}`
- `assets/img/team/` — lab member photos (see `data/team.yml`)
- `assets/lab/` — PRAXIA Lab logos, favicon and share image (from the brand kit); `_head.html` gives the lab pages their own favicon
- `assets/_bio-en.md`, `assets/_bio-es.md` — bio shared by the home page and the CV
- `tools/` — standalone web tools, listed on the Tools page from `data/tools.yml` (screenshots in `assets/img/tools/`)
- `assets/` — theme (`theme.scss`, `theme-dark.scss`), listing templates, images

## Build

```bash
./render.sh            # builds _site/ (English), _site/es/ (Spanish) and the CV PDFs
python3 -m http.server -d _site 4321
```

The CV PDFs (`cv.pdf`, `es/cv.pdf`) are printed from the CV pages with headless Chrome.
