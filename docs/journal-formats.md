# From ManuMD to a journal's format

ManuMD is for writing. Its **Export PDF** prints the preview, in the preview's simple style, and ManuMD has no Word, JATS or LaTeX export. Its citation style is a fixed author–year style, not a journal's CSL style. To make the files a journal asks for, run the same Markdown through [Quarto](https://quarto.org/) or [Pandoc](https://pandoc.org/) on your computer.

Both read ManuMD's Markdown, citations and front matter, but they differ in two ways:

| | Quarto | Pandoc |
| --- | --- | --- |
| Authors and affiliations ([Authors and affiliations](authors.md)) | Read in full | Need a small filter, which keeps the names only |
| Cross-references | Quarto's own (`@fig-profile`, `{#fig-profile}`); not pandoc-crossref's | pandoc-crossref's (`@fig:profile`, `{#fig:profile}`), with the filter |
| Journal templates | Many, from [quarto-journals](https://github.com/quarto-journals) | Through your own template |
| JATS XML | With authors, affiliations, ORCID iDs and CRediT roles | Names only, with the filter |

ManuMD's preview numbers both styles of cross-reference. Write Quarto's labels if you will use Quarto, and pandoc-crossref's if you will use Pandoc; see [Cross-references in Quarto](#cross-references-in-quarto).

The commands below were run on the example manuscript in [Authors and affiliations](authors.md) with Quarto 1.9.38 (which includes Pandoc 3.8.3), and with Pandoc 3.13 and pandoc-crossref 0.3.26, all from conda-forge. Other versions may differ.

## Installing

Install Quarto from <https://quarto.org/docs/get-started/> and Pandoc from <https://pandoc.org/installing.html>, or both with conda or mamba from conda-forge:

```bash
mamba create -n quarto -c conda-forge quarto
mamba create -n pandoc -c conda-forge pandoc pandoc-crossref
```

Keep pandoc-crossref in step with Pandoc: each pandoc-crossref release is built for one Pandoc version, and with another it warns that "strange things may (and likely will) happen silently". Installing both from conda-forge, in their own environment, picks a matching pair. Quarto brings its own Pandoc, which can be a different version.

A PDF made through LaTeX needs a TeX installation. Quarto installs a small one with `quarto install tinytex`.

## With Quarto

Download the Markdown file (and its `references.bib` and images) into one folder, then:

```bash
quarto render paper.md --to html     # a web page
quarto render paper.md --to docx     # Word
quarto render paper.md --to jats     # JATS XML, as journals and PubMed Central use
quarto render paper.md --to typst    # a PDF, through Typst; no LaTeX needed
quarto render paper.md --to pdf      # a PDF, through LaTeX
```

What each shows of the authors:

- **HTML:** the authors with their affiliations.
- **Word:** the authors' names only, in Quarto's default Word template. Use a journal template, or a [reference document](https://quarto.org/docs/output-formats/ms-word-templates.html), for more.
- **JATS:** everything: names split into given and family names, ORCID iDs, emails, the corresponding author, numbered affiliations with department, city, state and country, and CRediT roles linked to the CRediT vocabulary.
- **Typst PDF:** each author's name, email and affiliations (institution names only).

### Journal templates

The [quarto-journals](https://github.com/quarto-journals) templates format the title block in a journal's own style. For example, for PLOS:

```bash
quarto add quarto-journals/plos
quarto render paper.md --to plos-pdf
```

This gives superscript affiliation numbers, numbered affiliations and the corresponding author's email in the PLOS layout. The PLOS template makes its PDF through LaTeX, so it needs TeX (see [Installing](#installing)). Other templates may use only some of the fields; check the template's README.

### Cross-references in Quarto

Quarto has its own cross-references, with a hyphen where pandoc-crossref has a colon: `{#fig-profile}` on the figure and `@fig-profile` in the text. ManuMD's preview numbers these as Quarto does (see [Quarto's labels](markdown.md#quartos-labels)), so for a paper you will render with Quarto, write Quarto's labels.

Quarto does not read pandoc-crossref labels. It treats `@fig:profile` as a citation, so the Word file shows `(fig:profile?)`, and the Typst PDF fails with "key `fig:profile` does not exist in the bibliography". For a paper already written with pandoc-crossref labels, either change them to Quarto's (`fig:` to `fig-`, and so on, in both the labels and the references), or:

- **Run pandoc-crossref inside Quarto,** by giving its full path in the front matter (a bare `pandoc-crossref` is looked for in the paper's folder and not found):

  ```yaml
  filters:
    - /full/path/to/pandoc-crossref
  ```

  This numbered the figures in our test, but the pandoc-crossref and Quarto's own Pandoc were different versions, and pandoc-crossref warned about it. Check the output carefully, or use Pandoc instead.

## With Pandoc

Pandoc's default templates expect `author` to be a list of names. Given ManuMD's structured authors they print nonsense (in our test, `true true`, from the `corresponding: true` fields). The filter {download}`quarto-authors.lua <_static/quarto-authors.lua>` turns the authors back into a list of names, which every Pandoc template understands. Put it next to the paper and add `--lua-filter`:

```bash
pandoc paper.md --lua-filter quarto-authors.lua --filter pandoc-crossref --citeproc -o paper.docx
pandoc paper.md --lua-filter quarto-authors.lua --filter pandoc-crossref --citeproc -o paper.pdf   # needs TeX
```

- The filter keeps the names only, in order. It does not print affiliations, ORCID iDs or corresponding authors: for those, use Quarto or a Pandoc template written for these fields.
- It reads each kind of name ManuMD accepts: a plain name, a list of names, `name:`, and `given`/`family` or `literal` names.
- `--filter pandoc-crossref` must come before `--citeproc`, so cross-references are numbered before citations are processed.
- If the front matter names the bibliography (`bibliography: references.bib`), Pandoc finds it without `--bibliography`.

## Scientific boxes in Pandoc and Quarto

Pandoc and Quarto keep a [scientific box](markdown.md#scientific-boxes)'s content without any help, but they don't number boxes or frame them, and they treat `@box:x` as a missing citation. The filter {download}`scientific-box.lua <_static/scientific-box.lua>` does what the preview does: it numbers the boxes, resolves the references and draws the frame in each format. For HTML, also use {download}`scientific-box.css <_static/scientific-box.css>`. To try them, download the example {download}`scientific-box-example.md <_static/scientific-box-example.md>` and its {download}`bibliography <_static/scientific-box-example.bib>`.

**With Pandoc**, put the filter before `--citeproc`, with the other filters:

```bash
pandoc paper.md --lua-filter quarto-authors.lua --lua-filter scientific-box.lua \
  --filter pandoc-crossref --citeproc -s --css scientific-box.css --embed-resources -o paper.html
pandoc paper.md --lua-filter quarto-authors.lua --lua-filter scientific-box.lua \
  --filter pandoc-crossref --citeproc -o paper.pdf      # needs TeX
pandoc paper.md --lua-filter quarto-authors.lua --lua-filter scientific-box.lua \
  --filter pandoc-crossref --citeproc -o paper.docx
```

**With Quarto**, name the filter (and, for HTML, the CSS) in the front matter:

```yaml
filters:
  - scientific-box.lua
format:
  html:
    css: scientific-box.css
```

What each format gets:

| Output | The box |
| --- | --- |
| HTML | The div, with its id and class, styled by `scientific-box.css`: a thin frame, and code that wraps. |
| LaTeX and PDF | A `tcolorbox` that breaks across pages. Code blocks in a box become `fvextra` `Verbatim` blocks that wrap long lines, marking each break with a small arrow. The filter adds both packages to the LaTeX header. |
| Word | A bordered table with one cell, holding the box's own paragraphs, lists and code, so it stays editable and can run across pages. No reference document is needed. |
| Typst (Quarto) | A bordered `#block` that breaks across pages. |
| Other formats, such as JATS | The div, numbered, with its content intact. |

In every format, "Box N." goes before each numbered box's title, and `@box:x` becomes a linked "Box N", as in the preview. In a group with real citations, the box goes into the citation's text, so `[@box:x; @Smith2020]` gives "(Box 1; Smith 2020)". The filter prints a warning for duplicate labels, wrongly numbered titles and references to boxes that don't exist.

- **Order.** Run the filter before `--citeproc`. After it, citeproc has already printed mixed groups such as `[@box:x; @Smith2020]` as missing citations. Before or after `--filter pandoc-crossref` both work.
- **Without the filter**, nothing is lost: the content of every box is kept, unframed. Only the references show as missing citations, such as `(box:x?)`.
- **LaTeX limits.** A `tcolorbox` can't hold a Pandoc table (`longtable`), so keep tables out of boxes in papers bound for LaTeX. In a two-column layout, a box fits a column: a full-width box that runs across pages needs the journal template's support. Some journal templates restrict packages; the filter needs `tcolorbox` (with its `breakable` and `skins` libraries) and `fvextra`.
- **Typst.** Quarto's Typst template justifies text, so long code lines in a box can show wide gaps between words.

**Tested** on the example above:

- Pandoc 3.13 with pandoc-crossref 0.3.26 and Pandoc 3.8.3, to HTML, PDF (pdfLaTeX from TeX Live 2021) and Word.
- Quarto 1.11.9 to HTML, and Quarto 1.9.38 to Word, PDF and Typst.

Every line of the long extract was in each PDF, and in the Word file the extract was identical to the source. The Word files were checked through their XML and by converting them back with Pandoc, not opened in Word or LibreOffice.

## Citation styles

Both tools format citations with a CSL style. Name it in the front matter, or with `--csl` in Pandoc:

```yaml
csl: nature.csl
```

Download the journal's style from the [Zotero Style Repository](https://www.zotero.org/styles) or the [CSL styles repository](https://github.com/citation-style-language/styles) and put it next to the paper. Without one, both use the Chicago author–date style. ManuMD's preview keeps its own author–year style whatever `csl` says.
