# latextemplates.github.io

Homepage of the [latextemplates](https://github.com/latextemplates) organization, served at <https://latextemplates.github.io/>.

The page is plain `index.html`.
`./build.sh` writes the site to `_site/` and renders the page previews from the example PDFs the templates publish (needs `curl` and `pdftoppm` from poppler-utils).
To add a preview, add an `<img src="img/NAME.png" data-pdf="PDF-URL" data-page="N">` to `index.html`.

GitHub Actions builds and deploys on every push to `main` and weekly, so the previews follow the templates.
