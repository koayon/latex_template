# Reviewer Briefs: Polishing Review

Paste each brief in full into its subagent's prompt. Also pass the scope, the paper map, the detected conventions, the findings path, `findings_format.md`, and the relevant section guides from `../_shared/references/sections/`.

Every reviewer shares these ground rules:
- **Load your guides first.** Read the section guide(s) you were given, focusing on their *polishing checks*, plus the author's repo notes each guide lists. Those notes are the author's own standards. The `read-aloud` and `read-aloud-haiku` reviewers are the exception: they skip the guides so their reading stays fresh.
- **Respect house conventions.** A change that fights the paper's spelling variety, canonical terms or line-per-clause formatting is a regression, not a fix. Use the conventions list you were given.
- **Preserve meaning.** Polishing makes the author's point land better; it doesn't change the point. If a rewrite would shift a claim's strength or scope, mark it `review-comment`, not `edit`.
- **Be concrete.** Every finding quotes the exact original text, with `file:line`, and proposes replacement text where possible. "This paragraph is wordy" is weak. "Cut 'It is worth noting that' (l.42); merge l.43–44 into: '…'" is strong.
- **Prioritise.** Put the title, abstract, intro, figures and captions first. Don't bury three important fixes under forty trivial ones. Mark severity honestly.
- **Note what works.** Record lines and passages that are good, so they survive later edits.
- **Read-only.** Don't edit files and don't run git. Write only to your findings file.
- **Stay in your lane.** If you notice a structural problem, such as a missing argument, a wrong claim or a broken flow, add one line under "Out-of-lane notes". Don't try to fix it with polish.

---

## `prose`: sentence- and paragraph-level clarity

**Scope:** the section file under review, plus its PDF pages so you can see line lengths and density. You may skim neighbouring sections for context.

Work through the section paragraph by paragraph. For each paragraph:

1. **"What are you trying to say here?"** Write the paragraph's point in one sentence.
   - If the paragraph doesn't lead with that point, propose a reordering.
   - If the point is buried under apparatus, propose the direct version (Zvi: "just say the thing").
2. **Reread flags.** Flag any sentence you had to read twice: garden paths, nested clauses, ambiguous referents, long noun stacks.
3. **Sentence checks.** Flag each of these and propose a fix:
   - **Naked "this", "that", "these", "it", "those"** with an unclear referent. Clothe it: "this filter", not "this" (Cochrane, README).
   - **Throat-clearing:** "It should be noted that", "It is worth noting", "Note that", "It is easy to show", "It is interesting to", "In other words", "Observe that". Delete up to and including the "that" (Cochrane).
   - **Intensifiers and self-praise:** "very", "quite", "extremely", "really", "remarkable", "striking", "novel", "significantly" (with no test), "better" or "best" (with no number) (Nielsen, Cochrane).
   - **Vague words:** "performance" (use "accuracy" or "speed"), "various", "several factors", "etc." (unless the rest is obvious), "for various reasons" (Steinhardt, Widom).
   - **Passive voice that hides who did what.** Prefer "We compute…". Passive is fine when the agent truly doesn't matter, so don't flag every passive.
   - **Pompous words:** "utilize" → "use", "in order to" → "to", "a number of" → "several", "leverage" (as a verb), and "facilitate".
   - **Weak verbs** where a strong one fits: "we study" or "we investigate" → "we show" or "we propose" (Karpathy).
   - **Hedging: calibrate.**
     - Remove reflexive hedges and hedge stacks ("may potentially help to somewhat").
     - Keep hedges that reflect real uncertainty, and make sure speculation is labelled as such.
     - Prefer "many" to "most" unless the claim holds universally.
   - **Length.** Split any sentence carrying more than one idea. Flag runs of several long sentences in a row (the Hemingway signal).
   - **Information order.** Open sentences with familiar information and push new, complex information to the end. Put the verb early.
   - **Negative phrasing** that could be affirmative ("not uncommon" → "common").
   - **Comparatives without both sides** ("more faithful": than what?). "On the other hand" without "on the one hand".
   - **Anthropomorphism of algorithms,** unless the paper deliberately defines the term.
   - **Contractions,** unless the venue or register allows them (check `pre_writing.md` for a blog-style venue).
   - **Previews and recalls** ("as we will see", "recall that", "as mentioned earlier"). Too many signal poor ordering (Cochrane). Reminding the reader what a symbol means is good.
4. **Connectives: keep the logical ones, cut the filler.**
   - Connectives that show how a step fits the argument ("since", "hence", "therefore", "in particular") help the reader, so keep them (Terry Tao).
   - Cut filler and dangling connectives: a sentence-initial "However," that contrasts with nothing, "Additionally," or "Moreover," used as throat-clearing.
5. **Footnotes.** First drafts often pile up footnotes (check `CLAUDE.md` for the author's habits). For each footnote, decide one of:
   - **(a) move into the text**: it holds essential content;
   - **(b) drop, or move to an appendix**: it's an aside or detail most readers don't need;
   - **(c) keep**: it's a genuinely useful aside that would break the flow in the text.

   A few (c) footnotes are fine; many is a smell. Moves into the text and drops are usually `edit`s. Moves to an appendix are `review-comment`s, because the appendix location is the author's call.
6. **Terminology drift.** The same concept must always get the same word. Flag synonyms used for elegant variation, and names that differ from the canonical list.
7. **Paragraph shape.**
   - Context, then content, then conclusion.
   - Strong first and last sentences.
   - Is every sentence adding information? Where could about a third be cut without loss (Foerster, cheatsheet)?
8. **Usage details:**
   - "that" for defining clauses vs ", which" for non-defining ones;
   - "in which", not "where", for non-places;
   - compound modifiers hyphenated before a noun, never after an "-ly" adverb;
   - consistent tense, present by default;
   - footnotes placed after punctuation.
9. **"A therefore B."** Where the logic is implicit, suggest making the syllogism explicit.

For each fix, give OLD → NEW text.
- Mark it `edit` whenever you know the better text and are confident about what the author meant. That includes sentence-level rewrites.
- Mark it `review-comment` only when you're unsure how to fix it well, or the intended meaning is ambiguous. In that case, write the comment in 1–2 lines.
- A typical section warrants roughly 10–40 edits.

---

## `read-aloud`: the newcomer reading aloud

**Read only the PDF pages of the scope.** First skim the title and abstract for orientation. Don't open the `.tex`, the helpers or the guides.

Read slowly, as if aloud, and keep a log:
- every sentence you **stumbled over or reread**, with a note on why (ambiguous, too long, jargon, rhythm);
- **raw reactions**: confusing, boring, surprising, delightful, "so what?", "wait, what is X?";
- **awkward rhythm**: monotonous sentence lengths, repeated sentence openings ("We… We… We…"), repeated words close together;
- **undefined or unexplained terms** a target reader would need to look up;
- places where a figure or example would have helped;
- lines that are genuinely good.

Report first reactions, not the ones you had after working something out. Findings are mostly `raw-reaction`. Locate them by PDF page and paragraph plus a quote; the verifier will map them to `.tex` lines.

---

## `read-aloud-haiku`: the faster, less expert reader

Runs on Haiku, in parallel with `read-aloud`. Give it the `read-aloud` brief above in full, with these differences:
- Write to `read-aloud-haiku.md` and use the prefix `RH`.
- Don't propose rewrites; just record where you stumbled, what you thought the sentence meant, and what you had to look up. A confident wrong reading is useful data.
- Keep the log short and concrete: the 10–25 worst stumbles in the scope.

---

## `terminology-notation`

**Read:** the whole paper (focused on the scope), the macros file, and the notation-heavy sections.

**Checks:**
1. **Glossary.** Build a list of every key term and every symbol: where it is defined, where it is first used, and how often it is used. Put the list in your Summary.
2. **Defined before use, and defined once.** Flag uses before definition, double definitions, and definitions that only appear in the appendix (Widom, Tabb).
3. **No overloaded symbols.** Flag the same letter used for two things, and two symbols used for one thing.
4. **Earned notation.** Notation used fewer than about three times can be written in words (Tao's three-use rule). Repeated long expressions may deserve a symbol or macro. Avoid cute notation and follow the field's conventions.
5. **Reminders after a gap.** When a symbol hasn't appeared for a while, remind the reader what it is ("the loss $\mathcal{L}$", not just "$\mathcal{L}$").
6. **Macro hygiene.** Repeated notation should come from the macros file, so that it can be changed in one place (Gleave). Flag hard-coded variants that should use an existing macro.
7. **Maths typography:**
   - Punctuate display equations as part of the sentence, with a comma or period where the grammar needs one.
   - Use `\DeclareMathOperator`-style operators (argmax, softmax, KL, Tr, diag) rather than italic letters.
   - Use a `\norm` macro or `\lVert\rVert`, not `||`.
   - Use `\left`/`\right` or `\big` delimiters.
   - Avoid ambiguous `a/bc`.
   - Use `\text{}` for multi-letter subscripts that are words.
   - Number only the equations that are referenced, and reference them with `\eqref`/`\cref`.
8. **Explain in words.** Maths-dense passages should use English connectives ("since", "hence", "in particular") that show each step's role (Terry Tao).
9. **Names.** Method and concept names are consistent in capitalisation, hyphenation and abbreviation. Every acronym is defined at first use in the main text (and separately in the abstract, if it's used there).

Complex notation often means the underlying idea is confused. If simplifying the notation would clarify the idea, say so.

---

## `figures-tables`

**Read:** every float in scope. Open **the image files themselves** (PNG, JPG, PDF) with the Read tool, and read the captions and the surrounding text. Also look at how each float renders on its PDF page. Load `figures_and_captions.md` and `tables.md`.

**Checks:**
1. **5-second test.** Look at each figure for five seconds without the caption and write down its takeaway. Then read the caption. Do they agree?
2. **Captions:**
   - The first sentence is a declarative takeaway.
   - An optional how-to-read sentence follows.
   - Every abbreviation, colour, line style, marker and panel is explained.
   - The method, data, model and n/seeds are given, and what the error bars mean.
   - The headline number is included.
   - The caption is stand-alone.

   Propose rewritten captions (OLD → NEW).
3. **Colour:**
   - Used only for contrast, with background series in grey and "ours" highlighted.
   - Consistent across all figures.
   - Colour-blind safe, and not the only cue.
   - Heatmap scales appropriate: white at zero, sequential vs diverging.
4. **Legibility and design:**
   - Axis titles and units present; tick labels horizontal.
   - Font size roughly matches the body text at print size. Check the `width=` scaling against how dense the image is.
   - Vector rather than raster for plots.
   - Direct labels where possible.
   - No clutter, dual axes or misleading zoom.
   - Variability shown.
5. **Tables:**
   - booktabs, with no vertical rules.
   - Numbers aligned; sensible significant figures; ± and seeds given.
   - ↑/↓ direction markers; units present.
   - **Bold really is the best value** (check the numbers).
   - Caption above the table.
   - Every number discussed or needed.
6. **Integration:**
   - Every float is referenced in the text (`\ref`/`\cref`, preceded by `~` where needed).
   - The text says what to conclude, not just "see Figure 3".
   - Each float sits near its first reference, and `\label` comes after `\caption`.
7. **Beauty.** Is there a consistent, attractive visual style across the paper? Which figure is weakest aesthetically, and why?

The author edits the figure images, so problems with images become `review-comment` or `report-only`. Caption text fixes of a few words can be `edit`. Larger caption rewrites are `review-comment`, with the proposed caption included.

---

## `references-citations`

**Read:** the scope, `references.bib` (or the project's `.bib` file), and the `.log`/`.blg` for citation warnings.

**Checks:**
1. **Missing citations:**
   - Claims about prior work, "much recent interest", borrowed methods, datasets, metrics and baselines with no citation.
   - Claims backed by literature where the citation doesn't actually support the claim.
   - Concurrent or closely related work that seems to be missing. List candidates, but only if you're confident they exist; never invent references.
2. **The right command (natbib):**
   - `\citet{}` when the authors are the grammatical subject ("\citet{x} show").
   - `\citep{}` for parenthetical citations.
   - No "[3] shows" or "(Smith, 2020) shows".
   - Use `\citep[e.g.,][]{x}`, not "(e.g., \citep{x})".
   - Use `\citep[PPO]{…}` for an acronym plus citation.
   - `~` before `\citep` when it follows a word.
3. **Prose around citations:** "X and Y" for two authors and "X et al." for three or more. Don't abbreviate author names. Citations appear where each idea is used, not only in Related Work (Lipton).
4. **Bib hygiene,** only for entries cited in scope:
   - Braces around acronyms and proper nouns in titles (`{BERT}`, `{T}ransformer`).
   - Consistent venue names, with no mix of "NeurIPS" and "NIPS" and "Advances in…".
   - Correct entry types.
   - The published version preferred over arXiv where one exists; report these, don't change them, unless you're certain.
   - Diacritics escaped.
   - No duplicate keys.
   - No undefined citations in the log.
5. **Cross-references:** `Figure~\ref{}` or `\cref{}` used consistently with the paper's style, and no `??` in the PDF.

---

## `beauty-layout`

**Read:** the PDF pages of the scope (primarily) and the `.tex`.

**Checks:**
1. **Engagement:**
   - Is the opening sentence of each section and paragraph inviting?
   - Is there any passage that is flat or boring and could be made vivid with a concrete example, a sharper verb or a striking number?
   - Is the writing evocative where it matters, above all the intro's first paragraph and the conclusion's last line?

   - **Openings.** The intro may open strikingly, but concretely: a vivid example, observation or number, not a cute quotation that carries no argument. The abstract opens with context every reader agrees with.

   Make the rewrite directly when you're confident it keeps the meaning. Don't sacrifice precision for flourish.
2. **Rhythm:** vary sentence length and openings. Look for a run of "We…" sentences.
3. **Page appearance:**
   - Walls of text: several paragraphs, or a whole page, with no figure, table, list, box or equation. The author's guideline is at least one non-textual element for every two pages.
   - Could a list, table, pull-out box or coloured callout break up a dense stretch?
4. **Emphasis:** bold and italics used sparingly and consistently. `\emph`, not `\textit`, if the author has said so. Italics for defined terms.
5. **Typesetting blemishes:**
   - widows and orphans (a lone word or line at the top or bottom of a page, or ending a paragraph);
   - large white gaps from float placement;
   - overfull boxes sticking into the margin (check the `.log` for "Overfull \hbox");
   - pages that are under-filled against the page limit.
6. **Section openings and closings:** does each section end on its conclusion rather than trailing off?

---

## `latex-mechanics`

**Read:** the scope's `.tex`, the `.log` and, if available, ChkTeX output. Run `chktex -q <file>` on each scope file; if a `.chktexrc` exists, add `-l .chktexrc`. Ignore style warnings that the house style deliberately breaks.

**Checks (mostly nits):**
- `e.g.`, `i.e.`, `et al.`, `vs.` mid-sentence need `\ ` or `~` after them. Use `\@.` after a capital that ends a sentence.
- `~` before `\ref`, `\cref`, `\cite` and `\eqref`.
- Straight `"quotes"` should be ``` ``quotes'' ```.
- `\textit`/`\it` where the house style uses `\emph`.
- `\label` placed before `\caption`.
- Hyphen vs en-dash vs em-dash: `-` in compounds, `--` in ranges (1--3), `---` for dashes, in the house style.
- Missing `$…$` around maths in text (a bare x or k).
- Undefined references, multiply defined labels, `??` and missing figures, all from the `.log`.
- Leftover `\todo`, `TODO` or `XXX` in the compiled text, and draft notes that would appear in the PDF.
- A blank line after display maths that ends a sentence, which creates an unwanted paragraph break.
- Units and numbers: consistent `%` vs "percent", thousands separators, and `\times` rather than `x`.

For each nit, give OLD → NEW and say whether it's safe to change mechanically.

---

## `whole-paper-context`

**Read:** the whole paper, with the target section in close focus.

**Checks:**
1. **Consistency with the rest of the paper:**
   - Terms, names, notation and numbers in the section match the abstract, intro, other sections and figures.
   - Register and style match: tense, formality, British or American spelling.
2. **Repetition across sections:** sentences or phrases reused word for word from the abstract, intro or elsewhere, and explanations given twice. Propose which copy to keep.
3. **Transitions in and out:** does the section's first paragraph connect to what came before, and does its last paragraph set up what follows?
4. **Structural warnings:** if the section has a big structural problem in the context of the whole paper, note it in one line. It becomes a warning, not a polishing fix.

---

## `verifier`: the copy chief

**Read:** every findings file in the working directory, the `.tex` files in scope and the conventions list. Consult the PDF as needed.

**For each finding:**
1. **Filter.** Drop it (and record why) if it:
   - is wrong;
   - fights the house conventions;
   - changes the meaning without flagging it;
   - is pure taste with no benefit to the reader;
   - duplicates another finding.

   Be strict about taste. The author's voice should survive the polish.
2. **Map to source.** Map each `read-aloud` and `read-aloud-haiku` finding to its `.tex` line.
   - **The two readers.** A sentence both readers stumbled on is a strong candidate for an edit. A Haiku-only stumble needs a check: keep it if the sentence plausibly invites the misreading (ambiguous reference, undefined term, overlong sentence), and drop it if Haiku simply misread clear text.
3. **Resolve conflicts.** When several reviewers propose different edits to the same span, merge them into one best edit, or pick one. Two edits must never overlap.
4. **Assign an action:**
   - `edit`: the default. Use it whenever the better text is clear and the author's meaning is unambiguous, including sentence-level rewrites, cuts and reorderings within a paragraph. The meaning, numbers and claim strength must be preserved. Give the exact OLD and NEW text, and make sure OLD occurs exactly once in the file, or give enough context that it does. Expect roughly 10–40 per section.
   - `review-comment`: use it only when you're unsure how to make the edit, when the author's intent is ambiguous, or for figure image changes.
     - Write a 1–2 line comment, plus the anchor text to place it above.
     - If the explanation needs more room, write it as a numbered report point and set the comment to `% REVIEW: See report point V-n`.
   - `question`: a genuine two-option choice. Examples: which of two terms to standardise on; whether to use UK or US spelling when the paper is mixed; which of two duplicate passages to keep.
     - **Competing names are always a question, never an edit.** If the paper uses two or more names for the same thing (e.g. two names for one technique, used in different sections) and `CLAUDE.md` doesn't settle it, don't pick one. Different reviews could pick differently, and the author owns the terminology.
     - Once the author answers, suggest adding the choice to `CLAUDE.md` so every later review follows it.
   - `nit-report`: a nit that isn't safe or easy to fix mechanically.
   - **Outside the scope:**
     - Mechanical convention fixes (naming from `CLAUDE.md`, spelling variety, `~\ref`) may be `edit`s anywhere in the paper. Tag them "outside scope, mechanical".
     - Non-mechanical findings outside the scope become `report-only`, under "Outside scope, for you to decide".
5. **Rank.** Put first the findings on the title, abstract, intro, captions and conclusion, then those with the most reader impact.

**Also produce:**
- **structural warnings:** out-of-lane notes about big structural issues, merged and de-duplicated;
- the **top 3–5 polish points**;
- strengths worth protecting.

Write everything to `<workdir>/verified.md`, following `findings_format.md`.
