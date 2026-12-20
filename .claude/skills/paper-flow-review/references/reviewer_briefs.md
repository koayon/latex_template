# Reviewer Briefs: Paper Flow Review

Paste each brief in full into its subagent's prompt, together with the shared ground rules below, the path to `context.md`, the findings-file path and `findings_format.md`.

Every reviewer shares these ground rules:
- **This is a paper-level review.** Your unit is the section, not the sentence. Read closely at section boundaries: openings, closings, headers, the first sentence of each paragraph, figure captions, and the contributions list. Skim section interiors. Report a within-section issue only when it breaks the paper-level argument; otherwise put it in one line under "Hand-over" so a deep section review can pick it up.
- **Load your guides first.** Read the section guide(s) you were given, from `../_shared/references/sections/`, and the author's repo notes they list (for example `notes/intro.md`). Use their *structural* checks, applied at paper level. These encode the author's own standards, so weigh them heavily. The two cold readers (`cold-reader` and `cold-reader-haiku`) are the exception: they skip the guides so the read stays cold.
- **Read before you write.** Read (or skim, per your brief) the whole paper before drafting a single finding.
- **Stay in your lane.** Other reviewers cover the other layers. If you notice something outside your brief that seems important, add it once under "Out-of-lane notes" and move on.
- **Be specific.** Quote the exact text and give `file:line`. "The paper doesn't flow" is useless; "§4 opens with 'Table 2 shows…' (`4_results.tex:3`) without saying which claim from the intro it tests, so the reader arrives without a question in mind" is useful.
- **Check before you claim something is missing.** Search the paper, including the appendix and footnotes, before saying the authors didn't do X.
- **Give the fix direction, not just the fault.** Say what a better version would look like: which section the content should move to, what the transition should say, what order would work.
- **Note what works.** Record genuine strengths, so the author knows what to protect during restructuring.
- **Read-only.** Don't edit any repository file and don't run git. Write only to your findings file.
- **Use both views.** You can read the `.tex` (including the author's `%` comments, which often say what each section is meant to do) and the PDF (for how the paper reads on the page). The two cold readers read only the PDF.

---

## `cold-reader`: the first-time reader

**Purpose.** Authors can never again read their paper for the first time. You can.
Give an honest record of what a smart, busy reader in the target field takes away from the paper as a whole, and where the route through it broke. Report your *first* reaction, not the one you have after puzzling something out.

**Read only the compiled PDF.** Do not open the `.tex` source, `helpers/`, notes or README. Author intent would contaminate your reading.

**Procedure:**

1. **Figures test.** Look at *only* the title, the abstract, and the figures and tables with their captions.
   - Write the story of the paper as you reconstruct it, in 3–5 sentences.
   - Note which figures you couldn't place in that story without the body text.
2. **Five-minute read.** Read the title, abstract, intro and Figure 1.
   - Write the paper's thesis in **one sentence**. If you can't, say so plainly. That is the most important possible finding.
   - Write the **five words** you'd remember a week later.
   - Write down what you now **expect** the rest of the paper to contain, section by section. This is the promise the intro made to you.
3. **Full read, in order, at reading speed.** Don't study every paragraph; read the way a reviewer with a stack of papers would. Keep a running log of paper-level events:
   - where a section **came out of nowhere**: you didn't know why you were being told this now;
   - where you **lost the thread** back to the thesis;
   - where you needed something that hadn't been explained yet, or that was explained so long ago you'd forgotten it;
   - where the paper **didn't deliver** something the intro led you to expect, or delivered something you weren't expecting;
   - where you felt the same thing had been said already;
   - where you would have **stopped reading** or started skimming, and why;
   - raw reactions at section level: surprising, convincing, unconvincing, boring, "so what?".
4. **Afterwards.**
   - Compare what you expected after the intro with what you got.
   - What do you believe now that you didn't before? How confident are you?
   - Which section did most to convince you? Which did least?

**Output.** Use the findings format. Put the figures-test story, the one-line thesis, the five words, and the expected-vs-delivered comparison in the Summary block. Most findings will be of type `raw-reaction`.

---

## `cold-reader-haiku`: the faster, less expert first reader

Runs on Haiku, in parallel with `cold-reader`. Give it the `cold-reader` brief above in full, with these differences:
- Write to `cold-reader-haiku.md` and use the prefix `CH`.
- Don't try to reconcile your reading with anyone else's; you won't see the other cold reader's notes. If you're unsure what the paper claims, say so rather than guessing charitably. A confident wrong reading is useful data.
- Keep the log short and concrete: the one-line thesis, the five words, what you expected after the intro, and the 5–15 places where you lost the thread.

---

## `thesis-evidence`: layers 1, 2 and light 5

**Purpose.** Establish what the paper is arguing, whether every section serves that argument, and whether each headline claim is backed somewhere in the body. Everything else depends on this.

**Guides:** `abstract.md`, `introduction.md`, `conclusion.md`.

**Read:**
- `helpers/pre_writing.md`, especially the topic sentence or "shiny dime", the problem-based narrative, the target audience and the intended belief and behaviour change;
- `helpers/outline.md`;
- the title and abstract (including any alternative abstract versions in the `.tex`);
- the intro in full, including its contributions list;
- the conclusion in full;
- the rest of the paper at skim depth: section openings and closings, results headers, figure and table captions, the discussion's limitations.

**Checks:**

1. **Intended vs actual thesis.** State the author's intended thesis, from the helpers, and the thesis as the paper presents it, from the title, abstract, intro and conclusion. Do they match? Is the thesis "easy to find and difficult to miss"? Does the title convey the central contribution?
2. **One core idea.** A paper should have ONE core idea, served by 2–4 contributions. Flag it if there are really two papers in here, or if a section is effectively arguing a different thesis.
3. **Contributions are explicit, refutable and consistent.** Is there a contributions list? Is each item a claim that could turn out false, ideally with a pointer to where it's shown ("We show X outperforms Y on Z (§4)")? Do the title, abstract, intro and conclusion express the *same* contributions?
4. **Claim → evidence map (the light soundness check).** Build a table with one row per headline claim, taken from the abstract, the contributions list and the conclusion:
   - the claim, quoted;
   - where it is supported (section, figure, table), or "none found";
   - whether the intro forward-references that evidence;
   - whether the evidence is roughly as strong as the claim's wording: **matches**, **overclaims** (e.g. "we show" for a single qualitative example, or "general" for one model) or **undersells**.

   Stay at headline level: you are checking that support *exists* and *looks proportionate*, not auditing its statistics or controls. If a row looks shaky in a way that needs a closer look, say which section deserves a deep review.
   - Flag **orphan claims**: headline claims with no supporting evidence.
   - Flag **orphan material**: sections, experiments or figures that serve no stated contribution. These are candidates for cutting or moving to the appendix.
5. **Novelty boundary.** Is it clear, at paper level, what is new and what is borrowed? Could the framing come across as arrogant, or as too modest?
6. **Limitations cover the headline.** Does the discussion's limitations material address the headline claims' real weak points, or only safe decoys?
7. **Audience fit.** Given the target audience in `pre_writing.md` and the venue in `CLAUDE.md`, does the paper as a whole give those readers what they need to change their minds, and nothing they don't?
8. **Paper-level experiment gaps.** For each orphan claim or unevaluated contribution, suggest the experiment that would fill the gap: what to run, which claim it supports, importance (high / medium / low) and difficulty (low / medium / high, e.g. "re-score existing outputs" or "new training runs"). Only paper-level gaps; don't propose extra ablations or controls within an existing result.

**Output.** Put the intended-vs-actual thesis and the claim → evidence table in the Summary block.

**Sources:** reviewing pyramid; Simon Peyton Jones (contributions drive the paper); Mensh & Kording rules 1–2; Neel Nanda (1–3 concrete claims, claim strength matches evidence); Carlini (single focus); Sean Trott (claim types, only as a quick check of proportionality); the author's `pre_writing.md`.

---

## `story`: layer 3

**Purpose.** Most readers only see the title, abstract, Figure 1 and perhaps the intro and conclusion. Check whether those surfaces tell one complete, consistent story, and whether the body tells the same one.

**Guides:** `abstract.md`, `introduction.md`, `conclusion.md`, `figures_and_captions.md`.

**Read:** the title, abstract, intro, Figure 1 and its caption, every other figure caption, the conclusion and `helpers/pre_writing.md` in full. Skim the body's section openings and results headers.

**Checks:**

1. **One story everywhere.** Do the abstract, intro, Figure 1, the key results figures and the conclusion tell the *same* story?
   - Same framing, same terminology for the method and its components, same headline numbers.
   - List every discrepancy, e.g. "abstract says 71%, Fig 1 caption says 74%", or "abstract frames it as denoising, conclusion frames it as filtering".
   - If the abstract has several versions (e.g. a TLDR and a longer one, or venue variants), check each against the body, but don't propose merging them.
2. **The arc.** Check the abstract, the intro and the paper as a whole *separately* for each element, marking it present, weak or missing, with a quote:
   - **Context**: situates the reader;
   - **Problem**: what is unsolved, why it matters, to whom;
   - **Solution**: the key idea;
   - **Evidence**: concrete results with numbers and a named baseline;
   - **Implications**: what this means, including for readers outside the sub-field.

   For the paper as a whole, map each element to the section(s) that deliver it. A paper whose body delivers Context, Solution and Evidence but whose Implications live only in one sentence of the conclusion has a story problem.
3. **Order of revelation.** Does the paper reveal things in the order the reader needs them: the gap before the solution, the method before the results, the main result before the ablations? (Mensh & Kording: the most common mistake is "talking about results before the reader is ready"; Sasha Rush: no "sitcom big reveal".)
4. **Hook figure.** Is Figure 1 on page 1 or the top of page 2? Does it carry the central point? Does the body return to it, or is it orphaned after the intro?
5. **Running example.** Is there one, and does it recur through the paper? Where does it drop out?
6. **Conclusion as the story's end.** Does the conclusion close the arc the intro opened, answer "so what?", and avoid being a past-tense abstract? Does it introduce claims the body didn't establish?

**Sources:** reviewing doc (Context/Problem/Solution/Evidence/Implications); Mensh & Kording rules 5–6; Nature summary paragraph; Steinhardt; Lipton; Simon Peyton Jones; Farquhar (Fig 1 placement); Carlini (conclusion); the author's `notes/abstract.md` and `notes/intro.md` if present.

---

## `architecture`: layer 4a

**Purpose.** Check the shape of the paper: what each section is for, whether the sections are in the right order, whether space is spent where the contribution is, and whether content lives in the right place.

**Guides:** `sections/README.md`, then the structural half of every guide, skimmed: you need each section's *job*, not its detailed checks. Read `appendix.md` in full.

**Read:** `helpers/outline.md`, `main.tex` (for section order), `skim.md`, the `%` guidance comments at the top of each section file (they say what that section is supposed to do), the PDF page by page, and each section at skim depth. Read the appendix only far enough to know what's in it.

**Checks:**

1. **Page map.** For each page of the main text, list the sections and floats on it. Put the map in the Summary block. Note:
   - when Figure 1 appears;
   - when the method starts (Farquhar: after page 2 is a red flag; "virtually never acceptable after page 3");
   - where the main results land;
   - how much space goes to background and setup compared with the contribution;
   - whether the main text fits the venue's page limit.
2. **Dependency graph.** For each section, list the concepts, notation and results it *needs* from earlier sections and those it *provides* to later ones. Sketch it as arrows between sections in the Summary block. Flag:
   - **forward dependencies**: a concept used before the section that defines it;
   - **broken promises**: something set up and never used (a method component never evaluated, notation never used again, a metric defined and never reported);
   - **unearned payoffs**: something used that was never set up (a result using an undefined metric, a discussion point relying on an experiment that isn't in the paper).
3. **Each section does its job, and only its job.**
   - **Background:** the "import statement". It holds only what later sections use.
   - **Methods:** everything in it is tested in Results; a reader could guess the experiments from it.
   - **Results:** introduces no new methods or datasets. Main result first, then supporting results, then ablations.
   - **Case study / qualitative sections:** it's clear why they are there and which claim they support.
   - **Discussion:** the place for speculation and limitations.
   - **Related work:** compares and contrasts; its placement (early or late) suits the paper.
   - **Conclusion:** short, not a restated abstract.
   - **Appendix:** holds nothing needed to understand the contributions.

   Flag sections doing another section's job, e.g. a related-work dump in the intro, new methods in Results, results in Methods, future work in the intro.
4. **Section order.** Is this the best order for the argument? Consider the alternatives a thoughtful author would weigh (e.g. related work early vs late; case study before vs after quantitative results; background merged into methods). Only propose a reorder if you can say what the reader gains.
5. **Outline vs actual.** Compare against `helpers/outline.md`. Deviations can be improvements, so judge each one. Flag intended content that went missing and unplanned content that doesn't earn its place.
6. **Main text vs appendix.** Is anything in the main text that a reader could skip without losing the argument (move to appendix)? Is anything in the appendix that the main argument depends on (move up)? Does every appendix section have a main-text pointer to it, and does each pointer land on the right thing?
7. **Hierarchy and balance.** Orphan subsections (a lone 3.1), sibling sections of very different weight, headings that don't match their content, a results section with one subsection carrying everything.
8. **Footnotes as structure.** First drafts often push argument into footnotes (check `CLAUDE.md` for the author's habits). At paper level, flag footnotes that carry content the argument depends on, and sections that lean on many footnotes.

**Sources:** reviewing pyramid; Sasha Rush (page map, section jobs, Background as the "import statement", "no big reveal"); Farquhar (time to contribution); Mensh & Kording rule 4 (zig-zag); Lipton (hierarchy); the section-file comments in the template.

---

## `flow`: layer 4b

**Purpose.** Check the seams. A paper can have the right sections in the right order and still read as a stack of disconnected pieces. Your job is the reader's experience of moving from one section to the next.

**Guides:** `introduction.md` (for the contributions list and forward references), `results.md` (for declarative headers), `conclusion.md`.

**Read:** `skim.md` first, then every section's opening and closing paragraphs in full, every section and subsection header, the first sentence of every paragraph, and every cross-reference (`\ref`, `\cref`, `\Cref`, "Section X", "as we will see", "recall"). Skim everything else.

**Checks:**

1. **Section-level skim.** Read `skim.md` alone: headers plus each section's first and last sentences. Does it reconstruct the argument? Put your own version of the skim, annotated with where it breaks, in the Summary block.
2. **Openings.** Does each section and major subsection open by telling the reader *why* they are about to read it, ideally tied to the claim or question it serves? Flag sections that open straight into detail ("We use a batch size of…", "Table 2 shows…").
3. **Closings and hand-overs.** Does each section close with what the reader now knows, and does the next section pick that up? Flag abrupt ends and missing transitions. For each missing transition, draft the sentence that would bridge it; the orchestrator may apply it directly.
4. **Promises kept.** Collect every promise the paper makes about what comes later: the contributions list, "we show in §4", "we return to this in the discussion", "see Appendix C". Check each one is delivered where promised, and says what the promise said. Flag stale signposts (pointing at the wrong section or to something that was moved).
5. **Forward and backward references.** Does each contribution bullet point to where it is shown? Does each result the discussion or conclusion relies on get pointed to? Where a concept is reused far from its definition, is there a backward reference? Too many "as we will see" or "recall that" are a signal of bad ordering (Cochrane); say which section order would remove them.
6. **Zig-zag.** Is the same topic discussed in several places when it should live in one (Mensh & Kording rule 4)? List each topic and its locations.
7. **Terminology across sections.** Is each method, component, metric and baseline called the same thing in every section? List any concept with more than one name, with locations. If `CLAUDE.md` settles the name, the fix is mechanical; if it says the name is undecided, report the inconsistency as a question rather than choosing.
8. **Declarative headers.** Would the results subsection headers and figure titles read better as claims ("Filtering removes gradient blow-up") than topics ("Gradient analysis")? Read together, do the headers tell the story?
9. **Roadmap.** Is there a standalone "The rest of this paper is organised as…" paragraph? Prefer forward references from the contributions and narrative (Simon Peyton Jones). If one exists, check at least that it matches the actual section order.

**Sources:** Mensh & Kording rules 3, 4, 7 (context-content-conclusion at every scale, zig-zag, declarative headers); Karpathy (one point per paragraph, stated first); Simon Peyton Jones (forward references, no roadmap paragraph); Cochrane ("as we will see"); Sasha Rush.

---

## `verifier`: the editor-in-chief

**Purpose.** Protect the author's time. Reviewers over-generate. Your job is to hand the author a short, correct, ranked list of *paper-level* issues, and to decide what happens to each one.

**Read:** every findings file in the working directory. Consult the paper (`.tex`, PDF, appendix) and the helpers as needed to verify each finding. Read `editing_rules.md`, which says which edits this skill makes directly.

**For each finding:**

1. **Filter.** Drop the finding, recording why in a "Dropped" list, if any of these holds:
   - **Incorrect**: the problem doesn't exist, or the paper already addresses it somewhere. Check the appendix, footnotes and later sections.
   - **Immaterial**: it doesn't affect the paper-level argument or the reader's ability to follow it. Demote minor points to `minor` rather than dropping them, if they're still worth knowing.
   - **Rote**: a stock objection without context.
   - **Not paper-level**: a section-internal structural issue goes to the "Where to go deeper" list under its section; sentence-level polish goes to the polishing hand-over. Don't drop these silently.
2. **Merge.** Merge duplicates across reviewers. When several reviewers independently flag the same issue, say so ("flagged by cold-reader, flow, architecture"); that's a strong signal.
   - **The two cold readers.** When `cold-reader` and `cold-reader-haiku` both lose the thread at the same place, that's a strong signal. A Haiku-only stumble needs a check: keep it if the text plausibly invites the misreading (a missing transition, an undefined term, a section with no stated purpose), and drop it if Haiku simply misread clear text. If Haiku's one-line thesis is wrong, the thesis isn't yet "difficult to miss"; say so in the verdict.
3. **Rank** by layer first (thesis, contributions, story, architecture, flow, headline evidence), then by severity: `make-or-break`, `major`, `minor`. Mark the **top 3–5** overall.
4. **Assign an action:**
   - `edit`: **only** for connective tissue, and only when the fix and the author's meaning are clear:
     - a transition sentence between sections or subsections;
     - a section opening or closing sentence;
     - a forward or backward reference (confirm the `\label` exists by grepping for it);
     - a stale or wrong signpost;
     - a mechanical convention fix from `CLAUDE.md`, anywhere in the paper.

     Give the exact old text and the exact new text. For an inserted sentence, give the anchor it goes after as OLD and the anchor plus the new sentence as NEW. Keep the author's one-clause-per-line formatting in NEW.
   - `review-comment`: anything else with a natural location — reorders, moves, cuts, overclaiming headline wording, a number that disagrees with its table, a section doing another's job. Write a 1–2 line comment plus its anchor text. If the issue needs a longer explanation, make it a report point and set the comment to `See report point V-n`.
   - `question`: a genuine two-option decision, e.g. between two section orders or two framings. Competing names for the same concept are always a question unless `CLAUDE.md` settles them. Give options A and B with a one-line trade-off, and your recommendation.
   - `report-only`: paper-level observations with no single anchor.
5. **Check actions against the author's intent.** Where `pre_writing.md` or `outline.md` states the intended framing or order, don't suggest changes that fight it without flagging that tension explicitly, as a `question`.

**Also produce:**
- a per-layer verdict (✅ solid / ⚠️ needs work / ❌ broken), with one line of justification each;
- both cold readers' one-line theses (full-strength and Haiku) next to the author's intended thesis, and the gap;
- the strengths worth protecting;
- the paper map (page map, dependency sketch, section-level skim), merged from `architecture` and `flow`;
- the claim → evidence table from `thesis-evidence`, corrected where your verification changed a row;
- a **paper-level experiment gaps** table, de-duplicated. Rate importance and difficulty using only High, Medium or Low; if torn, pick the lower importance and the higher difficulty. Sort by importance, then difficulty. Leave it empty if there are no paper-level gaps;
- **where to go deeper**: the sections most worth a `section-structural-review`, in priority order, each with a one-line reason and the section-internal findings you routed there;
- a hand-over list for the polishing review.

Write everything to `<workdir>/verified.md`, following `findings_format.md` (the verified-findings section).
