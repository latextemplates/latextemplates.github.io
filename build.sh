#!/usr/bin/env bash
# Builds the site into _site/: copies index.html and renders each page preview it references.
# The previews come from the example PDFs the templates publish, so they follow the templates;
# index.html is the only place to add one (img src + data-pdf + data-page). Needs curl and pdftoppm.
set -euo pipefail
cd "$(dirname "$0")"
rm -rf _site && mkdir -p _site/img
cp index.html _site/
pdfs=$(mktemp -d)
trap 'rm -rf "$pdfs"' EXIT
grep -o 'src="img/[^"]*\.png" data-pdf="[^"]*" data-page="[0-9]*"' index.html |
  while IFS='"' read -r _ img _ pdf _ page _; do
    cached="$pdfs/$(printf '%s' "$pdf" | md5sum | cut -c1-32).pdf"
    [ -f "$cached" ] || curl -fsSL -o "$cached" "$pdf"
    # 600 px wide: sharp on high-DPI screens at the displayed card size
    pdftoppm -png -singlefile -f "$page" -l "$page" -scale-to-x 600 -scale-to-y -1 "$cached" "_site/${img%.png}"
    echo "$img <- $pdf page $page"
  done
