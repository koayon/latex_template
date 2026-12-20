# Sources Digest

These are condensed summaries of the writing and reviewing advice the review skills draw on. Each entry keeps the most actionable points, the ones a reviewer can check. Tags show which pyramid layer a point serves.

Before these, read the author's own notes if the repo has them:
- `notes/reviewing_doc.md` and `assets/reviewing_pyramid.png`: the primary framework.
- `notes/cheatsheet.md`: a synthesis of Nanda, Perez, Foerster and Steinhardt.
- `notes/abstract.md`, `notes/intro.md`, `notes/visuals.md`, `notes/parts_of_paper.md`, `notes/writing_slow_process.md`.
- `notes/paper_structure.png` and `notes/10_rules.png`: Mensh & Kording.
- `notes/sasha_rush_structure.png`: the page map.
- `README.md`: general writing advice, reader experience, the figures test.

## Contents
- [Reviewing and critique](#reviewing-and-critique)
- [Paper structure and story](#paper-structure-and-story)
- [Soundness and evidence](#soundness-and-evidence)
- [Prose and clarity](#prose-and-clarity)
- [Notation, LaTeX and citations](#notation-latex-and-citations)
- [Figures and tables](#figures-and-tables)

---

## Reviewing and critique

**Author's reviewing guide** (`notes/reviewing_doc.md`) [all layers]
- Review bottom-up through the pyramid. Structural reviews come first (thesis, contributions, story, structure, soundness), then polishing (clarity, beauty). "Polishing a paper before fixing the structure is like painting a house built on sand."
- Structural feedback should be *candid, high-leverage, inspiring*. Polishing feedback should be *candid, concrete, specific, critical*. For polish, read aloud and emphasise the title, abstract, visuals and intro.
- Every claim needs empirical, theoretical or literature support. For empirical claims, work out the kind (frequency, association or causal) and then check validity.
- Complicated statistics are an amber flag; the mean plus error bars usually suffices.
- If notation feels complex, the underlying ideas are usually confused.
- At least one non-textual component for every two pages.
- Feedback comes in three types: deep suggestions, writing suggestions, and raw reactions. Report the first reaction, and flag any sentence you had to read twice.
- Ask the reader for their one-line understanding of the paper and compare it with the intended thesis.
- If a reviewer had to look up a concept, the paper should explain it.

**Author's handbook: PR Style and Deep Reading tabs** [structure, soundness]
- Design first, details after. If you are suggesting a large change, detail comments are wasted.
- If you don't understand something, ask. Clarifications made in discussion must end up in the text.
- A hard-to-name concept signals over-complexity.
- Label comments with a severity (e.g. Nit, Optional) and suggest concrete edits.
- One point per unit.
- Deep reading method:
  - After the abstract, write down the core claim, the expected supporting claims, the alternative hypotheses and the controls needed.
  - Check whether necessity (ablate → effect gone) and sufficiency (insert → effect appears) are shown.
  - At the end, list which alternatives the paper ruled out and which it didn't.
- "Unclear writing is a sign of unclear thinking." Watch for the *adjacent result*: an experiment that supports a neighbouring claim rather than the thesis.

**Nathan Lambert, "How to review a paper"** [process]
- Read the whole paper before commenting.
- Colour-code: praise, content questions, grammar.
- If about half a page has no margin notes, you didn't read closely enough.
- Say what would change your verdict. Number comments by section.
- Asking for clarification is a legitimate output.

**Cremieux, "Brief notes on scientific critique"** [soundness, reviewer self-check]
- Before raising a critique, check that it is:
  - *correct*: search the paper first;
  - *meaningful*: quantify the impact;
  - *relevant*: aimed at the main claims;
  - *charitable*.
- Avoid rote criticism: "small sample" (small for what?), a bare "correlation ≠ causation", dismissal by affiliation.
- Red flags:
  - conclusions that contradict the paper's own figures;
  - citations that don't support the claim;
  - results clustered just past significance thresholds;
  - interactions that are discussed but never tested.

**Zvi, "Just say the thing"** [clarity]
- Ask "What are you trying to say here? Okay, just write that."
- The central point should be "easy to find and difficult to miss". The real point is often buried under justification and apparatus.

**Looking Glass World, "Collaborating and knowing"** [soundness]
- Steelman test: could the belief survive an ideal adversarial challenge?
- Form independent judgements before discussion, so reviewers should work in parallel without seeing each other's notes.
- Treat review as a positive-sum appraisal.

**Rocktäschel & Foerster, "How to ML Rebuttal"** [soundness]
- The common reviewer asks are more seeds, missing ablations, and more qualitative analysis.
- Issue colours: red = extra experiments, orange = writing change, blue = clarification, green = praise.
- Use the paper's own notation consistently.

**Matt Might, peer-review rebuttals** [soundness]
- Most objections come from poor presentation.
- Pre-empt "prior work already does X" by stating the exact difference.
- Pre-empt "this is trivial" by arguing it is "simple once seen, not trivial".

**Neel Nanda, rebuttals shortform** [clarity]
- Group reviewer complaints into misunderstanding, disagreement, presentation and technical.
- A misunderstanding usually signals a clarity problem in the text.

---

## Paper structure and story

**Sasha Rush, "How to Write an Okay Research Paper"** (the slides are now offline; this is from the Fries/Stanford adaptation) [structure]
- "Solid" means structure, coherence and clarity. "Great" adds creativity and rhetoric.
- Each section has a job: Intro, Related Work, Background, Methods, Setup, Results, Analysis, Conclusion.
- **Page map:** sketch what goes on each page and draw arrows between dependent sections. Red flag: Methods keeps growing.
- Intro: "define the minimal area of contribution you can defend". Use a pull figure as a visual abstract.
- Background is the "import statement". Import only what you use. Don't over-"math up" the paper.
- Methods introduce no new core notation.
- Setup is metrics, data, baselines.
- Results: map experiments 1:1 to figures and tables. Macro results before micro. "No big reveal at the end."
- Analysis: "Where is the ablation study?" and "You don't get credit for what you didn't do."
- Related work: organise it by about three facets. Don't write "book-keeping" lists.
- Common mistakes: telling instead of showing; following the order of discovery; inconsistent terminology.

**Simon Peyton Jones, "How to Write a Great Research Paper"** [thesis, contributions, story]
- One "ping": one clear, sharp idea. "Make certain the reader is in no doubt what the idea is."
- Narrative: problem → interesting → unsolved → my idea → it works → comparison with others.
- Intro is one page: describe the problem with an **example**, state the contributions, "and that is all". "Molehills not mountains."
- Write the contributions list first. Each contribution must be **refutable**, with forward references.
- Check each claim in the intro, identify its evidence and forward-reference it.
- No "rest of paper is structured as…" paragraph. Related work goes late.
- Intuition before details. Examples before the general case. Don't recount the journey. Use active voice.

**Mensh & Kording, "Ten simple rules for structuring papers"** (see `notes/10_rules.png` and `notes/paper_structure.png`) [all structural layers]
1. One central contribution, conveyed in the title.
2. Write for naive readers: minimise jargon and loose threads.
3. Context-Content-Conclusion at every scale. This prevents "why was I told that?" and "so what?".
4. No zig-zag: each subject lives in one place. Use parallelism. No synonyms.
5. The abstract goes broad → narrow → broad. Don't present results before the reader is ready.
6. The intro narrows progressively: field gap → subfield gap → the specific gap.
7. Results are a sequence of declarative statements that become subsection headers and figure titles. Each paragraph runs question → data and logic → answer.
8. Discussion: summarise, then weigh strengths and weaknesses against the literature, then the future.
9. Spend your time on the title, abstract, figures and outline.
10. Iterate the story with test readers.

Signs a rule is broken:
- readers can't give a one-sentence summary;
- readers ask why something matters;
- readers stumble on a small section;
- readers disagree with the conclusion;
- readers are left with unanswered criticisms.

**Jacob Steinhardt, "Advice for authors"** [story, clarity]
- Abstract: a universally agreed statement → a surprising insight built on it → the contribution.
- Cut "much recent interest" and "increasingly important". Explain *why* rather than asserting it.
- Don't be falsely modest. "Don't make the reader wait for the payoff."
- Be precise: "accuracy", not "performance". Use the same phrase for a repeated concept.
- No more than about 3 theorems. Re-introduce variables after a gap.

**Zachary Lipton, "Heuristics for technical writing"** [story, soundness, clarity]
- The abstract is a 2-minute spotlight talk. "Don't tease": give concrete numbers.
- "The first sentence is the most precious real estate." Delete sentences that could open any ML paper.
- Say what the method does, not what it doesn't do.
- Hierarchy: paragraphs of at least 3 sentences, no orphan subsections, balanced siblings.
- "Quickly arrive at your contribution."
- Avoid "hostages to fortune": no sentence should be something a qualified reader could disagree with in isolation. Prefer "many" to "most". Label opinions.
- Cut intensifiers. Every action needs an agent. Cite generously, where each idea is used.

**Jakob Foerster, "How to ML Paper"** [structure, soundness, clarity]
- Abstract and intro follow X, Y, Z, 1: what we're trying to do and why it matters; why it's hard; how we solve it; how we verify it.
- Related work = "academic siblings". Compare and contrast. If a related method applies to your setting, compare against it in experiments; if not, say why.
- Background = "academic ancestors", plus a Problem Setting if the problem is novel.
- Keep an outline with one line per paragraph, as a `%TL;DR` comment above each paragraph.
- "Never blur the lines between what had been done before and what you did."
- Style: no passive voice, no future tense, no synonyms for work-specific terms. "Adjectives are red flags." Cite any claim not supported by your own experiments.

**Neel Nanda, "Highly opinionated advice on how to write ML papers"** [thesis, soundness, clarity]
- The narrative is 1–3 specific concrete claims building to a useful takeaway. Compress the paper to bullet claims before drafting.
- Match the strength of each claim to its evidence. Separate pre-specified from post-hoc analysis.
- Red-team: "assume you've made mistakes". Tune baselines as hard as your method. Ablate one component at a time. Use qualitatively different kinds of evidence. Show random examples alongside curated ones.
- Abstract for a cold reader: understandable "without googling".
- The intro is self-contained: "don't worry about spoiling the paper".
- The main failure is the illusion of transparency. Readers take away only a few sentences.
- Spend comparable effort on the abstract, the intro, the figures, and everything else combined.

**Sebastian Farquhar, "How to write ML papers"** [structure]
- Abstract of about 5 sentences: achievement, why it's hard and important, a method teaser, 1–2 sentences of evidence.
- Intro of about 1 page (rarely 1.5): achievement, approach and how it differs, the kind of evidence, then 2–4 contributions. No "the field is a big deal" opening, no future work.
- Figure 1 at the top right of page 1, or the top of page 2.
- Background: only what is "essential, not novel, and likely unfamiliar".
- Methods start by page 2; "virtually never acceptable after page 3".
- Results: signpost the insight, point explicitly at what to look at, and "double and triple check" that the text matches the plot.
- Related work is organised by methodology. Limitations are candid.
- "The stylistic fluff *is* signalling."

**Nicholas Carlini, "How to win a best paper award"** [thesis, soundness]
- Single focus, expressed "in as few words as possible". If the paper is hard to title, it probably does too much.
- The paper should sit at a local optimum: no obvious improvement the authors missed. Address the expected critiques.
- Show, don't assert.
- Each figure has a one-sentence takeaway; if it can't, split it.
- The conclusion is not a past-tense abstract. It answers "so what?".
- Read the paper aloud to catch garden-path sentences.

**Terry Tao, "Use the introduction to sell the key points"** [contributions]
- The intro states merits, novelty and consequences "clearly and prominently", and names the new difficulty overcome.
- It states the main results, informally if needed. Don't bury key points in footnotes or remarks.

**Jennifer Widom, "Tips for writing technical papers"** [structure, clarity]
- Intro: five questions, then a bulleted list of contributions with section pointers. The contribution is clear by page 3.
- Tell the story of the results, not of the process. Explain top-down.
- Define terms and notation before use, and only once. Avoid a nonreferential "this".
- Don't write "etc." or "for various reasons".
- The appendix holds nothing needed for the contributions. The conclusion doesn't repeat the abstract.

**Karpathy, "A survival guide to a PhD" (writing section)** [structure, clarity]
- One central contribution: "a paper is not a random collection of experiments."
- Each paragraph is organised around one point, stated in its first sentence.
- Avoid laundry lists. Use strong verbs ("propose", "develop") over weak ones ("study", "investigate").

**Alex Loftus, paper template** [structure]
- Abstract: first sentence agreed by all, second sentence surprising. Little background.
- Intro: each paragraph opens with its point. Include a pull figure. "If the point is A → B, then say that."
- Experiments compare against naive approaches, previous approaches and your own variants.
- The appendix contains nothing necessary to understand the paper.

---

## Soundness and evidence

**Sean Trott, "Evaluating empirical claims"** [soundness]
- Claim types:
  - *frequency*: rate or degree;
  - *association*: direction and strength of a relationship;
  - *causal*: one variable responsible for changing another.
- The validity that matters most per type: frequency → external, association → statistical, causal → internal. Construct validity always matters.
- **Construct:** does the measure capture the concept? Is it operationalised, reliable, and does it agree with alternative measures?
- **External:** do the samples tested (models, datasets, prompts) cover the claimed population?
- **Statistical:** are assumptions met, power adequate, samples independent, multiple comparisons handled?
- **Internal:** temporal precedence, association, and elimination of confounds. Intervention is the gold standard.
- In mechanistic interpretability, claims are mostly causal, so construct and internal validity matter most. Pair toy-model claims with tests on frontier models for external validity.

**Platt, "Strong inference"** [soundness]
- Devise alternative hypotheses. Devise crucial experiments that exclude them. Get clean results. Recycle.
- "What experiment could disprove your hypothesis?" "Any conclusion that is not an exclusion is insecure."
- Use multiple working hypotheses rather than a "ruling theory". Be problem-oriented, not method-oriented.

---

## Prose and clarity

**John Cochrane, "Writing tips for PhD students"** [clarity]
- Use "newspaper" order, not "joke" order. No throat-clearing opening, no roadmap paragraph.
- "Say what you find, not what you look for."
- Previews and recalls ("as we will see", "recall that") signal poor organisation. "In other words" signals trouble.
- Use the active voice. Delete everything before the "that" in "It should be noted that". "It is easy to show" means it isn't.
- Clothe the naked "this". No self-praising adjectives. Use plain words ("use", not "utilize").
- Hyphenate only compound modifiers placed before a noun. Give symbols names, and remind the reader of them. Keep tense consistent.
- Don't put parentheticals in footnotes; if it matters, put it in the text.
- No number in a table goes undiscussed. Use sensible significant figures.

**Michael Nielsen, "Notes on writing"** [clarity, beauty]
- Have a single, sharp, overriding purpose. Cut "very" and "quite".
- Don't announce that something is interesting; make it interesting. Start as late as possible.
- Given two passages with the same meaning, the shorter is usually better. Do you truly believe each sentence?

**Paul Graham, "Putting ideas into words"** [clarity]
- The first words you choose are usually wrong. Read as a stranger would.
- Add a qualification when a reader needs it. Trouble with the words often exposes a gap in the idea.

**Holden Karnofsky, "Learning by writing"** [soundness]
- State the claim boldly, then take on the strongest counterarguments, not the weak ones.
- Ask "is this a key point?" to cut tangents.

**Dynomight, "Writing advice"** [clarity, beauty]
- Your brain lies about how good a draft is. "Circle the good parts."
- Run the CRIBS test: confusing, repetitive, interesting, boring, shorten. If you had to cut 25%, what goes?
- Heavy hedging is "dishonest and unhelpful". Heavy formatting can hide weak prose.
- A section that won't write smoothly usually has an idea problem.

**"You get about five words"** [thesis]
- At scale, readers keep about five words. Make sure they are the right five, and repeat the key phrase consistently.

**Terry Tao, "On writing"** [clarity, beauty]
- Use English connectives to show how each step fits the logic. Write "to communicate and inform, not to impress".
- "Wherever you meet with a passage which you think is particularly fine, strike it out."
- Label opinions clearly.

---

## Notation, LaTeX and citations

**Terry Tao, "Use good notation"** [clarity]
- Notation emphasises the important parameters. Global notation goes up front, local notation where it is used.
- Match the literature's conventions. Avoid cute notation.
- **Three-use rule:** only introduce notation used three or more times.
- Never use ambiguous division. Define notation as macros.

**Adam Gleave, "Writing beautifully in LaTeX"** [beauty]
- DRY macros, and zero warnings.
- Punctuate display maths as text. Use `\emph`, not `\textit`.
- Write `e.g.\ ` and `i.e.\ `, and `\@.` after a sentence-final capital. Use ``` ``quotes'' ```.
- Vector figures, in the paper's font, saved at their final size.
- Use `\citep` vs `\citet` correctly; write `\citep[see][]{x}`; tie citations with `~`.
- In the bibliography: brace acronyms in titles and use consistent entry types.

**Amy Tabb, LaTeX maths and submission checklist** [beauty, clarity]
- `\DeclareMathOperator*{\argmin}`, a `\norm` macro, `\input` over `\include`.
- Define every variable before use and never reuse a letter. Define each acronym on first use.
- Cite published versions over preprints. Replace "better" with numbers.
- Number display equations. Use the current style file, and check anonymisation.

---

## Figures and tables

**Author's `notes/visuals.md`** [clarity, beauty]
- Colour means contrast. Grey the background series. Always include a legend for the contrasts.
- A caption opens with a declarative takeaway sentence. Optionally, add a how-to-read sentence. Spell out abbreviations. Give the method and the numbers.
- From the main figures and captions alone, a reader should be able to reconstruct the story.

**TESS lab, "Communicate your science with great figures"** [clarity]
- Each figure communicates a single, well-defined result. The caption opens with what it shows.
- The caption is self-contained, with n and the statistics. Show the data, not only means.
- Legible at 100% size. Use colour-blind-safe palettes.

**International Science Editing, "How to write a figure caption"** [clarity]
- A declarative title, enough method to stand alone, and the statistics.
- One question per figure.

**Saloni's guide to data visualisation** [clarity, beauty]
- Choose the chart to answer a precise question. Keep text horizontal. Label directly.
- Avoid misleading axis zoom. Colours should match familiar meanings.
- Use small multiples. Show CIs and n.

**Datawrapper, "Dos and don'ts"** [beauty]
- Label directly and put units in the labels. Don't rotate axis labels. Use at most two font sizes.
- Use fewer colours, highlighting one or a few categories and greying the rest.
- Round the numbers in tables. Avoid dual axes.

**Markus Püschel, "Small guide to making nice tables"** [beauty]
- No vertical lines and no boxes. Three horizontal rules (booktabs). No double rules.
- Add row spacing. Align left if in doubt. Put the title above the table.
