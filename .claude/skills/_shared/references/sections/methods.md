# Section Guide: Methods and Experimental Setup

**Why it matters.** For readers who want to build on the work, Methods and Experimental Setup are the most important sections after the code. The test is: "If I had to do this again from scratch, what would I need to know?" An engaged reader should be able to *reproduce the paper without friction*, using this section plus the appendix.

## Structural checks: Methods
- **What and why, in the Background's formalism.** Describe what the method does and why each design choice is reasonable for the claims (Foerster, Neel Nanda). Say what it *does*, not what it doesn't ("unlike prior work, we don't…") (Lipton).
- **Intuition before details.** "Once your reader has the intuition, she can follow the details (but not vice versa)" (Simon Peyton Jones). Give a concrete example before the general case.
- **Modular.** Present each component as its own subsection, following a parallel internal template, e.g. motivation, then definition, then what it fixes. End with an algorithm or pseudocode where possible.
- **No new core notation** beyond the Background (Sasha Rush). When a variable hasn't appeared for a while, remind the reader what it is ("the sample space X", not just "X").
- **Everything here is tested in Results.** "If you're not testing it, cut it." Each component should have an ablation.
- **Standalone for experts.** An expert who trusts the experiments could read only this section and know what the authors do and why (Farquhar).
- **Starts early.** Methods should start by page 2–3 (Farquhar). Red flag: Methods that keep growing, or boilerplate that could move to the appendix.
- **Final choices only.** State the choices made. Comparisons of alternatives belong in the appendix or the ablations.

## Structural checks: Experimental setup
- **Metrics, data, baselines** (Sasha Rush's recipe):
  - The metrics are defined, with their direction (higher or lower is better), and they measure the construct the paper cares about (construct validity).
  - The evaluation data is described, and it is separate from the data used for development and tuning, which addresses overfitting.
  - The baselines include the naive baseline, the previous state of the art, and every applicable method from Related Work. If a plausible baseline is left out, the paper says why (Foerster).
  - The baselines are tuned seriously (Neel Nanda).
- **Reproducibility.** Models, hyperparameters, seeds, compute and cost are given, or pointed to in the appendix.
- **Predictable results.** From the setup, a reader should be able to guess exactly which experiments Results will show.

## Polishing checks
- Plain, fluff-free description: "Just write what you did: clearly, with no fluff."
- Consistent names for each component everywhere: in headings, in figures and in Results.
- Equations are punctuated; every symbol is defined; operators are declared properly.
- A method figure, if present, labels its parts with the same names as the text.
- Pointers to the appendix are specific ("Appendix E.2", not "the appendix").

**Sources:** the template's comments; Sasha Rush; Foerster; Farquhar; Simon Peyton Jones; Lipton; Neel Nanda.

**Repo notes to read too, if they exist** (paths relative to the paper root; skip any that are missing):
- `notes/cheatsheet.md` → 'Methods and Results'
- `notes/dataset_benchmarks_papers.md` (if this is a datasets/benchmarks paper)
- `helpers/related_work.md` (intended baselines)
- The section's `%` comments in the .tex

For fuller summaries of the external sources cited above, see `../sources.md`.
