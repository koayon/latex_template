# Section Guide: Background / Preliminaries / Problem Setting

**Why it matters.** "Papers are alley-oops." Background is the setup for the slam-dunk of the results. It works as the paper's **import statement** (Sasha Rush): it brings in exactly what the contribution needs in order to "compile" for the reader, and nothing more. It widens the set of readers who can follow the paper. After it, you can assume they know this material (Carlini).

## Structural checks
- **Sufficient but minimal.** It holds every concept, piece of prior work and bit of notation that later sections need, and nothing they don't.
  - If something here is never referenced later, cut it.
  - If a later section has to introduce a concept of its own, that concept probably belongs here.
- **Essential material only.** Include what is *essential, not novel, and likely unfamiliar to the target reader* (Farquhar).
  - Don't explain widely known machinery, such as transformers or supervised learning, unless the paper modifies it.
  - Standard formalism can go in the appendix.
- **Rigorous.** The section should be technical enough to "type-check": definitions are precise and the notation is complete.
- **Owns the core notation.** Methods should introduce no new core notation (Rush). Notation defined here should match the conventions of the field.
- **Problem setting.** Warranted as its own subsection only if the problem itself is new (Foerster, Farquhar).
- **Clearly marks what isn't the paper's own.** The reader should never wonder whether something here is a contribution.
- **Audience-aware.** Check against the target audience in `pre_writing.md`. Experts may need only a quick primer; newcomers need more hand-holding. It shouldn't bore experts or lose newcomers.
- **Placement.** It shouldn't push the method past page 2–3 (Farquhar, Lipton: "quickly arrive at your contribution").

## Polishing checks
- Every symbol is defined once, before its first use, and never overloaded. Notation used fewer than about three times probably doesn't need a symbol (Terry Tao).
- Display equations are punctuated as part of the sentence.
- Where an informal version exists, it comes before the formal definition: intuition first.
- Figures that explain the prior method are clear, and use the same notation as the text.
- Citations are placed where each idea is introduced.

**Sources:** the template's comments; Sasha Rush; Farquhar; Foerster; Carlini; Terry Tao (notation); Lipton.

**Repo notes to read too, if they exist** (paths relative to the paper root; skip any that are missing):
- `notes/cheatsheet.md` → 'Background'
- `notes/theory_papers.md` (for theory-heavy papers)
- The section's `%` comments in the .tex

For fuller summaries of the external sources cited above, see `../sources.md`.
