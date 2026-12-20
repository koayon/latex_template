# Section Guides: Index

Load a guide whenever the review scope touches that part of the paper.
- A reviewer working on the intro reads `introduction.md`.
- A reviewer whose scope contains figures also reads `figures_and_captions.md`.
- The `story` reviewer always reads `abstract.md` and `introduction.md`.

Each guide has **structural checks** and **polishing checks**. Use the half that matches the review type, and skim the other half only for context.

| Part of paper | Guide | Typical file names |
|---|---|---|
| Title, abstract | `abstract.md` | `0_abstract.tex`, the `\title{}` in main |
| Introduction, contributions | `introduction.md` | `1_introduction.tex` |
| Background, preliminaries, problem setting | `background.md` | `2_background.tex` |
| Methods, experimental setup | `methods.md` | `3_methods.tex`, `4_experimental_setup.tex` |
| Results, analysis, case studies | `results.md` | `5_results.tex` |
| Discussion, limitations | `discussion.md` | `6_discussion.tex` |
| Related work | `related_work.md` | `7_related_work.tex` |
| Conclusion, future work | `conclusion.md` | `8_conclusion.tex` |
| Any figure or chart | `figures_and_captions.md` | `0__hook_figure.tex`, `\begin{figure}` anywhere |
| Any table | `tables.md` | `\begin{table}` anywhere |
| Appendix | `appendix.md` | `paper_appendix_sections/*` |

If a section doesn't match any guide (for example a "position" section, or a theory section with theorems), use the closest guide. For theory-heavy papers, also read `notes/theory_papers.md` if it exists. For datasets or benchmarks papers, also read `notes/dataset_benchmarks_papers.md`.

`../sources.md` has condensed summaries of every external source the guides cite. Each guide also lists the author's own repo notes that it draws on.
