# Getting started

## Open ManuMD

Open <https://linsalrob.github.io/manumd/> in a desktop browser: Chrome, Firefox, Edge or Safari. ManuMD works on a phone or tablet, but a laptop or desktop screen is much more comfortable for writing.

On your first visit ManuMD shows a sample manuscript, so you can see what it does. The sample is replaced when you open or start a file.

You can also run ManuMD without the hosted site: download [`dist/index.html`](https://github.com/linsalrob/manumd/blob/main/dist/index.html) from the repository and open it in your browser. It's the same single file.

## Start writing

You have three ways to start:

- **Start a new file.** Click **＋** next to **Draft files**, at the bottom of the left-hand panel, and give the file a name, such as `paper.md`.
- **Open a file from your computer.** Click **Open .md** in the top bar and choose a Markdown file.
- **Load a file from GitHub.** Click **↗ GitHub**. See [Working with GitHub](github.md).

Each of these replaces the current draft. ManuMD asks first, unless the draft is empty or is still the sample.

## Choose a viewing mode

The view tabs above the editor let you switch between writing modes:

- **Split** keeps the Markdown source and live preview side by side.
- **Edit** hides the preview for a more focused writing view.
- **Preview** keeps the rendered manuscript front and centre.
- **Focus** hides the left and right side panels so the manuscript fills the page while you keep the current editor layout in the middle.

Use **A−** and **A+** to make the text larger or smaller for the current browser session; the setting applies to both the Markdown source and the preview.

## Your draft is saved as you type

Every change is saved in your browser straight away. The status bar at the bottom shows **● Draft saved in this browser**. If you close the tab and come back in the same browser, the draft is still there.

This draft lives only in this browser on this computer. Nobody else can see it, and it is lost if you clear your browser data. To keep the paper somewhere safer:

- **Save draft** (or {kbd}`Ctrl+S`, {kbd}`⌘+S` on a Mac) downloads the Markdown file to your computer.
- **Save commit**, in the GitHub dialog, saves it to a GitHub repository. See [Working with GitHub](github.md#save-a-commit).

## Share a PDF

Collaborators who don't use Markdown usually want a PDF. Click **Export PDF** in the top bar (or press {kbd}`Ctrl+P`, {kbd}`⌘+P` on a Mac). ManuMD opens the browser's print dialog with just the rendered manuscript: the editor, panels and toolbars are left out, whichever view you are in. Choose **Save as PDF** (in some browsers, **Microsoft Print to PDF** or the **PDF** menu) as the printer.

The PDF looks like the preview: citations in the preview's author–year style, the reference list, numbered figures and tables, and typeset equations. A title block made from the front matter's title, authors and affiliations is printed; the rest of the front matter is left out. Page size and margins come from the print dialog. For a journal-formatted PDF or Word file, convert the Markdown with Pandoc.

## Add citations

1. Click **Import .bib** and choose your BibTeX file, for example the one Paperpile exports.
2. Put the cursor where the citation should go and click **＋ Citation** (or press {kbd}`Ctrl+Shift+C`).
3. Search by author, title, year or key, and click the reference.

ManuMD inserts a citation such as `[@Smith2024]`. The preview shows it as "(Smith, 2024)" and adds the work to the reference list at the end. See [Citations](citations.md).

## Next steps

- [The workspace](workspace.md): what each part of the screen does.
- [Editing](editing.md): views, editing in the preview, and keyboard shortcuts.
- [Markdown and equations](markdown.md): what you can write.
