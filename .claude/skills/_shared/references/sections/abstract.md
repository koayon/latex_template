# Section Guide: Abstract (and Title)

**Why it matters.** Most people who meet the paper (90% or more) read only the abstract. For many more it decides whether they read on. The abstract is also what conference systems use to match reviewers, and what search engines and LLMs index.

It has three jobs:
1. **Get the paper in front of readers.** It should contain the exact keywords the audience searches for.
2. **Put the main message in their heads**, since for most readers the abstract is all they'll see.
3. **Make the right readers want the details.**

Improvements here pay off more than anywhere else. Authors should spend roughly a quarter of their writing time on the title and abstract.

## Title
- Conveys the one central contribution (Mensh & Kording, rule 1). It should be "clear, snappy and informative".
- SEO-friendly: includes the terms people would type when vaguely looking for this work.
- Accurate, not clickbait. If the title was hard to write, the paper may be doing too much (Carlini).
- Consistent with the abstract's framing and the method's name.

## Structural checks

**The five moves** (reviewing doc; Koopman), roughly one sentence each:
1. **Context.** Situates the reader in the right sub-field. The first sentence is *something every reader agrees with* (Steinhardt, and the template's own guidance). It should not be a sentence that could open any ML paper (Lipton).
2. **Problem.** The gap, and why it matters. The second move is *something many readers would find surprising, but which follows from the first* (Steinhardt). It is an explicit "however…" gap sentence (Nature).
3. **Solution / approach.** "Here we…" plus the key idea, with the extent of the work (how many models, datasets, settings).
4. **Evidence.** At least one concrete number *with a named baseline or benchmark* ("71% vs 52% for the strongest baseline"). Vague intensifiers such as "significant" or "substantially" with no number count as "teasing" (Lipton, Koopman).
5. **Implications.** Why it matters, including to readers outside the sub-field, and how general the result is.

**Ordering: broad → narrow → broad** (Mensh & Kording, rule 5). The most common mistake is "talking about results before the reader is ready": presenting the solution before the gap is felt. The results should "fill the gap like a key fits its lock".

**Other structural checks:**
- **Nature template, for comparison:**
  - 1–2 sentences for any scientist;
  - 2–3 sentences of background;
  - 1 sentence of general problem;
  - 1 sentence of "here we show";
  - 2–3 sentences comparing with prior belief;
  - 1–2 sentences of general context;
  - optionally, a broader perspective.
- **Consistent with the rest of the paper.** Same thesis, same terms and same headline number as the intro, Figure 1 and conclusion. Every claim in the abstract maps to a result in the body.
- **Honest scope.** Claims of generality don't exceed what was tested. Major limitations are hinted at (Koopman).
- **Elevator-pitch test.** After reading only the abstract, can a reader give the elevator pitch? If not, the abstract is failing (Mensh & Kording, Table 1).

## Polishing checks
- **Self-contained:**
  - no undefined acronyms or notation;
  - no citations (save them for the body);
  - no references to sections or figures;
  - no terms that are only defined later.

  Name the method *and* gloss what it is.
- **Length:** about 150–250 words, or the venue limit. Farquhar argues for about 5 sentences; Nature allows about 190–300 words. Little background.
- **Not reused word for word** in the intro or conclusion (Widom).
- **Specific verbs:** "we introduce / show / prove / find", not "we study / investigate / explore" (Karpathy).
- **No hedging stacks** ("may potentially help to"). State the finding.
- **Keywords the audience will search for** appear verbatim (Koopman: think of about six search phrases).
- **Engaging:** does the first sentence make a busy reader want the second?

## Useful author exercises (mention them in the report when the abstract is weak)
- Rewrite the abstract from memory. Have a co-author write one without looking at the paper. Ask an LLM to write one from the paper. Take the best parts of each.
- Compare an abstract in the Nature style with a Farquhar-style short one.

**Sources:** the author's `notes/abstract.md`; Koopman; the Nature summary paragraph; Neel Nanda; Farquhar; Steinhardt; Lipton; Mensh & Kording; Carlini.

**Repo notes to read too, if they exist** (paths relative to the paper root; skip any that are missing):
- `notes/abstract.md` (the author's abstract process and guides)
- `notes/parts_of_paper.md` (who reads which parts)
- `notes/cheatsheet.md` → 'Abstract'
- `notes/paper_structure.png` (Mensh & Kording: context/content/conclusion at each scale)
- The abstract's own `%` comments in the .tex

For fuller summaries of the external sources cited above, see `../sources.md`.
