# Section Guide: Discussion and Limitations

**Why it matters.** Researchers who might build on the work read the Discussion closely. It is the only place where speculation is acceptable. It is also where the paper pre-empts criticism. Mensh & Kording: if readers "are left with unanswered criticisms or questions", the Discussion has failed.

## Structural checks
- **Shape** (Mensh & Kording, rule 8):
  1. The opening summarises what was found and how it fills the gap.
  2. Middle paragraphs each take one limitation or strength and weigh it against the literature. They explain away anything that seems to conflict with the results, and say why this setting differs.
  3. The closing says how the field is better off, or what it can now do.
- **Speculation is labelled.** Hypotheses about *why* the results look as they do are welcome, but they must read as hypotheses. Don't introduce lots of new ideas here.
- **Limitations are candid and real:**
  - They state what the paper is **not** claiming, and which assumptions may not transfer (Neel Nanda).
  - They are the actual weaknesses, not safe decoys.
  - They are candid even when the intro is "boosterish" (Farquhar).
  - "We ran out of compute" is a legitimate reason not to run an experiment. "We didn't think of it" or "we ran out of time" is not.
- **Use cases and implications.** Who should change what they do because of this paper? Check against the intended behaviour change in `pre_writing.md`.
- **Qualitative and phenomenological analysis** can live here.
- **No new results** that should have been in Results.

## Polishing checks
- Hedges are calibrated. Keep the hedges on genuine speculation and remove the reflexive ones elsewhere.
- Limitations are specific ("single-token readouts only") rather than generic ("more work is needed").
- Each limitation says how it could be addressed.

**Sources:** the template's comments; Mensh & Kording; Neel Nanda; Farquhar; Lipton.

**Repo notes to read too, if they exist** (paths relative to the paper root; skip any that are missing):
- `notes/cheatsheet.md` → 'Discussion/Conclusion'
- `notes/rebuttals.md` (objections reviewers typically raise; pre-empt them here)
- The section's `%` comments in the .tex

For fuller summaries of the external sources cited above, see `../sources.md`.
