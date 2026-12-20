# Section Guide: Tables

Each table should show the results of a single experiment. When it's unclear whether results should be a chart or a table, prefer a chart for additional results.

## Checks
- **booktabs only.** Use `\toprule`, `\midrule` and `\bottomrule`. Flag any of these:
  - vertical rules (`|` in the column spec);
  - `\hline\hline`;
  - boxed cells (Püschel).

  For grouped headers, use `\multicolumn` with `\cmidrule`, and a spacer column instead of vertical lines. Consider `@{}` at the edges and `\arraystretch` of about 1.1–1.3.
- **Alignment.** Text columns are left-aligned. Numeric columns are right- or decimal-aligned (siunitx `S` or `r`), not centred. Every column, including the first, has a header.
- **Precision.** Use consistent, sensible significant figures in each column, and no more precision than the run-to-run variance supports. Report ± std or a CI, and the number of seeds.
- **Units and direction.** Units go in the header or caption. Mark whether higher or lower is better with ↑/↓.
- **Bold and underline.** Bold marks the best result under a rule the caption states. **Check that the bold entry really is the best**: compare the numbers. Flag bolding "ours" when it isn't the best, and bolding differences that fall within noise.
- **Caption.** Goes *above* the table. It is self-contained: what is evaluated, what the metric is, the setup, and what the markers mean.
- **Content:**
  - baselines (naive, prior methods) and ablations or variants of the method;
  - rows sorted meaningfully, e.g. grouped by family, with "ours" last or highlighted;
  - more rows than columns where possible.
- **Referenced and discussed.** The text interprets the table, and doesn't just say "Table 2 shows the results". Numbers quoted in the abstract, intro or conclusion match the table exactly.

**Sources:** Püschel's guide to nice tables; Datawrapper; Cochrane; the template's comments.

**Repo notes to read too, if they exist** (paths relative to the paper root; skip any that are missing):
- `notes/cheatsheet.md` → 'Figures and Tables' and 'LaTeX Best Practices'

For fuller summaries of the external sources cited above, see `../sources.md`.
