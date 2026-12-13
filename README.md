# sushantpadha.github.io

My personal site, at https://sushantpadha.github.io. It is a Jekyll site on GitHub Pages. The look
comes from [asciifolio](https://github.com/sushantpadha/asciifolio) through `remote_theme`, so this
repo holds only content.

## Layout

- `index.md` is the home page, with the sections Projects, Pages, Experience and Interests.
- `_config.yml` has the site settings and the footer links that also feed the command palette.
- `404.md` is the not-found page.
- `xlr8-levitas/`, `earth.html`, `css/` and `js/` are standalone pages with their own markup. The home page lists them under Pages.
- `/crazyspotify/` and `/mitsein/` are linked from the home page but are not in this repo.

## Using the home page

Click a section heading to fold it. Projects starts folded with two pinned boxes showing. Press `?`
for the keyboard help, `:` for the command palette, and `/` to search. The full key list is
in the [asciifolio README](https://github.com/sushantpadha/asciifolio#keyboard).

## Build and deploy

```bash
scripts/test.sh          # build into _site/ against ../asciifolio
scripts/test.sh serve    # serve it locally
scripts/deploy.sh        # merge the current branch into main and push
```

Template changes (layout, CSS, keyboard code) go in the asciifolio repo, not here.
