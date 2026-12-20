---
name: section-structural-review
description: Deep structural review of a single section of a LaTeX research paper following the Scientific Prose Review Pyramid - thesis, contributions, story, structure and soundness - using parallel reviewer subagents, then making the edits it is confident about directly in the .tex, leaving short % REVIEW comments where the fix needs the author, and writing a report to reviews/<date>/ that includes a ranked list of suggested experiments. Operates on exactly one section per run. Use this whenever the user asks for a structural or deep review of a specific section, asks whether a section's argument/story/structure/claims hold up, asks for beta-reader or Reviewer-2 style feedback on a section, or asks to review the abstract/intro/methods/results for structure - even if they don't say "structural". For a structural or flow review of the whole paper use paper-flow-review; for sentence-level polish of a section use section-polishing-review; for typos, paper-typo-check; to re-check a report after revisions, review-update.
---

# Section Structural Review

This skill runs a deep *structural review* of one section of a paper draft: the bottom five layers of the Scientific Prose Review Pyramid.
It works on exactly one section per run; the author calls it section by section. For the whole paper, use `paper-flow-review`, which looks at how the sections fit together and ends with a list of the sections most worth reviewing in depth with this skill.

The idea behind it: at strong labs, papers get reviewed by colleagues throughout the writing process, and the most valuable early feedback is about the foundations.
If the thesis is unclear, you can't judge whether the argument for it is sound; if the argument is broken, polishing its sentences is wasted work ("painting a house built on sand").
So this review deliberately ignores typos and phrasing (other skills handle those) and concentrates on high-leverage issues.

## The pyramid (review bottom-up)

| # | Layer | Core questions |
|---|-------|----------------|
| 1 | **Clear thesis statement** | Is the single-sentence takeaway clear? Is the rest of the paper organised around getting you to believe it? |
| 2 | **Contributions** | Do the title and abstract both express the core contributions? Are those claims supported throughout the paper? |
| 3 | **Story** | Do the abstract, intro and hook figure all tell the same, complete story (Context → Problem → Solution → Evidence → Implications)? |
| 4 | **Clear structure** | Does the structure guide you through the paper? Is there any point where the flow breaks or a section comes out of nowhere? |
| 5 | **Soundness** | Is every argument logically sound and supported by evidence (empirical, theoretical or literature)? Are alternative hypotheses ruled out? |

Clarity and beauty, the top two layers, belong to the polishing review. Mention them only if a clarity problem hides a structural one. Persistent unclarity is often a sign of confused ideas, so that case does belong here.

The feedback should be **candid, high-leverage and inspiring**. The most important thing for the author to learn is whether there's a structural error in the reasoning, or a flow problem that makes the key ideas harder to see.

## Inputs

The argument names the one section to review, as either:
- a file path (`paper_sections/3_methods.tex`);
- a section name ("methods", "intro", "abstract").

This skill only works at the level of a single section:
- If the argument is "paper", "all" or "whole", the user wants a whole-paper review: switch to `paper-flow-review` and say so.
- If there is no argument, ask which section to review (AskUserQuestion). Don't guess.
- If the argument names several sections, ask which one to start with. Tell the author that each section gets its own run, and that they can call the skill again for the next one.

Resolve names to files by reading the main `.tex` file (usually `main.tex`) and following its `\input`/`\import`/`\include` commands. If the name is ambiguous, pick the most plausible file and say which one you picked.

**Follow-up passes.** Before starting, look in `reviews/` for an earlier `structural_<scope>*.html` (ignore `reviews/demo/`).
If one exists, the author has usually revised since and wants progress against it, not a fresh set of renumbered findings.
That's the `review-update` skill: it re-checks every earlier item, reports what is resolved, what is left and what the revisions introduced, and keeps the IDs stable.
- If the request says "update", "second pass", "re-check", "what's left" or similar, switch to `review-update` without asking.
- If it says "fresh" or "from scratch", run this skill.
- Otherwise ask (AskUserQuestion), recommending the update. Whenever an earlier report exists, this is the usual case.

## Workflow overview

1. **Set up:** resolve the scope, gather context, make sure the PDF is current, and create a working directory.
2. **Review phase:** launch the reviewer subagents in parallel. They only read; none of them edits files.
3. **Verification phase:** one verifier subagent filters, deduplicates and triages all findings.
4. **Apply phase:** you, and only you, make the edits and add `% REVIEW` comments to the `.tex`.
5. **Report:** write `reviews/<YYYY-MM-DD>/structural_<scope>.html`, a styled, self-contained HTML page, then snapshot the source for the next pass.
6. **Terminal summary:** headline verdict, then two-option questions for the author. Implement the answers when they come back.

Only the orchestrator (you) edits files. Parallel agents editing the same `.tex` files would clobber each other, and the edits need a single consistent judgement anyway.

**Never run git commands.** No commits, stashes, checkouts or branches. The author manages version control. Tell subagents the same.

## Models

**Check your own model before Step 1.** Every subagent except the Haiku reader runs on the strongest available Claude model, and so do you, because you orchestrate the review and apply the edits.
- Your system prompt names the model you're running on. If you can't tell whether a more capable one is available, treat that as "can't tell" below.
- If you are **not** on the strongest model, or you can't tell, stop and ask the author (AskUserQuestion) before doing anything else: switch with `/model` and rerun, or proceed on the current model. Don't run the review on a weaker model without asking.

**Pass the model explicitly.** Launch every subagent with `model` set to the alias of your own model family (e.g. `opus` when you are an Opus model), so all reviewers match you. Don't omit it: an omitted model can fall back to a configured default subagent model that is weaker.

**The Haiku cold reader** is the one exception: launch `cold-reader-haiku` with `model: "haiku"`. It runs *alongside* the full-strength `cold-reader`, never instead of it. It stands in for a faster, less expert reader: where it misreads the paper or can't state the thesis, the paper is leaning on reader effort or expertise.

---

## Step 1: Set up

1. **Scope.** Resolve the target file as above. Record a short scope slug for filenames: `methods`, `introduction`, `abstract`, etc.

2. **Paper map.** List the main-body and appendix section files in order.
   - If a compiled `.aux` exists, read its `\contentsline` entries. They give each section's starting page in the PDF, so reviewers can read the rendered pages for their scope.

3. **Author intent (helpers).** If there's a `helpers/` directory, note which of these exist *and have real content*. Template placeholders or bare HTML comments don't count.
   - `pre_writing.md`: the most important file. It holds the author's intended thesis ("topic sentence / shiny dime"), target audience, problem-based narrative, the belief and behaviour change they want, venue and deadline.
   - `outline.md`: the intended structure.
   - `structured_notes.md`, `raw_notes.md`: things the author meant to say.
   - `related_work.md`: intended baselines and related-work framing.
   - `strong_inference.md`: phenomena, the competing hypotheses and the experiments meant to separate them.
   - `figures_and_charts.md`: the intended purpose of each figure.
   - `people.md`: beta-readers. Rarely relevant.

   Also read the project's `CLAUDE.md`, if there is one. It holds paper-wide conventions (naming, spelling, target venue, author habits), and they override anything you would otherwise infer. Pass the relevant ones to every reviewer.
   - If `pre_writing.md` lists several venues and `CLAUDE.md` doesn't choose between them, review for the most formal one and add a question confirming the choice.

4. **PDF freshness.** Run the project's build: `make pdf` if the makefile has that target, otherwise `latexmk -pdf -interaction=nonstopmode <main>.tex`. latexmk rebuilds only when something changed, so trust its verdict over file modification times.
   - If the build fails, carry on with the stale PDF and say so in the report.
   - Reviewers use the PDF to see how the paper actually reads on the page, including figure placement and page budget.
   - **Baseline for the post-edit check:** create the working directory (next item) first. Then, after the build, run `<skill-dir>/../_shared/scripts/check_build.sh <main>.tex <workdir>/build_before.txt`, and save the text layer of the scope's pages with `<skill-dir>/../_shared/scripts/render_pages.sh --text <pdf> <first> <last> > <workdir>/text_before.txt`. Step 4b compares against these.
   - **Snapshot before editing:** run `<skill-dir>/../_shared/scripts/snapshot_source.sh <repo-root> <workdir>/snapshot_before`, where `<repo-root>` is the paper's root, the directory holding the main `.tex`. It records the source before this review touches it; the report step saves it for later follow-up passes.

5. **Working directory.** Use your session scratchpad directory if you have one, otherwise `mktemp -d -t structural-review`. Write the path down. Every subagent writes its findings file there. At the end, delete it once the report is written, since it is scratch material.

6. **Date.** `date +%Y-%m-%d` gives the report folder, `reviews/<date>/`. Create it if needed.

## Step 2: Review phase (parallel subagents)

Read `references/reviewer_briefs.md`. It holds the full brief for each reviewer: what to read, which checks to run, and which sources the checks come from.

Launch every reviewer that applies **in a single message**, so they run concurrently.

**Reading the PDF.** Render pages with the bundled script, then view the PNGs with the Read tool:
`<skill-dir>/../_shared/scripts/render_pages.sh <pdf> <first> <last> <workdir>/pages [dpi]`.
It extracts text with `--text <pdf> <first> <last>`. It uses poppler if installed and otherwise falls back to macOS PDFKit, so it works without extra installs on a Mac. Give reviewers the script path (or render their page range for them into the working directory). If both routes fail, have reviewers use the text layer and figure image files, and say in the report's meta line that layout wasn't checked visually.

**Scratch files.** Every temporary file lives in the working directory: rendered pages, builds, backups, helper scripts. Subagents must not scatter them elsewhere. Don't make backup copies of `.tex` files; the author's git history is the undo. Delete the working directory when the report is done.

**Cold readers.** `cold-reader` and `cold-reader-haiku` get the shared ground rules *minus* "load your guides" and "use both views". Their briefs say PDF only, and a verbatim paste would contradict that.

For each reviewer, give the subagent:
- the path to a shared **context file**. Write `<workdir>/context.md` once. It holds the scope file and its PDF page range, the paper map, the main `.tex` path, the conventions from `CLAUDE.md` (and anything you inferred), and which helper files exist. Every reviewer reads it, so that information isn't pasted eight times;
- the reviewer's brief, pasted in full from `reviewer_briefs.md`;
- the absolute paths of the **section guides** relevant to its scope, from `../_shared/references/sections/`. Use the index at `../_shared/references/sections/README.md`:
  - `introduction.md` for an intro review;
  - `results.md` plus `figures_and_captions.md` and `tables.md` for results with floats;
  - for the `story` reviewer, always `abstract.md` and `introduction.md`.

  Tell the subagent to read those guides, and the repo notes each guide lists, before reviewing;
- the scope: the target file and its PDF page range;
- the paper map and main `.tex` path;
- which helper files exist;
- the findings file to write, `<workdir>/<reviewer-id>.md`;
- the path to `references/findings_format.md`, which the subagent must follow;
- these instructions:
  - "Do not edit any file in the repository. Do not run git. Write only to your findings file."
  - "Quote the exact original text for anything you point at, and give `file:line`."
  - "Read the whole of your scope before writing anything."

Reviewer roster:

| id | Runs when | Focus |
|----|-----------|-------|
| `cold-reader` | always | Reads *only the PDF*, with no helpers and no `.tex` comments: the figures test, the one-line thesis as understood, and first reactions. |
| `cold-reader-haiku` | always | Same brief as `cold-reader`, run on Haiku (see Models). A second, less expert first read. |
| `thesis-contributions` | always | Layers 1–2: intended vs actual thesis, the contribution list, and tracing each claim to its evidence. |
| `story` | always | Layer 3: whether the abstract, intro, Figure 1 and conclusion align, and whether the arc is complete. |
| `structure` | always | Layer 4: what each section is for, the page map, the topic-sentence skim, and flow. |
| `soundness-claims` | always | Layer 5a: the claim inventory, claim types and validity, overclaiming, and a numbers audit. |
| `soundness-adversarial` | always | Layer 5b: alternative hypotheses, baselines and ablations, statistics, and a Reviewer 2 red-team. |
| `section-isolated` | always | Reads only the target section: does it stand on its own, and what is it actually saying? |
| `whole-paper-context` | always | Reads the whole paper: how the target section serves the thesis, and where it overlaps, contradicts or leaves gaps with other sections. |

The layer reviewers still read the abstract, intro and helpers as context, because thesis and story can't be judged in a vacuum. They should, however, focus their findings on the target section. They report paper-level problems only when those problems directly affect the section.

## Step 3: Verification phase

Once every reviewer has finished, launch **one** verifier subagent with the `verifier` brief from `references/reviewer_briefs.md`. Give it the working directory and the paper paths.

The verifier's job is to guard the author's time. It applies the critique filters:
- **correct**: the problem really exists, and the paper, appendix or footnotes don't already address it;
- **material**: it affects the main claims or the reader's ability to follow them;
- **not rote**: it isn't a stock objection raised without context.

It also merges duplicates across reviewers and ranks what survives. It then assigns each finding an action (see the next step) and writes `<workdir>/verified.md`.

## Step 4: Apply phase (you do this)

Read `verified.md` and `references/editing_rules.md`. Then apply the actions:

- **`edit`**: make the change directly in the `.tex` whenever you know what the fix is and what the author meant. Examples:
  - a wrong number that contradicts its table;
  - an overclaiming word or phrase ("proves" → "suggests", "any task" → "a wide range of tasks");
  - a missing forward reference or transition sentence;
  - a mislabelled cross-reference;
  - a topic sentence rewritten so the paragraph leads with its point;
  - a sentence reworded so it no longer contradicts the Methods.

  Structural reviews produce fewer direct edits than polishing reviews, because many structural fixes need the author's knowledge. Make every edit you are confident about.
- **`review-comment`**: use this only when you're **not sure how** to make the change, when the author's intent is **ambiguous**, or when the fix needs something only the author has (new experiments, new content, a choice between framings).
  - Keep each comment to 1–2 lines.
  - If an issue needs more explanation, write it as a numbered point in the report, and leave only `% REVIEW: See report point V-n` in the `.tex`.
  - Each issue's explanation lives in exactly one place: the `.tex` comment or the report, never both.
- **`question`**: a genuine either/or decision for the author, e.g. "Lead the intro with the running example or with the gap?". Collect these for the terminal summary.
- **`report-only`**: goes in the report with no marker in the `.tex`. Use it for paper-level observations that have no single natural location, and for **suggested experiments** (see below).

**Scope.** Mechanical convention fixes can be made anywhere in the paper, not just in the scope: naming and capitalisation from `CLAUDE.md`, spelling variety, and the like. They show up in the diff, so don't list them in the report. Anything outside the scope that is *not* mechanical goes in the report under "Outside scope, for you to decide", and the `.tex` is left untouched.

**Edits that need confirming.** If an edit is right *given* a fact only the author can confirm (e.g. "this component is new", or "these two numbers refer to the same setting"), make the edit and put a one-line `% REVIEW: Edit assumes X; please confirm.` directly above it. That is the only way to flag an applied edit, because the report doesn't describe edits.

**Number report points consecutively.** The verifier's `F-n` IDs are internal working numbers, with gaps wherever findings became direct edits or short comments. Before inserting any pointer comments:
1. Decide which findings become report points.
2. Renumber them `V-1, V-2, … V-n` in the order they appear in the report.
3. Use those final numbers in the `% REVIEW: See report point V-n` pointers and in every in-report link.

The author should never see a gap in the numbering.

**Suggested experiments.** Collect every additional experiment, ablation, control or baseline that the reviewers propose into one table in the report. Rank each entry on two separate scales:
- **Importance:** how much it would change or strengthen the paper's findings, and how much better the paper would be for it (high / medium / low, with a one-line reason).
- **Difficulty:** how much work it takes (low / medium / high, with a rough description such as "re-score existing outputs" or "new training runs").

Sort by importance, then by difficulty. Don't filter by deadline or feasibility: the author decides which experiments to run.

Keep a count of direct edits and REVIEW comments for the terminal summary. Don't list them in the report: the author reviews edits in the diff.


## Step 4b: Verify the PDF and the LaTeX build (after all edits)

Edits can break a paper in ways a diff doesn't show: a `%` that swallows the rest of a line, an unbalanced brace, a float that jumps pages, a reference to a label that doesn't exist. So check the build and look at the pages before writing the report.

1. **Rebuild and compare against the baseline.** Run `<skill-dir>/../_shared/scripts/check_build.sh <main>.tex <workdir>/build_after.txt` and compare it with `build_before.txt` from setup.
   - The build must succeed.
   - There must be no new errors, undefined references or citations, multiply defined labels or missing files.
   - Account for any rise in overfull boxes or any change in page count: find the cause, and fix it if your edit caused it.
2. **Check that only the intended text changed.** Extract the text layer of the pages you edited and compare it with the baseline text (`render_pages.sh --text`). Watch for:
   - text that vanished, e.g. swallowed by a `%` comment;
   - REVIEW or TODO comments leaking into the output;
   - stray braces, `??` or raw LaTeX.
3. **Look at the pages.** Render every page that contains an edit, plus its neighbours, with `render_pages.sh`, and view them. Check for:
   - broken or moved floats and missing figures;
   - text running into the margin, or odd spacing and line breaks;
   - widows created by your edits;
   - anything that looks strange compared with the baseline render.
4. **Fix or revert** any edit that broke something, then repeat the check.

The terminal summary gets one line with the result, e.g. "Build check: PDF builds; no new warnings; pages 5–7 checked visually." If something couldn't be fixed, say so clearly. Build problems are not `.tex` edits, so they do belong in the terminal summary.

## Step 5: Report

Write `reviews/<date>/structural_<scope>.html` from `assets/report_template.html`. If a file with that name already exists (a second review on the same day), append `_2`, `_3` and so on, rather than overwriting.

**What the report contains.** The report is a self-contained HTML file, built by copying `assets/report_template.html` and filling it in. Keep its `<style>` block unchanged and don't load external resources, so the file opens anywhere, offline.

**The report and the terminal summary contain only what is *not* already in the `.tex`.** The author reviews direct edits and short REVIEW comments in the diff themselves. So neither the report nor the terminal message has:
- a "What I changed" section;
- a list of edits;
- a list of mechanical fixes;
- the text or an index of REVIEW comments.

What the report does contain:
- the verdict;
- the suggestions the author still has to act on;
- the report points that `% REVIEW: See report point V-n` comments refer to, each with `id="V-n"`.

Don't open the report in a browser or launch any viewer. Just give the path; the author reads it in their editor.

**Save the snapshots for a later follow-up pass.** Once the report is written, after every edit, and before you delete the working directory:
1. Copy `<workdir>/snapshot_before/` (from Step 1) to `reviews/<date>/.snapshots/<report-stem>/before/`. Here `<report-stem>` is the report filename without `.html`, e.g. `structural_methods`.
2. Run `<skill-dir>/../_shared/scripts/snapshot_source.sh <repo-root> reviews/<date>/.snapshots/<report-stem>/after/ reviews/<date>/.snapshots/<report-stem>/before/`.

Each snapshot holds the `.tex` and `.bib` files and a checksum for each figure image. `after/REVIEW_COMMENTS.txt` lists the `% REVIEW` comments this review added.
`review-update` uses the pairs to separate the author's later revisions from the edits of this and other reviews, without git.

The report is what the author reads first, so lead with the verdict:
- the one-line thesis as each cold reader understood it (full-strength and Haiku), next to the intended one;
- a traffic light for each pyramid layer;
- the 3–5 changes that matter most.

## Step 6: Terminal summary

End with a short message:
- the report path;
- one line per pyramid layer (✅/⚠️/❌ and a phrase);
- the top issues;
- the top few suggested experiments, each with its importance and difficulty written out (e.g. "high importance, low difficulty"), and a pointer to the full ranked list in the report;
- one line with the counts waiting in the diff, not described: "N edits in scope, M mechanical fixes elsewhere, K REVIEW comments";
- the numbered **two-option questions**, each with your recommendation.

Tell the author you'll implement their answers. When they reply, make those changes following the same editing rules, append an "Author decisions" section to the report, and re-take the `after/` snapshot (same command), so your changes don't show up as the author's in a later follow-up pass. Do this only if the answers arrive in this session, before the author has edited anything else; otherwise leave the snapshots alone. If an answer settles a paper-wide convention (a name, a spelling, a term), also offer to add it to the paper-specific section of `CLAUDE.md`, so later reviews and the typo check follow it.

---

## Reference files

- `references/reviewer_briefs.md`: full briefs for every reviewer and the verifier. Read it before launching agents.
- `../_shared/references/sections/`: one guide per part of the paper (abstract and title, intro, background, methods, results, discussion, related work, conclusion, figures and captions, tables, appendix). Each gives structural and polishing checks and points to the author's repo notes. `README.md` there is the index.
- `../_shared/references/sources.md`: condensed summaries of every external writing and reviewing source the checks come from (Sasha Rush, Simon Peyton Jones, Mensh & Kording, Neel Nanda, Trott, Platt, and others). Consult it when you need a principle's full context, or to cite it in a REVIEW comment.
- `references/findings_format.md`: the format every subagent writes findings in.
- `references/editing_rules.md`: how to edit `.tex` safely and how to write REVIEW comments.
- `assets/report_template.html`: the styled HTML report skeleton. Copy it; don't restyle it.
- `../_shared/scripts/check_build.sh`, `../_shared/scripts/render_pages.sh`, `../_shared/scripts/snapshot_source.sh`: build summary, page rendering and the source snapshot for follow-up passes, shared with the other review skills.
