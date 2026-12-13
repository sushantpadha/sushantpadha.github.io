#!/usr/bin/env bash
# Render the site locally, using the local ../asciifolio instead of the remote theme.
# Usage: scripts/test.sh [serve]   (default: build only, into _site/)
set -euo pipefail
cd "$(dirname "$0")/.."
THEME="${ASCIIFOLIO:-../asciifolio}"
dest="$PWD/_site"; tmp=$(mktemp -d); trap 'rm -rf "$tmp"' EXIT
printf 'remote_theme: false\nplugins: []\n' > "$tmp/override.yml"
# Overlay the local theme (layouts, includes, assets) under the site's own files.
rsync -a --exclude=_config.yml --exclude=index.md --exclude=404.md --exclude=README.md "$THEME"/ "$tmp/site/" 2>/dev/null || { mkdir -p "$tmp/site"; cp -r "$THEME"/_layouts "$THEME"/_includes "$THEME"/assets "$tmp/site/"; }
rsync -a --exclude=_site --exclude=.git --exclude=.jekyll-cache ./ "$tmp/site/"
cd "$tmp/site"
if [ "${1:-}" = serve ]; then
  bundle exec jekyll serve --config _config.yml,"$tmp/override.yml" --destination "$dest"
else
  bundle exec jekyll build --config _config.yml,"$tmp/override.yml" --destination "$dest"
  echo "Built into _site/. Preview: scripts/test.sh serve"
fi
