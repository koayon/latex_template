# Section Guide: Results (and Analysis, Case Studies)

**Why it matters.** Results is where the contributions get *checked*. Its purpose is to justify every claim made in the abstract and intro, not to introduce new ideas. "A paper is not like a sitcom; there should be no big reveal at the end" (Sasha Rush).

## Structural checks
- **Claim coverage.** Every claim from the abstract, intro and contributions list is supported here, or in a clearly referenced appendix. Every experiment here serves one of those claims.
- **Nothing new.** No new methods, datasets or metrics appear here; those belong in Methods and Setup.
- **Order.** The main chart comes first, with a "killer caption" that ideally explains the whole paper. Then the end-to-end (macro) results, then supporting results, then ablations (micro).
  - Organise by claim when the evidence types differ (Neel Nanda).
  - Use a logical order, not a chronological one.
- **Declarative structure** (Mensh & Kording, rule 7). Subsection headers and figure titles are claims: "Filtering removes gradient blow-up", not "Gradient analysis".
  - Each paragraph opens with the question it answers, presents data and logic, and ends with the answer: "we need to show → this is how we show it → we thus know".
- **One experiment per table or chart**, mapped one to one with the experiments (Rush). Aim for at least one chart and one table.
- **What gets reported:**
  - absolute performance;
  - performance relative to baselines and previous methods;
  - performance relative to variants and ablations of the method;
  - sensitivity to key parameters where relevant.
- **Statistics:**
  - error bars on charts and confidence intervals in tables;
  - the number of seeds or samples;
  - no hunting for significance.
  - Complicated statistics are an amber flag: the mean and error bars of the main metric normally suffice.
- **Strong inference.** Experiments are chosen to *separate* hypotheses, and alternatives are explicitly ruled out. Qualitative examples are shown alongside randomly sampled ones, which guards against cherry-picking (Neel Nanda).
- **Text matches plots.** Every sentence describing a figure is literally true of the figure ("double and triple check", Farquhar). Numbers in the text match the tables.
- **Explicit pointers.** The text tells readers where to look ("the orange line", "row 3") and what to conclude, rather than just "see Figure 3".
- **Anticipated questions.** Would a reviewer ask "where is the ablation?", "what about another seed or model?", "what about baseline X?" If they can predict the answer, it should be in the paper (Lipton; Rush: "you don't get credit for what you didn't do").
- **Case studies.** State the hypothesis *before* presenting the evidence, and make it predictive. Separate the evidence that tests it from evidence that is merely "consistent with" it.

## Polishing checks
- Every number in a table is discussed or needed (Cochrane: "No number should appear in a table that is not discussed in the text").
- Consistent significant figures, and no false precision (4.6 ± 0.7, not 4.56783 ± 0.6789).
- Method names match Methods and the figure legends exactly.
- Paragraphs are not bare figure descriptions. Each one interprets what the figure shows.
- See `figures_and_captions.md` and `tables.md` for float-level checks.

**Sources:** the template's comments; Sasha Rush; Mensh & Kording; Neel Nanda; Farquhar; Lipton; Platt; Cochrane; the author's reviewing doc (statistics amber flag).

**Repo notes to read too, if they exist** (paths relative to the paper root; skip any that are missing):
- `notes/cheatsheet.md` → 'Rigorous Supporting Evidence' and 'Common Pitfalls'
- `helpers/strong_inference.md` (competing hypotheses and the experiments meant to separate them)
- `helpers/figures_and_charts.md` (intended purpose of each chart)
- The section's `%` comments in the .tex

For fuller summaries of the external sources cited above, see `../sources.md`.
