# Authors and affiliations

A manuscript's title, authors and affiliations live in the YAML front matter at the top of the Markdown file. ManuMD shows them as a title block: the authors in order, each with superscript numbers for their affiliations, a link to their ORCID record and a mark for corresponding authors, then the numbered list of affiliations and the corresponding authors' email addresses. You never type the superscripts yourself, and an affiliation shared by several authors is written once.

ManuMD uses the [Quarto authors and affiliations format](https://quarto.org/docs/journals/authors.html), so Quarto and Pandoc read the same front matter. The YAML is the only copy: the **Manuscript metadata** dialog reads it and writes it back.

## An example

```yaml
---
title: Example research manuscript
author:
  - name: Alex Example
    email: alex@example.org
    orcid: "0000-0002-1825-0097"
    corresponding: true
    affiliations:
      - ref: flinders
    roles:
      - Conceptualization
      - Writing – original draft
  - name: Sam Example
    affiliations:
      - ref: flinders
      - ref: partner
affiliations:
  - id: flinders
    name: Flinders University
    department: College of Science and Engineering
    city: Adelaide
    state: South Australia
    country: Australia
  - id: partner
    name: Example University
    country: Australia
bibliography: references.bib
---
```

The preview shows:

> Alex Example<sup>1,\*</sup> (ORCID), Sam Example<sup>1,2</sup>
>
> <sup>1</sup>College of Science and Engineering, Flinders University, Adelaide, South Australia, Australia\
> <sup>2</sup>Example University, Australia
>
> <sup>\*</sup>Corresponding author: Alex Example (alex@example.org)

Affiliations are numbered in the order the authors use them, so reordering the authors renumbers them.

If the manuscript's first heading is the same as the `title` (as in `# Example research manuscript`), the title is not repeated: the authors appear under that heading. Otherwise the title from the front matter is shown above the authors.

## What ManuMD reads

**Title.** `title`, and `subtitle` if there is one. Like Pandoc, the title may use Markdown emphasis.

**Authors.** `author` (or `authors`) can be:

- one name: `author: Jane Doe`;
- a list of names: `author: [Jane Doe, John Smith]`, or one per line, each starting with `- `;
- a list of authors, each with these fields:

| Field | What it holds |
| --- | --- |
| `name` | The author's name. It can also be split into `given` and `family` (and `literal`, `dropping-particle` and `non-dropping-particle`), as Quarto allows. |
| `email` | An email address, linked in the corresponding-author note. |
| `orcid` | An ORCID iD such as `"0000-0002-1825-0097"`. Put it in quotes. ManuMD checks its final check digit (which can be `X`) and links it to `https://orcid.org/`. |
| `corresponding` | `true` for a corresponding author. Quarto also accepts it under `attributes:`, and so does ManuMD. Several authors can be corresponding authors. |
| `affiliations` | A list. Each item is `ref: <id>` to an affiliation in the top-level `affiliations` list, an affiliation written in place (with `name`, `city` and so on), or just a name such as `- Flinders University`. |
| `attributes` | `equal-contributor: true` and `deceased: true`, as Quarto documents them. ManuMD also accepts them directly on the author, as it does `corresponding`. |
| `note` | A note about the author, such as a present address. |
| `roles` (or `role`) | Contributor roles: a role, a list of roles, or a list of roles with their degree, such as `- conceptualization: lead`. The 14 [CRediT](https://credit.niso.org/) roles are recognised however they are written (`Writing – original draft`, `writing-original-draft`). |

Any other field, such as `url` or `acknowledgements`, is kept in the file as written and passed on to Quarto or Pandoc, but not shown in the preview.

**Affiliations.** The top-level `affiliations` list holds affiliations shared between authors. Each has an `id`, which authors refer to with `ref`, and any of `name`, `department`, `group`, `address`, `city`, `state` (or `region`), `postal-code` and `country`. The preview joins them in that order. The institution's name goes in `name`. These are Quarto's keys: Quarto leaves any other key out of the title block, so ManuMD shows it neither, but keeps it in the Markdown and lists it among the metadata warnings, suggesting the right key for common ones, such as `institution` (use `name`) or `zip` (use `postal-code`).

ManuMD treats two affiliations as the same only when they have the same `id`, or when they are written in place with exactly the same text. It never merges affiliations because their names look alike: two spellings of a university are two affiliations until you give them one `id`.

## Author notes and the contribution statement

Beside each author's affiliation numbers and `*`, the title block marks:

- `†` an equal contributor, with the note "These authors contributed equally to this work.";
- `‡` a deceased author, with the note "Deceased.";
- a letter for an author's `note`, with the note's text below. Authors with the same note, such as a shared present address, share its letter.

```yaml
author:
  - name: Alex Example
    attributes:
      equal-contributor: true
    note: "Present address: Example Institute, Melbourne, Australia"
    roles:
      - conceptualization: lead
      - Writing – original draft
  - name: Sam Example
    attributes:
      equal-contributor: true
    roles:
      - Conceptualization
      - Software
```

From the authors' roles, the preview builds an author-contributions statement. It lists each CRediT role in CRediT's order, then any other roles, with the authors who had them and their degree:

> **Conceptualization:** Alex Example (lead), Sam Example. **Software:** Sam Example. **Writing – original draft:** Alex Example.

Full names are used rather than initials, which can be the same for two authors. The statement goes where you put an empty `{#credit}` div, under your own heading:

```markdown
## Author contributions

::: {#credit}
:::
```

Without one, it goes at the end of the manuscript under an **Author contributions** heading, before a reference list added there. Like the `{#refs}` div, `{#credit}` is ManuMD's: Pandoc and Quarto leave the div empty, and make their own statement only where a journal template does (Quarto's JATS output, for example, lists each author's CRediT roles).

## Warnings

Problems are listed in a yellow box under the title block, and counted in the status bar. They don't stop the preview. ManuMD warns about:

- an ORCID iD that is not in the `0000-0000-0000-0000` form, or whose check digit is wrong (often a typing mistake);
- an email address that is not one;
- a corresponding author with no email address;
- a `ref` to an affiliation id that is not defined, and an affiliation that no author uses;
- two affiliations with the same id;
- an author with no name;
- only one author marked as an equal contributor;
- a role that is not a name, or a name and a degree.

The warnings, the **Edit authors** button and the YAML are not printed when you export a PDF; the title block is.

If the front matter can't be read at all (for example, a value containing a colon followed by a space that is not in quotes, which YAML does not allow), the preview shows the front matter as text, with the line and the reason. Correct it in the Markdown; nothing is changed until you do.

## The Manuscript metadata dialog

Open it with **✎ Authors** under Quick actions, **Edit authors** under Manuscript tools in the right-hand panel, or the **Edit authors** button on the title block in the preview. It shows:

- **Title.**
- **Authors**, one card each, with their name, ORCID iD, email and note, **Corresponding author**, **Contributed equally** and **Deceased** tick boxes, a tick box for each shared affiliation, and the 14 CRediT roles under **CRediT roles**. The **↑** and **↓** buttons move an author up or down, and **Remove** removes them. **＋ Add author** adds one at the end.
- **Affiliations**, the shared list, with the institution, department, city, state or region, country and id. **＋ Add affiliation** adds one with a new id such as `aff1`; tick it for each of its authors. Changing an id changes the authors' references to it too. Removing an affiliation that authors use removes it from them, after asking.

Warnings for the edited metadata are shown at the bottom of the dialog as you type. **Apply** writes the changes into the front matter; **Cancel** or {kbd}`Esc` discards them.

Apply changes only what you edited:

- The front matter's other keys (`bibliography`, `abstract`, pandoc-crossref settings and anything else), and the comments between them, are left exactly as they were. So is everything below the front matter.
- Only the entries that changed (`title`, `author` and `affiliations`) are rewritten. Within them, an author or affiliation that did not change keeps its original lines, comments included: moving an author moves their lines unchanged.
- Fields the dialog doesn't show, such as `url`, are kept. A new **Contributed equally** or **Deceased** mark is written under `attributes:`, where Quarto documents it; one already written directly on the author is changed there.
- An author or affiliation the dialog edits is written in the standard form shown in the example above, with ORCID iDs in quotes. Comments inside that one entry are not kept.

If the manuscript has no front matter, Apply adds it at the top. The change shows in the commit dot like any other edit, and is saved with the draft and committed to GitHub with it. In most browsers {kbd}`Ctrl+Z` ({kbd}`⌘+Z` on a Mac) in the Markdown undoes it.

Affiliations written in place inside an author's entry, a name written in a form the dialog can't edit, and roles other than the CRediT ones are shown but not edited in the dialog; edit them in the Markdown.

## Anonymised view for double-blind review

For a double-blind submission, click **◌ Anonymise** under Quick actions (or **Anonymise** under Manuscript tools in the right-hand panel). The preview, and a PDF exported from it, then keep the title but leave out:

- the authors, affiliations, ORCID iDs and email addresses;
- the corresponding-author, equal-contribution, deceased and author notes;
- the author-contributions statement;
- the YAML front matter, including front matter shown as text.

A yellow banner at the top of the preview says the view is anonymised; it is not printed. The PDF's suggested file name ends in `-anonymised`. Click **Show authors** in the banner, or the button again, to return to the normal view. Metadata warnings are still counted in the status bar, but not listed, since they name the authors.

Anonymising changes only what ManuMD shows. The Markdown is not changed, so the draft, a downloaded file and a commit to GitHub all keep the authors. The setting lasts until you close the tab, including after a reload.

ManuMD hides only the metadata in the front matter. **The manuscript itself can still identify you:** check the acknowledgements, funding statement, self-citations ("in our previous work [@Edwards2024]"), file and image names, the text in figures, and links such as GitHub or data repository URLs before you submit. ManuMD does not look for these.

## Supported YAML

ManuMD has no YAML library, to stay a single file with no dependencies. It reads the YAML used for manuscript metadata: `key: value` mappings and `- ` lists by indentation, plain and quoted values, `|` and `>` block text, one-line or bracketed lists and mappings such as `[a, b]` and `{ref: x}`, and `#` comments. It reports anything else, such as anchors (`&`), aliases (`*`) and tags (`!`), rather than guessing. Only the `title`, `subtitle`, `author`, `authors` and `affiliations` keys are read this way; other keys can use any YAML.

## Using the metadata with Quarto and Pandoc

The front matter goes unchanged to [Quarto](https://quarto.org/docs/journals/authors.html), which reads the authors and affiliations in full: its JATS output, for example, has the ORCID iDs, corresponding authors, numbered affiliations and CRediT roles, and its journal templates lay out the title block in the journal's style. Pandoc's default templates expect `author` to be a list of names, and print structured authors wrongly; the `quarto-authors.lua` filter turns them back into names. ManuMD's **Export PDF** prints the preview's title block, not a journal layout. See [From ManuMD to a journal's format](journal-formats.md) for tested commands.
