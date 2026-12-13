# sushantpadha.github.io

Personal site on GitHub Pages (Jekyll). The look comes from the `sushantpadha/asciifolio` repo
(`remote_theme`, checked out at `../asciifolio`); this repo holds only content.

- `index.md`, `404.md`, `_config.yml`: the home page, using layout `folio`.
- `xlr8-levitas/`, `earth.html`, `css/`, `js/`: standalone pages with their own markup. Leave them alone unless asked.
- Template changes (layout, badges, CSS, keyboard and fold behavior) go in `../asciifolio`, not here. Its README documents the keys and the palette.
- Favicon is a solid `#7B2B12` circle; files are at the repo root.

## Commands

- `scripts/test.sh [serve]`: build (or serve) locally against `../asciifolio`.
- `scripts/deploy.sh`: manual deploy. Merges the current branch into `main` and pushes. Never push to `main` any other way.

## Rules

- Never commit `_site/` or `.jekyll-cache/`.
- Don't add plugins that GitHub Pages doesn't support.
