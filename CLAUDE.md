# CLAUDE.md

## General writing advice

This repo is built from a LaTeX template for empirical ML papers. The writing guidance lives in the repo itself, so read it rather than restating it here:

- `README.md`: the paper timeline, "General Writing Advice", "Reader Experience", "Figures and Charts" (including the figures test) and the pre-submission checklist.
- `usage.md`: how the template works: venues, `make` commands, macros and boxes.
- `plotting/PLOTTING.md`: the checklist for charts, with the style in `plotting/paper_style.py`.
- `notes/reviewing_doc.md` and `assets/reviewing_pyramid.png`: how papers are reviewed. Structural reviews cover thesis → contributions → story → structure → soundness; polishing reviews cover clarity → beauty.
- `notes/cheatsheet.md`: a condensed ML paper-writing guide covering structure, evidence, style and LaTeX practice.
- `notes/abstract.md`, `notes/intro.md`, `notes/visuals.md`, `notes/parts_of_paper.md`, `notes/writing_slow_process.md`: guidance on specific parts of the paper.
- Each `paper_sections/*.tex` file has `%` comments describing what that section should do. Those comments are template guidance: don't delete them, and don't count them as paper text.
- `helpers/`: author intent. `pre_writing.md` has the thesis, audience, venue and deadline. `outline.md` has the planned structure. There are also `related_work.md` and `strong_inference.md`.

Review and editing skills live in `.claude/skills/`: `paper-flow-review` (paper-level structure and flow across sections), `section-structural-review` (deep structural review of one section), `section-polishing-review` (polishing review of one section), `review-update` (a follow-up pass on any of those three reports after revisions: what's resolved, what's left, what's new) and `paper-typo-check`. The two `section-*` skills take exactly one section per run. `_shared/` holds the guides and scripts that they have in common; it is not a skill.

Working conventions:

- **Never run git.** The author makes all commits and pushes.
- **One clause per line** in `.tex` prose, with a line break after each clause or punctuation mark. Never rewrap paragraphs.
- Use `\emph{}` for emphasis, not `\textit`. Use `\citet` or `\citep`, never bare `\cite`.
- `\todo{...}`, `\placeholder{...}`, `\citeneeded[...]`, `[CITE X]`, `[STAT]` and `\ldots` are deliberate placeholders. Flag them if they matter, but don't invent content to fill them.
- Label prefixes: `sec:`, `app:`, `fig:`, `tab:`, `eq:`. Refer to them with `\Cref`.
- Vectors are `\vx` and matrices are `\mX` (see `styles/math_commands.tex`). Other notation and colours are in `paper_sections/0__macros.tex`.
- The venue and mode are set at the top of `main.tex`. Don't edit venue files in `styles/`.
- Build with `make pdf`. `make check` runs ChkTeX.

## Specific to this paper

<!-- Fill these in as you decide them. Delete the ones that you don't need. -->

- **Method name and capitalisation:** <!-- e.g. "Method X", never "method-X" -->
- **Terms to avoid:** <!-- older names or synonyms that shouldn't appear in the text -->
- **Spelling:** <!-- UK or US English -->
- **Model, dataset and metric names:** <!-- exact spellings -->
- **Figure colours and order:** <!-- which colour each method has, and the order in legends, panels and table rows -->
- **Target venue and register:** <!-- and how the preprint or blog version should differ -->
- **Habits to watch for:** <!-- e.g. too many footnotes in first drafts -->
