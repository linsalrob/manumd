# Markdown and equations

A ManuMD manuscript is a plain-text Markdown file: ordinary text, with a few symbols for formatting. The same file can be turned into Word, PDF or HTML with [Pandoc](https://pandoc.org/).

The preview supports the common subset of Markdown below. Anything else is shown as plain text, so nothing you write is lost; it simply isn't formatted in the preview.

## Markdown in two minutes

| You type | You get |
|---|---|
| `# Results`, `## Methods` | a heading and a subheading, down to `######` |
| `**bold**`, `*italic*`, `~~struck~~` | **bold**, *italic*, ~~struck~~ |
| `` `code` `` | `code` |
| `- item` or `1. item` at the start of a line | a bulleted or numbered list |
| a blank line | a new paragraph. A single line break doesn't start one. |
| `> quoted text` | a block quote |
| `[text](https://example.org)` | a link |
| `![A cat](images/cat.png)` | an image. See [Images and figures](images.md). |
| `$E = mc^2$` | an equation in the text |
| `$$ … $$` | an equation on its own line |
| `[@Smith2024]` | a citation. See [Citations](citations.md). |
| `@fig:entropy` | a numbered reference to a figure. See [Cross-references](#cross-references). |
| `<!-- note -->` | a hidden comment |

## Supported Markdown

**Headings.** `#` to `######` at the start of a line. Pandoc's `{#id}` after a heading sets its anchor, so `## Methods {#sec-methods}` can be linked as `[the methods](#sec-methods)`.

**Emphasis.** Bold, italic, strikethrough and inline code.

**Lists.** Bulleted (`-`, `*` or `+`) and numbered (`1.` or `1)`) lists. Indent a line by two or more spaces to continue the previous item. Nested lists are not supported in the preview.

**Code blocks.** Fence code with three backticks or tildes:

````markdown
```python
print("hello")
```
````

Nothing inside a code block is formatted, including comments, citations and math.

**Block quotes.** Lines starting with `>`.

**Tables.** A header row, then a delimiter row, then the body. Colons in the delimiter row set the alignment:

```markdown
| Sample | Reads | GC (%) |
|:-------|------:|:------:|
| A      | 1,204 | 41.2   |

Table: Reads per sample.
```

A paragraph starting `Table:` or `:`, just before or after the table, is its caption, as in Pandoc. One blank line between them is allowed.

**Horizontal rules.** A line of three or more `-`, `*` or `_`.

**Links.**

- Web links open in a new tab.
- `#heading` links scroll the preview to that heading.
- Relative links, such as `[the data](data/table.csv)`, open the file on GitHub when the draft was loaded from GitHub.

**Figures.** An image alone in its paragraph is a figure, with the text in square brackets as its legend. See [Figure legends](images.md#figure-legends).

**Image attributes.** Pandoc's attributes after an image, such as the figure labels used by pandoc-crossref, are applied and not shown:

```markdown
![Entropy across the genome.](images/fig1.png){#fig:1 width=100%}
```

- the identifier (`#fig:1`) becomes a link target, so `[Figure 1](#fig:1)` scrolls the preview to the figure;
- `width` and `height` size the image, in pixels or units such as `%`, `cm` or `in`;
- other attributes are ignored by the preview and kept in the file for Pandoc.

Attributes after a link, such as `[text](https://example.org){.external}`, are hidden too.

**Fenced divs.** Pandoc's `:::` fences are hidden, and the text between them is shown as usual. `::: {#refs}` marks where the reference list goes, as it does in Pandoc. The preview places it there, under your own heading, instead of at the end:

```markdown
# References

::: {#refs}
:::
```

`::: {#credit}` does the same for the author-contributions statement built from the authors' roles. It is ManuMD's own: Pandoc leaves the div empty. See [Authors and affiliations](authors.md#author-notes-and-the-contribution-statement).

**YAML front matter.** A block between `---` lines at the very top of the file holds the title, authors and Pandoc settings. When it has a title, authors or affiliations, the preview shows them as a title block, with the YAML itself folded away under **YAML front matter** (see [Authors and affiliations](authors.md)); otherwise it shows the front matter as text. ManuMD also reads the `bibliography:` field (see [Citations](citations.md#bibliography-from-github)) and the pandoc-crossref settings listed under [Cross-references](#cross-references).

```yaml
---
title: "Entropy in microbial genomes"
bibliography: references.bib
---
```

**Raw HTML.** Shown as text, never rendered. This keeps the preview safe however the Markdown was written.

## Cross-references

[pandoc-crossref](https://lierdakil.github.io/pandoc-crossref/) is a Pandoc filter that numbers figures, tables, equations and sections, and turns references to them into numbers. The preview does the same. It also numbers Quarto's cross-references, which use a hyphen instead of a colon; see [Quarto's labels](#quartos-labels).

Give the item a label that starts with `fig:`, `tbl:`, `eq:` or `sec:`:

| Item | Label it like this |
|---|---|
| Figure | `![Entropy across the genome.](images/fig1.png){#fig:entropy}` |
| Table | `Table: Reads per sample. {#tbl:reads}`, the caption line |
| Equation | `$$ H = -\sum_i p_i \log_2 p_i $$ {#eq:shannon}`, right after the closing `$$` |
| Section | `## Methods {#sec:methods}` |

Then refer to it by its label, with or without square brackets:

| You type | The preview shows |
|---|---|
| `@fig:entropy` or `[@fig:entropy]` | fig. 1 |
| `@Fig:entropy`, at the start of a sentence | Fig. 1 |
| `[@fig:entropy; @fig:length]` | figs. 1, 2 |
| `[@fig:a; @fig:b; @fig:c]` | figs. 1-3. Three or more numbers in a row become a range. |
| `[-@fig:entropy]` | 1, without the "fig." |
| `[Panel @fig:entropy]` | Panel 1. Your own word replaces "fig." |
| `@tbl:reads`, `@eq:shannon`, `@sec:methods` | tbl. 1, eq. 1, sec. 2 |

Figures, tables and equations are numbered in the order they appear. A reference can come before the item it names. Each number links to the item: click it to scroll the preview there. A label that matches nothing is shown in red as `¿fig:nope?`, and the status bar counts it. Sections are numbered by their place among the headings, such as 2.1, and a heading marked `{-}` or `{.unnumbered}` isn't counted.

**Captions.** When the paper uses pandoc-crossref, labelled figures and tables are numbered in their captions too: `Figure 1: Entropy across the genome.` The preview decides that the paper uses pandoc-crossref when a reference such as `@fig:entropy` appears in the text, or when the front matter names `pandoc-crossref` or one of the settings below. Otherwise captions are shown exactly as written, as plain Pandoc shows them.

If you number captions by hand, as in `![**Figure 1.** Entropy …]`, and then switch to pandoc-crossref, remove the hand-written numbers. Otherwise the paper shows both: `Figure 1: Figure 1. Entropy …`.

**Settings.** The preview reads these pandoc-crossref settings from the front matter:

```yaml
---
figureTitle: "Fig."           # caption label, default "Figure"
tableTitle: "Table"           # default "Table"
titleDelim: "."               # after the number in a caption, default ":"
figPrefix: [Figure, Figures]  # in references; also tblPrefix, eqnPrefix, secPrefix
---
```

A prefix is a single word, or a list of the singular and the plural. Other settings are left for pandoc-crossref.

To make the final paper, add the filter before the citation processor:

```bash
pandoc paper.md --filter pandoc-crossref --citeproc -o paper.docx
```

### Quarto's labels

[Quarto](https://quarto.org/docs/authoring/cross-references.html) has its own cross-references, with a hyphen where pandoc-crossref has a colon: `{#fig-entropy}`, `{#tbl-reads}`, `{#eq-shannon}` and `{#sec-methods}`, referred to as `@fig-entropy` and so on. The preview numbers these as Quarto 1.11 does, which differs from pandoc-crossref in a few ways:

| You type | The preview shows |
|---|---|
| `@fig-entropy` or `[@fig-entropy]` | Figure 1 |
| `[@fig-a; @fig-b; @fig-c]` | Figure 1, Figure 2, Figure 3. Each reference has its own prefix, and there are no ranges. |
| `[-@fig-entropy]` | 1 |
| `[Panel @fig-entropy]` | Panel 1 |
| `[@fig-entropy, left]` | Figure 1. Quarto leaves out text after the label. |
| `@tbl-reads`, `@eq-shannon`, `@sec-methods` | Table 1, Equation 1, Section 2 |

Labelled figures and tables are always numbered in their captions, as `Figure 1: Entropy across the genome.`, whether or not the text refers to them. Section references are numbered even without Quarto's `number-sections: true`.

Quarto's settings go in a `crossref` map in the front matter:

```yaml
---
crossref:
  fig-title: Fig          # caption label, default "Figure"; also tbl-title
  fig-prefix: Fig.        # in references; also tbl-prefix, eq-prefix, sec-prefix
  title-delim: "."        # after the number in a caption, default ":"
---
```

Quarto does not read pandoc-crossref labels, and pandoc-crossref does not read Quarto's. A manuscript that uses both is numbered in the preview, but the status bar warns "mixed cross-reference styles". See [Cross-references in Quarto](journal-formats.md#cross-references-in-quarto).

Any citation key that starts with `fig-`, `tbl-`, `eq-` or `sec-` is read as a cross-reference, as Quarto reads it. Quarto's other cross-references, such as subfigures, callouts (`#nte-`), theorems (`#thm-`) and code listings (`#lst-`), are not numbered in the preview.

## Scientific boxes

A box sets a protocol, a worked example, a definition or a set of guidelines apart from the text, numbered as Box 1, Box 2 and so on. It is a Pandoc fenced div with the class `scientific-box` and a label that starts with `box:`:

````markdown
As @box:checklist shows, each run is recorded.

::: {#box:checklist .scientific-box}

**A checklist for each run.**

1. Record the command, its inputs and the software versions.
2. Keep the output next to the command that made it.

:::
````

Click **▢** in the toolbar to put a box around the selected lines. The box can hold any Markdown: paragraphs, lists, links, equations, citations and code blocks.

**The title.** The bold first paragraph is the box's title. The preview puts **Box 1.** before it. A box with no bold first paragraph gets a **Box 1.** line at the top. If the title already starts with "Box" and a number (`**Box 1. A checklist.**`), the preview adds nothing, and warns if the number is not the box's place in the manuscript.

**Numbering.** Boxes are numbered in the order they appear, separately from figures and tables. Moving, adding or deleting a box renumbers the others and the references to them. The Markdown itself never changes. These boxes are not numbered, but are still framed:

- a box without an id, `::: {.scientific-box}`;
- a box whose id doesn't start with `box:`;
- a labelled box marked `{#box:x .scientific-box -}` or `.unnumbered`.

**References.**

| You type | The preview shows |
|---|---|
| `@box:checklist` or `[@box:checklist]` | Box 1 |
| `[@box:checklist; @box:protocol]` | Box 1, Box 2 |
| `Box [-@box:checklist]` | Box 1. The `-` leaves out the word "Box". |
| `[Panel @box:checklist]` | Panel 1. Your own word replaces "Box". |
| `[@box:checklist; @Smith2020]` | (Box 1; Smith, 2020). The citation is kept. |

Each number links to its box. A reference that matches no numbered box, such as `@box:nope`, is shown in red as `¿box:nope?` and counted in the status bar. An ordinary link, `[the checklist](#box:checklist)`, also goes to the box.

`box:` is ManuMD's own label. Neither Quarto nor pandoc-crossref numbers boxes: for the final paper, use the `scientific-box.lua` filter described in [Scientific boxes in Pandoc and Quarto](journal-formats.md#scientific-boxes-in-pandoc-and-quarto). There is no Quarto-style `box-` label, because Quarto lets a paper define its own cross-reference types, and a `box-` label could clash with one.

**Literal Markdown in a box.** To show Markdown as text, such as an extract from an instructions file, put it in a code block inside the box. Use a longer fence (four backticks) if the extract has code blocks of its own:

`````markdown
::: {#box:agent .scientific-box}

**Extract from `AGENTS.md`.**

````markdown
## Identity and authority
- Use distinct, least-privilege identities.
- Literal syntax stays literal: `:::`, `@box:agent`, `[@Smith2020]`.
````

:::
`````

Nothing in a code block is read as Markdown. Its headings are not headings, `@box:` is not a reference, and a `:::` line does not close the box. In the preview, long lines wrap inside the box, keeping their spacing, rather than scrolling. A long box may run across pages in the PDF.

**Problems the status bar counts as box warnings:**

- two boxes with the same label (references go to the first);
- a title numbered by hand with the wrong number;
- a box with no closing `:::` line. The preview runs it to the end of the manuscript, keeping its content, but Pandoc would not read it as a box at all.

**Nesting.** As in Pandoc, a fence with attributes opens a div and a bare `:::` closes the innermost open one. Use a longer fence for the outer div (`::::`) to make nesting easy to read. A box inside a box is numbered after the box that contains it.

{download}`scientific-box-example.md <_static/scientific-box-example.md>` is a complete example, with an ordinary box and a long literal extract. Its bibliography is {download}`scientific-box-example.bib <_static/scientific-box-example.bib>`.

## Comments

Text between `<!--` and `-->` is a comment:

```markdown
<!-- RAE: should this be 0.19 bits, as in Fig. S14? -->
```

Comments are hidden from the preview and the word count, but they stay in the file. That makes them useful for:

- **notes to co-authors.** Start the comment with your initials, so others know who wrote it.
- **notes to yourself or to an AI agent** that works on the file. A fixed prefix such as `<!-- TODO:` or `<!-- AGENT:` makes them easy to search for.
- **provenance:** where a number came from.

Things to know:

- A comment inside a code block is shown as code, not hidden.
- Comments are not private. Anyone who can read the file, for example on GitHub, can read them.
- Pandoc drops comments when it makes Word or PDF output. In HTML output they remain in the page source.
- [Editing in the preview](editing.md#editing-in-the-preview) never shows or changes comments between blocks.

## Equations

Write LaTeX math with Pandoc's syntax:

- `$...$` for math in the text, such as `$H = -\sum_i p_i \log_2 p_i$`.
- `$$...$$` for an equation on its own line. It can be on one line or spread over several:

  ```latex
  $$
  H = -\sum_{i=1}^{n} p_i \log_2 p_i
  $$
  ```

A `$` followed by a space, or a closing `$` followed by a digit, is not math, so prices such as "$100 and $1" are left alone. Write `\$` for a literal dollar sign.

Equations are typeset with [KaTeX](https://katex.org/), which handles most LaTeX math but not every package. ManuMD downloads KaTeX the first time a draft contains math. If you are offline, or the download fails, equations are shown as their TeX source and the rest of the preview still works. See [Your data and privacy](privacy.md#katex).

## Turning the Markdown into a paper

ManuMD's preview is for writing, not for the final layout. To make a Word or PDF file in the journal's style, use Pandoc with its citation processor:

```bash
pandoc paper.md --citeproc --bibliography references.bib --csl journal.csl -o paper.docx
```

The citation syntax, front matter and math in ManuMD are all Pandoc's, so the same file works. If the front matter names the bibliography, you can leave out `--bibliography`. If the paper uses cross-references, add `--filter pandoc-crossref` before `--citeproc`. See [Cross-references](#cross-references). If the front matter has structured authors (see [Authors and affiliations](authors.md)), add `--lua-filter quarto-authors.lua`, or use Quarto. [From ManuMD to a journal's format](journal-formats.md) has tested commands for Word, PDF, JATS and journal templates, with both Pandoc and Quarto.
