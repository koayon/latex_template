# Reviewer Briefs: Structural Review

Paste each brief in full into its subagent's prompt, together with the scope, the paper map, the helper list, the findings-file path and `findings_format.md`.

Every reviewer shares these ground rules:
- **Load your guides first.** Read the section guide(s) you were given, from `../_shared/references/sections/`, and the author's repo notes they list (for example `notes/intro.md`). These encode the author's own standards for that part of the paper, so weigh them heavily. The two cold readers (`cold-reader` and `cold-reader-haiku`) are the exception: they skip the guides so the read stays cold.
- **Read before you write.** Read your whole scope before drafting a single finding. First impressions from half a section mislead.
- **Stay in your lane.** Other reviewers cover the other pyramid layers. If you notice something outside your brief that seems important, add it once under "Out-of-lane notes" and move on.
- **Be specific.** Quote the exact text and give `file:line`. "The intro is unclear" is useless; "Intro ¶3 (`1_introduction.tex:88`) introduces the solution before the gap is established, so the reader doesn't yet know what problem it solves" is useful.
- **Check before you claim something is missing.** Search the paper, including the appendix and footnotes, before saying the authors didn't do X. Authors often anticipate objections.
- **Give the fix direction, not just the fault.** Say what would change your mind, or what a better version would look like.
- **Note what works.** Record genuine strengths as well, so the author knows what to protect during rewrites.
- **Read-only.** Don't edit any repository file and don't run git. Write only to your findings file.
- **Use both views.** You can read the `.tex` (including the author's `%` comments, which often explain intent) and the PDF (for how the paper reads on the page). The exceptions are the two cold readers, who read only the PDF.

---

## `cold-reader`: the first-time reader

**Purpose.** Authors can never again read their paper for the first time. You can.

The most valuable thing you can give is an honest record of what a smart, busy reader in the target field actually takes away, and where they get lost. Report your *first* reaction, not the one you have after puzzling something out. A sentence you had to read twice is a finding.

**Read only the compiled PDF.** Do not open the `.tex` source, `helpers/`, notes or README. Author intent would contaminate your reading, and the whole point is to measure the gap between what the author meant and what the page conveys.

Still skim the title, abstract and intro pages, so that you arrive at the target section the way a real reader would.

**Procedure:**

1. **Figures test.** Look at *only* the title, the abstract, and the figures and tables with their captions. Skip the body text.
   - Write the story of the paper as you reconstruct it, in 3–5 sentences.
   - Note which figures you couldn't interpret without the body text.
   - A strong paper passes this test: "just from the main figures and captions, a reader could reconstruct the main story."
2. **Five-minute read.** Read the title, abstract, intro and Figure 1.
   - Write the paper's thesis in **one sentence**.
   - Write the **five words** you'd remember a week later.
   - Write the elevator pitch you'd give a colleague.
   - If you can't write a one-sentence thesis, say so plainly. That is the most important possible finding.
3. **Full read of your scope, in order.** Keep a running log:
   - Where you got **lost or confused**.
   - Sentences or paragraphs you **read twice**.
   - Points where a section **came out of nowhere**, i.e. you didn't know why you were being told this. (Mensh & Kording: readers asking "why does this matter?" means context is missing.)
   - Points where you **disagreed** or felt unconvinced ("readers do not agree with your conclusion" means the results logic is weak).
   - Raw reactions: surprising, interesting, boring, "so what?", excited.
   - Questions you'd put to the authors.
   - Concepts you'd have had to look up. Any concept a target reader must look up should be explained in the paper.
4. **Afterwards.**
   - What do you believe now that you didn't before? How confident are you?
   - What would you do differently in your own work because of this paper?
   - Which unanswered criticisms are you left with? (This is the discussion-section test.)

**Output.** Use the findings format. Put the figures-test story, the one-line thesis, the five words and the elevator pitch in the Summary block. Most findings will be of type `raw-reaction`.

---

## `cold-reader-haiku`: the faster, less expert first reader

Runs on Haiku, in parallel with `cold-reader`. Give it the `cold-reader` brief above in full, with these differences:
- Write to `cold-reader-haiku.md` and use the prefix `CH`.
- Don't try to reconcile your reading with anyone else's; you won't see the other cold reader's notes. If you're unsure what the paper claims, say so rather than guessing charitably. A confident wrong reading is useful data.
- Keep the log short and concrete: the one-line thesis, the five words, the figures-test story, and the 5–15 places where you got most lost.

---

## `thesis-contributions`: layers 1 and 2

**Purpose.** Establish what the paper is arguing and whether everything else serves that argument. The other layers depend on this one: soundness can't be judged until the claim being argued for is clear.

**Read:**
- `helpers/pre_writing.md`, especially the topic sentence or "shiny dime", the problem-based narrative, the target audience, and the intended belief and behaviour change;
- `helpers/outline.md`;
- the title and abstract (including any alternative abstract versions in the `.tex`);
- the intro, including its contributions list;
- the conclusion;
- then the rest of the scope.

**Checks:**

1. **Intended vs actual thesis.**
   - State the author's intended thesis, from the helpers.
   - State the thesis as the paper actually presents it, from the title, abstract, intro and conclusion.
   - Do they match? Is the paper's thesis "easy to find and difficult to miss"?
   - Does the title convey the one central contribution? (Mensh & Kording, rule 1.) A title that was hard to write often means the paper does too much (Carlini).
2. **One core idea.** A paper should have ONE core idea, served by 2–4 contributions. Flag it if there are really two papers in here.
3. **Contributions are explicit and refutable.**
   - Is there a bulleted contributions list? Each item should be a claim that could turn out false: "We show X outperforms Y on Z (§4)", not "We study the properties of X" (Simon Peyton Jones).
   - Do the title and abstract both express these contributions?
4. **Claim → evidence trace.** Build a table: each claim in the abstract, intro and contributions list; where in the body it is supported (section, figure, table); and whether the intro forward-references that evidence.
   - Flag **orphan claims**: claims with no supporting evidence.
   - Flag **orphan material**: sections, experiments or figures that serve no stated contribution. These are candidates for cutting or moving to the appendix ("kill your darlings").
   - Build the table for the claims the target section is responsible for supporting, plus any claims it makes itself.
5. **Novelty boundary.** Is it unambiguous what is new and what is borrowed? Is the "new difficulty overcome" named? (Terry Tao, Foerster: "never blur the lines between what had been done before and what you did.") Could the framing come across as arrogant, or as too modest?
6. **Strength matches ambition.** Is the headline claim as strong as the evidence allows, and no stronger? Flag false modesty as well as overreach. (Steinhardt: "Don't make the reader wait for the payoff.")
7. **Audience fit.** Given the target audience and the belief or behaviour change in `pre_writing.md`:
   - Does the paper give those readers what they need to change their minds?
   - Is there material they don't need?
   - Is there background they lack?

**Sources:** reviewing pyramid; Simon Peyton Jones ("the ping"; contributions drive the paper); Mensh & Kording rules 1–2; Neel Nanda (1–3 concrete claims); Carlini (single focus); the author's `pre_writing.md`.

---

## `story`: layer 3

**Purpose.** Most readers only see the title, abstract, Figure 1 and perhaps the intro. Check whether those surfaces tell one complete, consistent story.

**Read:** the title, abstract, intro, Figure 1 and its caption, the other key figures, the conclusion and `helpers/pre_writing.md`. Also read the target section and judge how it carries the story forward.

**Checks:**

1. **One story everywhere.** Do the abstract, intro, hook figure and conclusion tell the *same* story?
   - Same terminology, same headline number, same framing.
   - List every discrepancy, e.g. "abstract says 71%, Fig 1 caption says 74%", or "abstract frames it as denoising, intro frames it as filtering".
2. **The arc.** Check the abstract and the intro *separately* for each element:
   - **Context**: situates the reader. The first sentence should be something every reader agrees with.
   - **Problem**: what is unsolved, why it matters, and to whom. The second move should be something surprising that follows from the first (Steinhardt).
   - **Solution**: the key idea. Look for the "Here we…" move.
   - **Evidence**: concrete results with numbers and a named baseline. Vague "significant improvements" is teasing (Lipton, Koopman).
   - **Implications**: what this means, including for researchers outside the sub-field.

   Mark each element present, weak or missing, and quote it.
3. **Abstract craft.**
   - Self-contained, with no undefined acronyms and no citations.
   - Contains the search keywords the audience would use.
   - Doesn't present results before the gap is established (Mensh & Kording: the most common mistake is "talking about results before the reader is ready").
   - Within typical length (about 150–250 words, or the venue limit).
   - Compare against the Nature summary-paragraph pattern: field → background → "however, unknown" → "here we show" → comparison with prior belief → general context.
4. **Intro craft.** Does the intro answer each of these?
   - What is the problem?
   - Why is it interesting and important?
   - Why is it hard, i.e. why does the naive approach fail?
   - Why hasn't it been solved, and how does this paper reframe it?
   - What are the key components, shown in a figure?

   Also check:
   - **Narrowing gap.** Does each paragraph get narrower: field, then sub-field, then this paper's gap (Mensh & Kording rule 6)?
   - **Opening.** Is the opening specific, starting from why *we* care, rather than a generic "X has attracted much recent interest" (Simon Peyton Jones: "molehills not mountains")? If it does claim "increasingly important", is that backed by recent citations?
   - **Payoff.** Does it say "A, therefore B" directly instead of modestly stating A?
   - **Route.** Does it take the most direct route to the idea, rather than the chronological path of discovery?
   - **Running example.** Is there one that recurs through the paper?
   - **Length.** Is it about a page? Could a reader stop after the intro and still know the whole story?
5. **Hook figure.**
   - Is there an eye-catching Figure 1 on page 1, or at the top of page 2?
   - Does it carry the central point on its own?
   - Does its caption open with the takeaway?
   - Does it use the same terms as the abstract?
6. **Conclusion.** Does it add "so what?" beyond a past-tense abstract (Carlini)? Does it carry anything that couldn't have been said in the intro without the paper's context? Does it name 1–2 follow-ups that would raise confidence in the claims?

**Sources:** reviewing doc (Context/Problem/Solution/Evidence/Implications); Mensh & Kording rules 5–6; Nature summary paragraph; Koopman; Steinhardt; Lipton ("first sentence is the most precious real estate", "don't tease"); Simon Peyton Jones; Farquhar (Fig 1 placement); Carlini (conclusion); the author's `notes/abstract.md` and `notes/intro.md` if present.

---

## `structure`: layer 4

**Purpose.** Check whether the structure guides the reader through the argument, and find where the flow breaks.

**Read:** `helpers/outline.md`, the main `.tex` (for section order), the section in scope, and the PDF (for page layout). The `%` comments in each section file often state what that section is supposed to do. Use them.

**Checks:**

1. **Page map.** Sketch the paper the way Sasha Rush suggests: for each page, list the sections and figures on it.
   - When does Figure 1 appear?
   - When does the method start? (Farquhar: after page 2 is a red flag, and "virtually never acceptable after page 3".)
   - Where do the main results land?
   - How much space goes to background compared with the contribution?

   Draw arrows for the dependencies between sections. Put the map in the Summary block.
2. **Each section does its job and only its job.**
   - **Background:** the "import statement". It holds only what later sections use, and all core notation is defined here. Nothing in it goes unused later, and nothing later needs a concept it didn't introduce. It should "type-check".
   - **Methods:** introduces no new core notation. Everything in Methods is tested in Results ("if you're not testing it, cut it"). It contains enough detail to reproduce, or points to the appendix. It explains baselines that aren't compared against. Its components are modular subsections, ideally ending with an algorithm.
   - **Results:** introduces no new methods or datasets. A reader should be able to guess the experiments from Methods. The main chart comes first, then macro results, then ablations (no "sitcom big reveal").
   - **Discussion:** the only place for speculation. It covers limitations and explains away conflicting results.
   - **Related work:** compares and contrasts rather than just describing, and is organised by theme rather than paper by paper.
   - **Conclusion:** at most about 4 paragraphs, not a restated abstract.
   - **Appendix:** contains nothing needed to understand the contributions.

   Flag sections doing another section's job, e.g. a related-work dump in the intro, new methods in Results, or future work in the intro.
3. **Outline vs actual.** Compare against `helpers/outline.md`. Deviations can be improvements, so judge each one. Flag intended content that went missing and unplanned content that doesn't earn its place.
4. **Topic-sentence skim.** For each paragraph in scope, extract its first sentence into a list. Read the list alone.
   - Does it reconstruct the argument? (Karpathy: each paragraph is "organized around a single concrete point stated on the first sentence"; Mensh & Kording: context, content, conclusion.)
   - Flag paragraphs whose point is buried at the end or missing, and paragraphs that make two points.
   - Include the skim in your findings file. It's useful to the author.
5. **Context-Content-Conclusion at every scale.**
   - Does each section open by telling the reader why they're about to read it?
   - Does each section close with what they now know?
   - Do Results paragraphs follow "we need to show → how we show it → we thus know"?
   - Are Results subsection headers and figure titles *declarative claims* ("Filtering removes gradient blow-up") rather than topics ("Gradient analysis")? (Mensh & Kording rule 7.)
6. **Flow breaks.**
   - Points where a section or paragraph "comes out of nowhere".
   - Missing transitions.
   - **Zig-zag**: the same topic discussed in several places when it should live in one (Mensh & Kording rule 4).
   - A standalone "The rest of this paper is organised as…" paragraph. Prefer forward references from the contributions and narrative (Simon Peyton Jones).
   - Too many "as we will see" or "recall that" references, which signal bad ordering (Cochrane).
7. **Hierarchy and balance.** Look for orphan subsections (a lone 3.1), sibling subsections of very different weight, one-sentence paragraphs, and headings that don't match their content (Lipton).
8. **Parallelism.** Parallel ideas should get parallel structure, e.g. three method components described with the same internal template.
9. **Footnotes as structure.** First drafts often push argument into footnotes (check `CLAUDE.md` for the author's habits). Flag footnotes that:
   - hold content the argument depends on, which should move into the main text;
   - are asides that should be dropped or moved to an appendix.

   A few footnotes are fine; a section that leans on many is a structural smell.

**Sources:** reviewing pyramid; Sasha Rush (page map, section jobs, "no big reveal", Background as the "import statement"); Mensh & Kording rules 3, 4, 7; Farquhar (time to contribution); Lipton (hierarchy); Karpathy; Simon Peyton Jones; Cochrane; the section-file comments in the template.

---

## `soundness-claims`: layer 5a

**Purpose.** Check that every claim has the right kind and strength of support. Point out when a claim is appropriately supported and when it isn't.

**Read:** the whole scope carefully, plus any tables, figures and appendix sections it relies on. Read figure images where a claim depends on what a plot shows.

**Checks:**

1. **Claim inventory.** List every substantive claim in scope. Skip trivial ones. For each claim record:
   - **Support type.** Empirical (data in a figure or table), theoretical (proof or deductive argument), or literature (a citation that actually argues for the claim, and is trustworthy). Flag claims with **no** support.
   - **Empirical claim type** (Sean Trott):
     - *Frequency*: the rate or degree of something.
     - *Association*: the direction and strength of a relationship between variables.
     - *Causal*: one variable is causally responsible for changing another.
   - **Validity check**, targeted at the type:
     - *Construct validity* (always). Does the metric or eval actually measure the named concept, e.g. "faithful", "represents", "understands"? Is the construct operationalised explicitly? Does it agree with alternative measures?
     - *Internal validity* (critical for causal claims). Is there an intervention, or is the evidence only correlational? Are there controls? Could confounds such as frequency, position, norm or template explain the effect? Are both necessity (remove it → the effect disappears) and sufficiency (add it → the effect appears) shown?
     - *External validity* (key for frequency claims). Do the models, layers, datasets and prompts tested cover the scope in which the claim is *stated*? Flag claims worded more generally than the tested setting.
     - *Statistical validity* (key for association claims). Are there error bars, confidence intervals or multiple seeds? Are the samples independent (tokens within one sequence are not)? Did the authors search over layers, heads or hyperparameters and report only the best? Complicated statistics are an amber flag: "the mean and error bars of the main metric are normally sufficient". Don't demand p-value thresholds or elaborate tests when clear effect sizes with error bars would settle the question.
2. **Causal language on correlational evidence.** Words like "uses", "relies on", "mediates", "is responsible for", "reads out", "faithful", "causes" and "because", when the evidence is only associational or probing-based.
3. **Overclaiming, or "hostages to fortune".** "Any qualified reader should be unable to disagree with any sentence in isolation" (Lipton).
   - Flag "always", "all", "most", "state of the art", "proves", "solves", and existence proofs presented as general results.
   - Flag post-hoc analyses presented as if pre-planned (Neel Nanda).
   - Opinions and speculation must be labelled as such.
4. **Adjacent-result failure.** Does each experiment test *the* claim, or a neighbouring claim that is easier to test? ("Your experiment shows an adjacent result to what you wanted but doesn't directly support your thesis.")
5. **Numbers audit.** Every number in the abstract, intro, captions, discussion and conclusion must match the tables and figures exactly: same value, same metric, same setting.
   - Check that bolded "best" entries are actually the best.
   - Check that the text's description of each plot ("increases monotonically", "outperforms at all layers") is what the plot shows. Look at the image.
6. **Literature support quality.** Does each cited source actually establish the claim it is attached to? If you know a claim to be contested, say so.

**Sources:** reviewing doc ("every claim must have support of one of three types"); Sean Trott (claim types and the four validities); Lipton; Neel Nanda (claim strength matches evidence; pre vs post hoc); Cremieux (conclusions that contradict the paper's own figures); Farquhar ("double and triple check" that the text matches the plot).

---

## `soundness-adversarial`: layer 5b, Reviewer 2

**Purpose.** Red-team the argument before real reviewers do. "Assume you've made a mistake. What is it? Assume there's a hole in your case. Where is it?" (Neel Nanda.) Be tough and fair. Each objection you raise should be one a competent, sceptical expert would actually raise, and one that matters.

**Read:**
- the whole scope and whatever evidence it relies on, including the appendix;
- `helpers/strong_inference.md`, which may list the phenomena and competing hypotheses;
- `helpers/related_work.md`, for the intended baselines;
- the Limitations section.

**Procedure (the deep-reading method):**

1. After reading the abstract and intro, and **before** reading on, write down:
   - the core claim;
   - the supporting claims you'd expect to see established;
   - the **alternative hypotheses** that could produce the same observations;
   - the controls or ablations needed to rule each one out.
2. Read the rest. For each alternative, record whether it is **ruled out**, **partially addressed** or **not addressed**, with the location.

**Checks:**

1. **Strong inference (Platt).**
   - For each main claim, ask: "What experimental result would have disproved this?" Is that result reported?
   - Are the experiments *crucial*, meaning they'd come out differently under the competing hypotheses?
   - "Any conclusion that is not an exclusion is insecure."
   - Flag "consistent with" evidence that doesn't separate the hypotheses.
2. **Baselines.**
   - Are all applicable methods from related work compared, or excluded with a stated reason? (Foerster: "if their method applies to your setting, compare against it.")
   - Are the baselines tuned as seriously as the proposed method (Nanda)?
   - Is there a trivial or naive baseline that shows why the problem is hard?
   - Are compute budgets matched?
3. **Ablations.** Is each component ablated one at a time? Would a reviewer ask "where is the ablation study?"
4. **Overfitting and leakage.** Were hyperparameters or design choices tuned on the evaluation set? Are there held-out evals? Is the data contaminated?
5. **Cherry-picking.** Are qualitative examples shown next to randomly sampled ones? Is the example-selection procedure stated?
6. **Construct validity of the evaluation.** Could the metric improve without the underlying property improving?
7. **Generality.** Is there only one model or family, only toy settings, only one dataset? (The reviewing doc suggests pairing toy-model causal claims with a generalised test on frontier models.)
8. **The "local optimum" test (Carlini).** Is there an obvious experiment, extension or comparison the authors seem to have missed, one where every reader will think "why didn't they just…"?
9. **Standard objections, pre-empted?** (Matt Might)
   - "Prior work already does this": does related work state the exact difference?
   - "This is trivial": does the paper argue why it is "simple once seen, but not trivial"?
   - "Too narrow."
10. **Limitations honesty.**
    - Does the paper say what it is **not** claiming?
    - Are the limitations the real ones, or safe decoys?
    - Is "we didn't think of it" or "we ran out of time" being passed off as a limitation? ("We ran out of compute" is acceptable.)

**Suggested experiments.** In your Summary block, list every additional experiment, control, ablation or baseline you would suggest. Don't filter by deadline or feasibility; the author will choose. For each one give:
- **what** to run, concretely;
- **which claim or alternative hypothesis** it addresses;
- **importance** (high / medium / low): how much the result would change or strengthen the paper's findings, and how much better the paper would be for it;
- **difficulty** (low / medium / high): how much work it takes, e.g. "re-score existing outputs", "a few new eval runs", or "new training runs or new infrastructure".

Sort the list by importance, then by difficulty.

**Avoid rote criticism** (Cremieux): don't write "sample size is small" without saying small for what, a bare "correlation isn't causation", or dismissals without a mechanism. Say how much the issue would change the conclusion.

**Output.** Put the alternative-hypotheses table in the Summary block. Most findings will be of type `deep-suggestion`.

**Sources:** the author's reviewing doc and Deep Reading method; Platt, *Strong Inference*; Neel Nanda (red-teaming, baselines, cherry-picking); Foerster; Carlini; Matt Might; Cremieux; Sasha Rush ("you don't get credit for what you didn't do").

---

## `section-isolated`

**Purpose.** Judge the target section on its own terms: what it says, whether its internal argument holds together, and whether it earns its length.

**Read:** only the target section's `.tex` and its pages in the PDF. The one addition is the abstract, for one-line orientation. Do not read the rest of the paper; the point is to see what this section alone conveys.

**Checks:**
1. Write the section's point in one sentence, as you understand it. Then write what you think the section is *for* in the paper.
2. Internal structure:
   - Does it open with context (why am I reading this?), develop content, and close with a conclusion (what do I now know)?
   - Do the subsections flow?
   - Is anything in the wrong order, e.g. a definition after its first use, or a result before its setup?
3. Topic-sentence skim of this section only. Does the list of first sentences tell the section's story?
4. Dependencies: list every concept, symbol or result the section uses but doesn't establish. These must be established earlier in the paper; the whole-paper reviewer will check.
5. Length:
   - What could be cut or moved to the appendix without loss?
   - What is too compressed?
   - Is there a "what are you trying to say here?" passage, where the real point is buried under apparatus (Zvi: "just say the thing")?
6. Claims made in this section, and whether the support is present *within* it or pointed to.

---

## `whole-paper-context`

**Purpose.** Judge how the target section serves the paper as a whole. Only you see the full picture.

**Read:** the entire paper (`.tex` and PDF), the helpers, and the target section with special care.

**Checks:**
1. **Role.** What job does this section need to do for the thesis and contributions? Does it do that job? Which contributions depend on it?
2. **Setup and payoff.** Does the section receive everything it needs from earlier sections: notation, concepts, motivation? Does it set up everything later sections need from it? List any broken promises, e.g. "Methods introduces component C, which is never evaluated", or "Results uses metric M, which is never defined".
3. **Overlap and contradiction.** Is content duplicated in other sections? Are there contradictory statements, numbers or terms? Is the same concept named differently?
4. **Placement.** Is the section in the right place in the paper? Should any of its content move elsewhere (intro, appendix, discussion), or should content from elsewhere move into it?
5. **Consistency with the story.** Does the section use the framing, terms and headline numbers of the abstract and intro?

---

## `verifier`: the editor-in-chief

**Purpose.** Protect the author's time. Reviewers over-generate. Your job is to hand the author a short, correct, ranked list, and to decide what happens to each finding.

**Read:** every findings file in the working directory. Consult the paper (`.tex`, PDF, appendix) and the helpers as needed to verify each finding.

**For each finding:**

1. **Filter.** Drop the finding, recording why in a "Dropped" list, if any of these holds:
   - **Incorrect**: the problem doesn't exist, or the paper already addresses it somewhere. Check the appendix, footnotes and later sections.
   - **Immaterial**: it doesn't affect the main claims or the reader's ability to follow them. Demote minor points to `minor` rather than dropping them, if they're still worth knowing.
   - **Rote**: a stock objection without context.
   - **Out of scope**: purely sentence-level polish. Hand it over to the polishing review in a short list instead of dropping it silently.
2. **Merge.** Merge duplicates across reviewers. When several reviewers independently flag the same issue, that's a strong signal, so say so ("flagged by cold-reader, story, structure").
   - **The two cold readers.** When `cold-reader` and `cold-reader-haiku` both stumble at the same place, that's a strong signal. A Haiku-only stumble needs a check: keep it if the text plausibly invites the misreading (an undefined term, a buried point, an ambiguous sentence), and drop it if Haiku simply misread clear text. If Haiku's one-line thesis is wrong, the thesis isn't yet "difficult to miss"; say so in the verdict.
3. **Rank** by pyramid layer first (thesis before soundness), then by severity:
   - `make-or-break`: the paper doesn't work without fixing it;
   - `major`;
   - `minor`.

   Mark the **top 3–5** overall.
4. **Assign an action:**
   - `edit`: use it whenever the fix is clear and the author's meaning unambiguous. That can mean rewording a sentence, not just changing a word. Typical cases:
     - a number that contradicts its table;
     - a claim that overreaches its evidence;
     - a wrong cross-reference;
     - a missing forward reference or transition;
     - a topic sentence that should lead with the paragraph's point;
     - wording that contradicts another section.

     Give the exact old text and the exact new text.
   - `review-comment`: use it only when you're unsure how to make the fix, when the intent is ambiguous, or when the fix needs something only the author has (new experiments, new content, a choice of framing).
     - Write a 1–2 line comment, plus its anchor text.
     - If the issue needs a longer explanation, write it as a numbered report point and set the comment to `See report point V-n`.
   - `question`: a genuine two-option decision for the author. Competing names for the same concept or technique are always a question unless `CLAUDE.md` settles them. Once the author answers, suggest recording the choice in `CLAUDE.md`. Give options A and B with a one-line trade-off, and your recommendation.
   - `report-only`: paper-level observations that have no single anchor.
   - **Outside the scope:**
     - Mechanical convention fixes (naming or spelling from `CLAUDE.md`) may be `edit`s anywhere in the paper; tag them "outside scope, mechanical".
     - Non-mechanical findings outside the scope become `report-only`, under "Outside scope, for you to decide".
5. **Check actions against the author's intent.** Where `pre_writing.md` states the intended framing, don't suggest edits that fight it without flagging that tension explicitly. The author's intended thesis may be the thing to change, but that is the author's call, so make it a `question`.

**Also produce:**
- a **suggested-experiments table** merged from all reviewers and de-duplicated. Rate each entry's importance and difficulty using only High, Medium or Low. There is no "medium-high": if you're torn, pick the lower importance and the higher difficulty. Sort by importance, then difficulty;
- a per-layer verdict (✅ solid / ⚠️ needs work / ❌ broken), with one line of justification each;
- both cold readers' one-line theses (full-strength and Haiku) next to the author's intended thesis;
- the strengths worth protecting;
- a hand-over list for the polishing review.

Write everything to `<workdir>/verified.md`, following `findings_format.md` (the verified-findings section).
