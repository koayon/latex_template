# Section Guide: Figures, Charts and Captions

**Why it matters.** Visuals are the graphical interface between people and data. They are often the hooks that tell readers what the takeaways are. After the abstract, the key figure is the most-read part of a paper. People are drawn to beauty, and papers with beautiful visuals get reread and cited more.

**Figures test.** Strip the paper down to the title, abstract, and figures with their captions. Can a reader reconstruct the main story? If not, iterate.

## Structural checks (story and structure)
- **Hook figure.** There is an eye-catching Figure 1 on page 1, or the top of page 2, that conveys the central point of the paper, with a "killer caption". It is consistent with the abstract.
- **One message per figure.** Each figure answers exactly one question. If the caption can't carry a single takeaway, split the figure (Carlini, TESS lab).
- **Every figure earns its place.** Each one supports a claim. Figures made because "that's what you do" should go.
- **Density.** At least one non-textual element (figure, table, box, coloured callout) for roughly every two pages. There shouldn't be several pages in a row without one.
- **Text agrees with the figure.** The body text states what to conclude from the figure, and that conclusion is literally visible in it.

## Caption checks
- **Declarative first sentence stating the takeaway.** "Sparse autoencoder features cluster by syntactic role", not "SAE features across widths 1k–32k". The takeaway should be clear within about 5 seconds of looking at the figure, and the caption should confirm it.
- **Optional second sentence** saying how to read the chart, if the chart type or legend is complex.
- **Stand-alone.** The caption:
  - spells out every abbreviation;
  - names the method, dataset, model and the number of samples or seeds;
  - says what the error bars or shading are (std, SE or CI, and over what);
  - names any statistical test.
- **Quantitative.** Include the headline number: "Our method outperforms Baseline A by 12.3% on Benchmark Z".
- **Label order.** `\label` comes after `\caption`. Figure captions go below the figure.

## Visual design checks (read the image files themselves)
- **Colour means contrast.** Anything drawn in a different colour will be read as a comparison.
  - Use colour only where a contrast is intended.
  - Background or context series go in grey.
  - The key line, bar or point, usually "ours", is highlighted.
- **Consistent colour** for each method across *all* figures in the paper.
- **Colour-blind safe.** Use perceptually uniform palettes such as viridis. Colour shouldn't be the only cue; add line styles or markers. Avoid red/green contrasts and colour meanings that fight intuition.
  - For heatmaps: white at zero; a sequential palette (e.g. "Blues") for data that is only positive; a diverging palette (e.g. "RdBu") when zero is meaningful.
- **Labels:**
  - Axes carry titles and units.
  - Tick labels are horizontal, never rotated.
  - Direct labels beat legends when there are few series.
  - If there is a legend, it describes the contrasts being drawn.
- **Legibility.** Font size in figures is roughly the body text size at print size. Watch for a large image scaled down with `width=` until its text is unreadable.
- **Format.** Plots should be vector (PDF/PGF/SVG). Raster images are for photos only.
- **Honest scales.** No exaggerated zoom without saying so. Log scales are declared. Avoid dual axes. Show variability (error bars, seeds, individual points) rather than bare means.
- **Clutter.** No chartjunk: no gratuitous 3D, heavy gridlines or redundant decimals. At most two font-size levels. Small multiples beat a spaghetti plot.
- **Beauty.** Is it appealing? Is there a consistent visual style across the paper's figures, and does it match the paper's fonts?

## What to do with figure findings
The author edits figures, so image-level problems become REVIEW comments above the figure environment, or report items. Caption text can be edited directly when the change is small and clearly supported.

**Sources:** the author's `notes/visuals.md` and README; TESS lab; International Science Editing; Saloni's guide; Datawrapper; Neel Nanda; Carlini; Gleave; Cochrane; Farquhar.

**Repo notes to read too, if they exist** (paths relative to the paper root; skip any that are missing):
- `notes/visuals.md` (the author's caption and colour guidance)
- `helpers/figures_and_charts.md` (intended purpose of each figure)
- `README.md` → 'Figures and Charts' (the figures test)
- `notes/cheatsheet.md` → 'Figures and Tables'

For fuller summaries of the external sources cited above, see `../sources.md`.
