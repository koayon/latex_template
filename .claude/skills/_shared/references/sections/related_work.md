# Section Guide: Related Work

**Why it matters.** Two questions organise this section: *which work are we contrasting with, and why are we different?* Ironically, it is the best place to show the method's novelty. It also motivates the choice of baselines.

## Structural checks
- **Compare and contrast, don't just describe.** "Just describing what another paper is doing is not enough" (Foerster). Each paper, or group of papers, should say how the approach differs in assumptions or method.
- **Applicable methods become baselines.** If a related method applies to the paper's setting, it should appear in the experiments. If it doesn't apply, the paper should say why (Foerster).
- **Organised by theme or methodology**, not paper by paper. Aim for about three facets of the work (Sasha Rush). Write "Prior work assumes X; we use Y because…", not "Smith did A. Jones did B." (Farquhar). A "book-keeping" list of papers is a red flag.
- **Placement.** Near the end is usually best, because early on it "gets between the reader and your idea" (Simon Peyton Jones). The exception is when it's needed to motivate the problem, and then that part belongs in the intro or background.
- **Concurrent work** is acknowledged fairly.
- **Coverage.** It covers the main lines of work, including recent ones; citing a review paper helps. Check against `helpers/related_work.md`: are the planned categories and papers present?
- **Generous and fair.** "Credit is not like money." Don't misrepresent competitors (Simon Peyton Jones, Lipton). The novelty should come from the contrast, not from belittling others.

## Polishing checks
- Notation is translated into the paper's own notation.
- The right citation command is used (`\citet` when the authors are the subject of the sentence, `\citep` otherwise). No "[3] shows".
- Each paragraph opens with the theme and closes with how this paper differs.
- Citations to papers that have since been published point to the published version, not the arXiv preprint.
- Citations also appear throughout the body, where each idea is used, not only in this section (Lipton).

**Sources:** the template's comments; Foerster; Farquhar; Sasha Rush; Simon Peyton Jones; Lipton.

**Repo notes to read too, if they exist** (paths relative to the paper root; skip any that are missing):
- `helpers/related_work.md` (planned categories and papers)
- `notes/cheatsheet.md` → 'Related Work'
- The section's `%` comments in the .tex

For fuller summaries of the external sources cited above, see `../sources.md`.
