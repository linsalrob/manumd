# ManuMD

[![DOI](https://zenodo.org/badge/DOI/10.5281/zenodo.25322182.svg)](https://doi.org/10.5281/zenodo.25322182)

ManuMD is a local-first Markdown writing prototype for research manuscripts.

**Documentation:** <https://manumd.readthedocs.io/>, built from [`docs/`](docs/). Co-authors new to GitHub can start with [Editing a paper with co-authors](docs/collaborating.md).

## Current prototype

- Edit Markdown with a live preview (split, edit-only, preview-only or focus view), inline image display, and view-local text sizing with **A−** and **A+**.
- The **Outline** in the left-hand panel lists the H1–H3 headings. Click one, or press Enter on it, to jump there: the Markdown and the preview both scroll to the heading, and the cursor moves to it.
- Each section of the left-hand panel (Outline, Quick actions, Writing setup and Draft files, from the top) can be closed by clicking its heading, for example to give the outline the whole panel. The browser remembers which sections are closed.
- In split view, double-click either pane to bring the other into line at the same place, or turn on **⇅ Sync scroll** to keep them scrolled together.
- In preview view, double-click a paragraph, heading, list item, table row, quote, equation or code block (or press Enter in the preview) to edit its Markdown in place. Ctrl/⌘+Enter, **Apply** or clicking away applies the edit; Esc cancels. The edit replaces exactly the Markdown lines that block came from, so the rest of the file, including citations, math and comments, is unchanged.
- Use **Focus** to hide the side panels and leave the manuscript as the main view, or use **A−** and **A+** to make the editor text larger or smaller for the current browser session.
- Load a BibTeX file exported or synced from Paperpile, search it, and insert Pandoc-style citations. Import the `.bib` file with **Import .bib**, or keep it in the manuscript's GitHub repository and it is loaded with the Markdown. The preview formats citations and builds a reference list in order of first citation, and the status bar flags citation keys that are not in the loaded bibliography.
- Keep the title, authors, ORCID iDs, corresponding authors and affiliations in the YAML front matter, in the [Quarto authors and affiliations format](https://quarto.org/docs/journals/authors.html) that Quarto and Pandoc read. The preview (and PDF export) shows them as a title block: authors in order with superscript affiliation numbers, ORCID links and corresponding-author marks, then the numbered, de-duplicated affiliations. Invalid ORCID iDs (by check digit), undefined affiliation references, duplicate ids and similar problems are listed as warnings. Equal contributors (†), deceased authors (‡) and author notes such as present addresses (lettered) are marked too, and the authors' roles make a CRediT author-contributions statement, placed by a `::: {#credit}` div or at the end. The **Manuscript metadata** dialog (**✎ Authors**) adds, edits, removes and reorders authors and shared affiliations, with CRediT roles; Apply rewrites only the metadata entries that changed and leaves unchanged authors' lines, every other front-matter key and the manuscript body byte for byte as they were. ManuMD reads the YAML subset that metadata uses with its own small reader (no dependency) and reports anything outside it rather than guessing. See [Authors and affiliations](docs/authors.md).
- **◌ Anonymise** gives an anonymised preview and PDF for double-blind review: the title stays, and the authors, affiliations, ORCID iDs, emails, notes, contribution statement and YAML are hidden. Only the view changes, never the Markdown. A banner warns that acknowledgements, funding, self-citations, file names, figures and links can still identify the authors.
- Open and download Markdown files.
- Export the preview as a PDF with **Export PDF** (or Ctrl/⌘+P), for collaborators who want a PDF rather than Markdown. ManuMD prints the rendered manuscript (formatted citations, the reference list, figures and typeset equations) without the editor around it, and the browser's print dialog saves it as a PDF. It is the preview's simple style, not a journal layout: use Quarto or Pandoc for a final, journal-formatted PDF, Word or JATS file. [From ManuMD to a journal's format](docs/journal-formats.md) has tested commands, and `docs/_static/quarto-authors.lua` lets Pandoc's default templates read ManuMD's structured authors.
- Load a Markdown file from GitHub and save changes as a commit using a fine-grained token entered for that browser tab. The repository, branch and file are remembered with the draft, so the GitHub dialog is filled in after a reload. The ten most recently loaded or committed files are listed in the dialog under Recent manuscripts, to switch between papers. The list keeps locations only, never tokens; one fine-grained token can cover several manuscript repositories.
- A dot beside the file name, and in the source label in the top bar, shows whether the draft is committed: a filled green dot when it matches the text last loaded from or committed to its GitHub file, a hollow red ring as soon as it differs, and grey for a draft not connected to GitHub. Undoing every change turns it green again, and it keeps its state after a reload. It compares with the last load or commit in this browser, so it does not show commits made on GitHub since.
- Download the images in the paper's images folder on GitHub (by default `images/`, next to the Markdown file) when the file is loaded, and cache them in the browser so later loads only download images that have changed.
- Keep draft text, the document name and the bibliography in browser local storage.

The sample manuscript and sample figure are illustrative. They are included to make the editor usable on first launch.

### Citations

Citations use Pandoc syntax, so the same Markdown can be converted with Pandoc and `--citeproc`:

- `[@Smith2024]` — a single citation
- `[@Smith2024; @Lee2023]` — several works; picking a second citation from the picker straight after a citation adds it to the same group
- `[see @Smith2024, p. 4]` — prefix and locator
- `[-@Smith2024]` — year only, for use after the author's name in the text

When a Markdown file is loaded from GitHub, ManuMD also loads its bibliography from the same repository and branch. It uses the file named by the `bibliography:` field in the Markdown's YAML front matter (the field Pandoc reads; for a list, the first file), or else the **BibTeX file** set in the GitHub dialog, `references.bib` next to the Markdown file by default. Paths are relative to the Markdown file. The loaded bibliography replaces the imported one, unless you import a `.bib` file while it loads; leave the BibTeX file empty, with no `bibliography:` field, to keep the imported one. ManuMD never commits the bibliography. A Markdown file opened from your computer cannot read files next to it, so import its `.bib` file.

The preview uses a simple author–year style. It does not apply journal citation styles (CSL); use Pandoc for final formatting. BibTeX parsing handles Paperpile's quoted values, nested braces, common LaTeX accents and escapes, multi-line fields and corporate (braced) authors. Duplicate keys are reported and the first entry is used.

### Markdown preview

The preview supports a common subset of Markdown: headings, paragraphs, bold, italic, strikethrough, inline code, fenced code blocks, links (web links open in a new tab, `#heading` links scroll the preview, and relative links open the file on GitHub when the draft was loaded from there), images, bulleted and numbered lists (not nested), block quotes, tables with a header row, horizontal rules, YAML front matter (a title block when it has a title, authors or affiliations, otherwise shown as text; it is not counted in the word count), and Pandoc fenced divs (`:::` lines are hidden; `::: {#refs}` places the reference list and `::: {#credit}` the author-contributions statement). An image alone in its paragraph is a figure, with its text as the legend, and a `Table:` paragraph next to a table is its caption, as in Pandoc. Pandoc attributes after an image, such as `{#fig:1 width=100%}`, are hidden: the identifier becomes a link target and `width` and `height` size the image. pandoc-crossref labels (`#fig:`, `#tbl:`, `#eq:`, `#sec:`) number figures, tables, equations and sections, and references such as `@fig:1` or `[@fig:1; @fig:2]` show their numbers and link to them; captions are numbered when the paper uses pandoc-crossref. A fenced div with the class `scientific-box` and a `box:` label (`::: {#box:x .scientific-box}`) is a numbered box, Box 1, Box 2 and so on, referred to as `@box:x`, for protocols, worked examples or literal extracts in a code block; **▢** in the toolbar wraps the selection in one, and `docs/_static/scientific-box.lua` numbers and frames boxes in Pandoc and Quarto output (HTML, LaTeX/PDF, Word, Typst). Quarto's labels (`#fig-x`, `@fig-x`) are numbered too, as Quarto numbers them, with a status-bar warning if a manuscript mixes the two styles. HTML comments (`<!-- ... -->`) are hidden from the preview and the word count, except inside code. Other raw HTML in the Markdown is displayed as text, not rendered.

### Equations

LaTeX math uses Pandoc syntax: `$...$` for inline math and `$$...$$` for display math (on one line or spread over several). A dollar sign followed by a space or followed by a digit after the closing `$` is not treated as math, so prices such as "$100 and $1" are left alone; write `\$` for a literal dollar sign. Equations are typeset with [KaTeX](https://katex.org/), which supports most LaTeX math but not every package.

KaTeX is the one external component. When a draft contains math, ManuMD fetches KaTeX 0.19.0 from the jsDelivr CDN, pinned to that version and checked with Subresource Integrity. Only the KaTeX files are requested: manuscript text is never sent. Offline, or if the CDN is unreachable, equations are shown as TeX source.

## Privacy and limitations

The editor has no server-side manuscript storage. Drafts and bibliography are saved in the current browser's local storage. If browser storage is unavailable or full (for example, with a very large bibliography), the status bar says so and the content is kept only until the tab closes. GitHub operations send the selected file and token directly from the browser to GitHub. The token is kept in the tab's session storage, so you do not have to re-enter it for each load or save, or after reloading the page. The browser clears it when the tab is closed; it is never written to local storage, and "Forget token" clears it at once. Session storage belongs to the site's origin, so other pages on the same origin opened in that tab (for example, other GitHub Pages projects under the same account) could read the token. Use Forget token on a shared computer, and use a fine-grained token limited to your manuscript repositories. If GitHub refuses a request, the GitHub dialog explains the likely cause, such as a token whose Repository access does not include the manuscript repository or which lacks Contents access. A browser Grammarly extension may work in the Markdown text area, depending on the browser and extension.

When you save to GitHub, ManuMD commits against the version you loaded. If the file has changed on GitHub since then, the commit is refused rather than overwriting the newer version; download your draft, load the file again and reapply your edits, or tick **Overwrite the file on GitHub** in the GitHub dialog to commit your draft over the newer version, which stays in the repository's history. Saving to a path you did not load asks before replacing an existing file. Saving to a branch that does not exist offers to create it from the loaded branch, which is the way to commit when the repository's rules require pull requests.

This is an early prototype. It loads and saves one Markdown file at a time. ManuMD never commits images to GitHub. When a file is loaded from GitHub, the image files directly inside its images folder (set in the GitHub dialog, relative to the Markdown file; subfolders are not read) are downloaded and cached in the browser's IndexedDB. Each image is identified by its Git blob SHA, so a later load only downloads images that have changed, and cached images are shown after a reload, even offline. The cache keeps the images of the three most recently loaded versions of each folder, and a reloaded draft shows the images of the version it was loaded with. Images over 25 MB are skipped. If the folder cannot be refreshed (for example, offline or when GitHub is unavailable), the last cached copy is shown. Images added with "Add image files" are previewed for the current session only. Images referenced by relative paths show a placeholder until they are loaded. Opening a file, loading from GitHub or starting a new file replaces the local draft, after confirmation.

## Run locally

Open `dist/index.html` in a modern browser. The GitHub API requires a network connection; local editing and preview work without one.

## Documentation

The user documentation is Markdown in `docs/`, built with Sphinx and MyST by Read the Docs (`.readthedocs.yaml`) on each push to `main`. To build it locally:

```bash
python3 -m venv .venv
.venv/bin/pip install -r docs/requirements.txt
.venv/bin/python -m sphinx -W -b html docs docs/_build/html
```

The Sphinx toolchain is used only for the documentation; the app itself stays dependency-free.

## Hosted version

Each push to `main` that changes `dist/` publishes the app to GitHub Pages at <https://linsalrob.github.io/manumd/> via `.github/workflows/pages.yml`. The hosted page is the same static file: drafts, bibliography and tokens stay in your browser exactly as they do locally.

## Citing ManuMD

If you use ManuMD in your research, please cite it. The citation metadata is in [`CITATION.cff`](CITATION.cff): GitHub's **Cite this repository** button, in the repository's About panel, turns it into APA or BibTeX. Each release is archived on Zenodo. To cite ManuMD in general, use the DOI for all versions, [10.5281/zenodo.25322182](https://doi.org/10.5281/zenodo.25322182), which always resolves to the latest release. To cite the exact version you used, use that release's DOI, listed on the Zenodo record: [10.5281/zenodo.25330637](https://doi.org/10.5281/zenodo.25330637) for v0.2.0, and [10.5281/zenodo.25322183](https://doi.org/10.5281/zenodo.25322183) for v0.1.0.
