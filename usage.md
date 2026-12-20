# Usage

## Choosing a Venue

The template uses the COLM 2026 style by default. Change two lines at the top of `main.tex` to switch:

```latex
\providecommand{\venue}{colm}         % colm | iclr | neurips | icml
\providecommand{\papermode}{preprint} % preprint | anon (for submission) | final (camera-ready)
```

These set the style, fonts, page header, line numbers, anonymity and bibliography style together, and hide the acknowledgements when the paper is anonymous.
To try another venue without editing the file, run `make pdf VENUE=icml PAPERMODE=anon`.
ICML has its own title block, in `paper_sections/0__icml_title.tex`.
Check the venue's current author kit before you submit, because the style files here may be out of date.

Figures use `[H]`, which puts them exactly where they are in the source. For two-column styles such as ICML, use `[ht]` instead.

## Commands

| Command | What it does |
|---|---|
| `make pdf` | Build the paper |
| `make watch` | Rebuild whenever a file changes |
| `make todos` | List the placeholders that are still in the paper |
| `make check` | Lint the `.tex` files |
| `make format` | Format the `.tex` files |
| `make wordcount` | Count words |
| `make diff BASE=<git ref>` | Build `diff.pdf`, which marks the changes since an earlier version |
| `make arxiv` | Build the arXiv upload |
| `make md` | Export the paper to Markdown |
| `make lw_md` | Export the paper to Markdown for LessWrong, with the figures as images |
| `make hooks` | Install the git hooks |

`make help` lists the options. The top of the `makefile` lists what each command needs installed.

## Macros and Boxes

- `paper_sections/0__macros.tex`: notation, placeholders (`\todo`, `\placeholder`, `\citeneeded`), a colour-blind-safe palette, table icons and a pull quote.
- `paper_sections/0__box_styles.tex`: callout boxes, and boxes for prompts and agent transcripts. Keep real prompts in `prompts/` and load them with `\promptfile`.

Write vectors as `\vx` and matrices as `\mX`. Both exist for every letter.

## Splitting a Long Section

Put the parts in their own files, such as `paper_sections/3-1_name.tex`, and load them from the section file with `\input{3-1_name.tex}`.

## Reviewing with Claude

`.claude/skills/` has [Claude Code](https://claude.com/claude-code) skills that review the flow of the whole paper, the structure or polish of one section, and typos.
Fill in the second half of `CLAUDE.md` first, so that the reviews know your paper's conventions.
They follow the advice in `notes/reviewing_doc.md`, which is also useful for asking people for feedback.
