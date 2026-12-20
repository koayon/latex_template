---
name: paper-flow-review
description: Paper-level structural review of a whole LaTeX paper - how the sections fit together and flow - covering thesis, contributions, story, cross-section structure and flow, plus a light claim-to-evidence check. Uses a few parallel reviewer subagents, directly fixes connective tissue (transitions, signposting, forward references), leaves short % REVIEW comments for bigger changes such as reordering or moving content, and writes a report to reviews/<date>/ with a paper map and the sections worth a deeper review. Use this whenever the user asks for a structural, big-picture, high-level, flow or storyline review of the whole paper, asks whether the paper hangs together or its sections are in the right order, or wants beta-reader or Reviewer-2 feedback on the paper as a whole - even if they don't say "flow". For deep review of a single section use section-structural-review; for polish of a single section, section-polishing-review; for typos, paper-typo-check; to re-check a report after revisions, review-update.
---

# Paper Flow Review

This skill runs a *paper-level structural review*: it looks at the paper as one argument and asks whether the sections add up to it.
It is deliberately **wide and shallow**.
It reads everything, but it spends its attention on the seams between sections, the order and job of each section, and whether the headline story is told consistently and backed somewhere in the body.
It does not audit each section's internals; `section-structural-review` does that, one section at a time.

The idea behind it: the most expensive structural problems are the ones that cut across sections.
A thesis the conclusion forgets, a result that arrives before its method, a concept used two sections before it is defined, a contribution that no experiment supports.
You can't see these from inside any one section, and fixing them first saves wasted polishing and wasted section-level review.

## The pyramid, at paper level

| # | Layer | Paper-level questions |
|---|-------|----------------|
| 1 | **Thesis** | Is there one clear takeaway? Is the whole paper organised around getting the reader to believe it? |
| 2 | **Contributions** | Do the title, abstract, intro and conclusion express the same 2–4 contributions? Does every section serve at least one of them? |
| 3 | **Story** | Do the abstract, intro, Figure 1 and conclusion tell the same complete story (Context → Problem → Solution → Evidence → Implications)? |
| 4a | **Architecture** | Is each section doing its job, and only its job? Are the sections in the right order, with the right amount of space, and the right split between main text and appendix? |
| 4b | **Flow** | Does each section hand over to the next? Does the reader always know why they are reading this section? Are promises made early kept later? |
| 5 | **Headline evidence** (light) | Is every headline claim backed by some section, figure or table, at a strength that matches it? |

Layer 5 is intentionally light: a claim → evidence map for the headline claims, not a full soundness audit.
No statistics audit, no adversarial red-team, no per-paragraph claim inventory.
If the map exposes a section whose soundness looks shaky, recommend a deep `section-structural-review` of that section instead of auditing it here.

Clarity and beauty belong to the polishing review. Mention them only when a clarity problem hides a structural one.

The feedback should be **candid, high-leverage and inspiring**. The most useful thing for the author to learn is whether the paper, read as a whole, delivers its thesis, and where the route through it breaks.

## Inputs

This skill always reviews the whole paper. The argument, if any, adds focus notes, such as "main body only", "focus on the results → discussion hand-over", or "I've just reordered sections 4 and 5".
Pass focus notes to every reviewer.

If the user asks for a *structural* review of a named section, that's `section-structural-review`, not this skill. Say so and switch. It takes one section per run, so if they name several, suggest running it on each in turn.

Find the section files by reading the main `.tex` file (usually `main.tex`) and following its `\input`/`\import`/`\include` commands.
The appendix is in scope for placement questions (what belongs in the main text versus the appendix, and whether main-text pointers into the appendix land), but not for close reading.

**Follow-up passes.** Before starting, look in `reviews/` for an earlier `flow_paper*.html` (ignore `reviews/demo/`).
If one exists, the author has usually revised since and wants progress against it, not a fresh set of renumbered findings.
That's the `review-update` skill: it re-checks every earlier item, reports what is resolved, what is left and what the revisions introduced, and keeps the IDs stable.
- If the request says "update", "second pass", "re-check", "what's left" or similar, switch to `review-update` without asking.
- If it says "fresh" or "from scratch", run this skill.
- Otherwise ask (AskUserQuestion), recommending the update. Whenever an earlier report exists, this is the usual case.

## Workflow overview

1. **Set up:** map the paper, gather author intent, make sure the PDF is current, record a build baseline, and create a working directory.
2. **Review phase:** launch the four reviewer subagents and the two cold readers in parallel. They only read; none of them edits files.
3. **Verification phase:** one verifier subagent filters, deduplicates and triages all findings.
4. **Apply phase:** you, and only you, make the light edits and add `% REVIEW` comments.
5. **Post-edit check:** rebuild and look at the edited pages.
6. **Report:** write `reviews/<YYYY-MM-DD>/flow_paper.html`, a styled, self-contained HTML page, then snapshot the source for the next pass.
7. **Terminal summary:** headline verdict, which sections deserve a deep review next, and two-option questions for the author. Implement the answers when they come back.

That's seven subagents in total (six reviewers, one of them on Haiku, and a verifier), about half the size of a deep structural review.
Only the orchestrator (you) edits files. Parallel agents editing the same `.tex` files would clobber each other.

**Never run git commands.** No commits, stashes, checkouts or branches. The author manages version control. Tell subagents the same.

## Models

**Check your own model before Step 1.** Every subagent except the Haiku reader runs on the strongest available Claude model, and so do you, because you orchestrate the review and apply the edits.
- Your system prompt names the model you're running on. If you can't tell whether a more capable one is available, treat that as "can't tell" below.
- If you are **not** on the strongest model, or you can't tell, stop and ask the author (AskUserQuestion) before doing anything else: switch with `/model` and rerun, or proceed on the current model. Don't run the review on a weaker model without asking.

**Pass the model explicitly.** Launch every subagent with `model` set to the alias of your own model family (e.g. `opus` when you are an Opus model), so all reviewers match you. Don't omit it: an omitted model can fall back to a configured default subagent model that is weaker.

**The Haiku cold reader** is the one exception: launch `cold-reader-haiku` with `model: "haiku"`. It runs *alongside* the full-strength `cold-reader`, never instead of it. It stands in for a faster, less expert reader: where it misreads the paper or can't state the thesis, the paper is leaning on reader effort or expertise.

---

## Step 1: Set up

1. **Paper map.** List the main-body and appendix section files in order, with each file's `\section` and `\subsection` titles.
   - If a compiled `.aux` exists, read its `\contentsline` entries. They give each section's starting page in the PDF.
   - Note which floats (figures and tables) live in which section file, and their labels.

2. **Author intent (helpers).** If there's a `helpers/` directory, note which of these exist *and have real content*. Template placeholders or bare HTML comments don't count.
   - `pre_writing.md`: the most important file. It holds the intended thesis, target audience, problem-based narrative, the belief and behaviour change the author wants, venue and deadline.
   - `outline.md`: the intended structure. This matters more here than in any other review.
   - `structured_notes.md` (or a misspelt variant such as `strctured_notes.md`), `raw_notes.md`: things the author meant to say.
   - `figures_and_charts.md`: the intended purpose of each figure.
   - `related_work.md`, `strong_inference.md`: useful context for the headline-evidence check.

   Also read the project's `CLAUDE.md`, if there is one. It holds paper-wide conventions (naming, spelling, target venue, author habits), and they override anything you would otherwise infer. Pass the relevant ones to every reviewer.
   - If `pre_writing.md` lists several venues and `CLAUDE.md` doesn't choose between them, review for the most formal one and add a question confirming the choice.

3. **Working directory.** Use your session scratchpad directory if you have one, otherwise `mktemp -d -t flow-review`. Write the path down. Every subagent writes its findings file there, and every scratch file (rendered pages, builds, helper scripts) lives there. Delete it once the report is written.

4. **PDF freshness and build baseline.** Run `<skill-dir>/../_shared/scripts/check_build.sh <main>.tex <workdir>/build_before.txt`. It runs `make pdf` if the makefile has that target, otherwise latexmk, and records errors, undefined references and citations, duplicate labels, overfull and underfull boxes, missing files and page count.
   - If the build fails, carry on with the stale PDF and say so in the report.
   - Save the full text layer as a baseline: `<skill-dir>/../_shared/scripts/render_pages.sh --text <pdf> 1 <last-page> > <workdir>/text_before.txt`.
   - **Snapshot before editing:** run `<skill-dir>/../_shared/scripts/snapshot_source.sh <repo-root> <workdir>/snapshot_before`, where `<repo-root>` is the paper's root, the directory holding the main `.tex`. It records the source before this review touches it; the report step saves it for later follow-up passes.

5. **Section skim file.** Write `<workdir>/skim.md`: for each section and subsection, its title, its PDF page, the first sentence of its first paragraph and the last sentence of its last paragraph. Extract these from the `.tex` (skip `%` comment lines). Several reviewers use this; building it once saves them each doing it.

6. **Date.** `date +%Y-%m-%d` gives the report folder, `reviews/<date>/`. Create it if needed.

## Step 2: Review phase (parallel subagents)

Read `references/reviewer_briefs.md`. It holds the full brief for each reviewer: what to read, how deep to go, which checks to run and which sources the checks come from.

Launch all six reviewers **in a single message**, so they run concurrently.

**Reading the PDF.** Render pages with the bundled script, then view the PNGs with the Read tool:
`<skill-dir>/../_shared/scripts/render_pages.sh <pdf> <first> <last> <workdir>/pages [dpi]`.
It extracts text with `--text <pdf> <first> <last>`. It uses poppler if installed and otherwise falls back to macOS PDFKit. If both routes fail, have reviewers use the text layer and the figure image files, and say in the report's meta line that layout wasn't checked visually.

Don't make backup copies of `.tex` files; the author's git history is the undo.

Write a shared **context file**, `<workdir>/context.md`, once. It holds:
- the paper map (files, section titles, PDF page ranges, floats and their labels);
- the main `.tex` path and the PDF path;
- the conventions from `CLAUDE.md`, plus anything you inferred;
- which helper files exist;
- the focus notes, if any;
- the paths of `skim.md` and the render script.

For each reviewer, give the subagent:
- the path to `context.md`;
- the reviewer's brief, pasted in full from `reviewer_briefs.md`, together with the shared ground rules at the top of that file. The two cold readers get the ground rules *minus* "load your guides" and "use both views", because its brief says PDF only;
- the absolute paths of the **section guides** its brief names, from `../_shared/references/sections/` (index at `../_shared/references/sections/README.md`). Tell it to read those guides, and the repo notes each guide lists, before reviewing. It should use the *structural* half of each guide, at paper level;
- the findings file to write, `<workdir>/<reviewer-id>.md`;
- the path to `references/findings_format.md`, which the subagent must follow;
- these instructions:
  - "Do not edit any file in the repository. Do not run git. Write only to your findings file."
  - "Quote the exact original text for anything you point at, and give `file:line`."
  - "This is a paper-level review. Read closely at section boundaries (openings, closings, headers, the first sentence of each paragraph, figure captions) and skim section interiors. Don't report within-paragraph issues unless they break the paper-level argument."

Reviewer roster:

| id | Focus |
|----|-------|
| `cold-reader` | Reads *only the PDF*: the figures test, the one-line thesis as understood, and a log of where the route through the paper broke (sections that came out of nowhere, where they'd stop reading). |
| `cold-reader-haiku` | Same brief as `cold-reader`, run on Haiku (see Models). A second, less expert first read. |
| `thesis-evidence` | Layers 1, 2 and light 5: intended vs actual thesis, one core idea, the contributions list, and the claim → evidence map with orphan claims and orphan material. |
| `story` | Layer 3: whether the title, abstract, intro, Figure 1 and conclusion tell one complete story, with the same terms and headline numbers. |
| `architecture` | Layer 4a: page map, each section's job, section order, outline vs actual, the dependency graph, space budget and the main-text / appendix split. |
| `flow` | Layer 4b: the seams — how each section opens and closes, transitions and signposting, forward references, promises kept, zig-zag, and cross-section terminology. |

## Step 3: Verification phase

Once every reviewer has finished, launch **one** verifier subagent with the `verifier` brief from `references/reviewer_briefs.md`. Give it the working directory and the paper paths.

The verifier guards the author's time. It applies the critique filters:
- **correct**: the problem really exists, and the paper, appendix or footnotes don't already address it;
- **material**: it affects the paper-level argument or the reader's ability to follow it;
- **not rote**: it isn't a stock objection raised without context;
- **paper-level**: section-internal issues are handed over to a deep section review, not dropped silently.

It merges duplicates across reviewers, ranks what survives, assigns each finding an action, and writes `<workdir>/verified.md`.

## Step 4: Apply phase (you do this)

Read `verified.md` and `references/editing_rules.md`. Then apply the actions.

This skill edits **lightly**. Paper-level fixes usually mean moving, cutting or reordering content, and those are the author's calls. What you *do* fix directly is the connective tissue:

- **`edit`**: only for these kinds of change, and only when the fix and the author's meaning are both clear:
  - a missing or weak **transition** between sections or subsections (a sentence that says why the reader is moving on and what comes next);
  - a **section opening** that doesn't tell the reader why they're about to read it, or a **section closing** that doesn't say what they now know;
  - a missing **forward reference**, e.g. adding "(\Cref{sec:results})" to a contribution bullet, or a pointer from a claim to the figure that supports it. Check the label exists first;
  - a **backward reference** that helps a reader who skipped ahead, where a concept is reused far from its definition;
  - **signposting** that is wrong or stale, e.g. "in the next section" when the next section is something else, or a roadmap sentence that lists sections in the wrong order;
  - **mechanical convention fixes** from `CLAUDE.md` (naming, capitalisation, spelling variety), anywhere in the paper. They show up in the diff, so don't list them in the report.
- **`review-comment`**: everything else that has a natural location — reordering sections or paragraphs, moving content between sections or to the appendix, cutting orphan material, a headline number that disagrees with its table, a claim stronger than its evidence, a section doing another section's job.
  - Keep each comment to 1–2 lines.
  - If an issue needs more explanation, write it as a numbered point in the report and leave only `% REVIEW: See report point V-n` in the `.tex`.
  - Each issue's explanation lives in exactly one place: the `.tex` comment or the report, never both.
- **`question`**: a genuine either/or decision for the author, e.g. "Put the case study before or after the quantitative results?". Collect these for the terminal summary.
- **`report-only`**: paper-level observations with no single natural location (the thesis gap, the space budget, the claim → evidence map), paper-level experiment gaps, and the list of sections to review in depth next.

**Edits that need confirming.** If an edit is right *given* a fact only the author can confirm, make the edit and put a one-line `% REVIEW: Edit assumes X; please confirm.` directly above it.

**Number report points consecutively.** The verifier's `F-n` IDs have gaps wherever findings became edits or short comments. Before inserting pointer comments:
1. Decide which findings become report points.
2. Renumber them `V-1, V-2, … V-n` in the order they appear in the report.
3. Use those final numbers in the `% REVIEW: See report point V-n` pointers and in every in-report link.

**Paper-level experiment gaps.** Only list experiments that fill a hole in the paper's overall argument: a headline claim with no supporting result, a contribution that no section evaluates, or a comparison the intro promises and the results never deliver. Rank each entry on two separate scales:
- **Importance:** how much it would strengthen the paper's overall argument (high / medium / low, with a one-line reason).
- **Difficulty:** how much work it takes (low / medium / high, with a rough description such as "re-score existing outputs" or "new training runs").

Sort by importance, then difficulty. Don't filter by deadline or feasibility. Section-level experiments (extra ablations, statistics, controls within one result) belong to `section-structural-review`; don't list them here.

Keep a count of direct edits and REVIEW comments for the terminal summary. Don't list them in the report: the author reviews edits in the diff.

## Step 5: Verify the PDF and the LaTeX build (after all edits)

Edits can break a paper in ways a diff doesn't show: a `%` that swallows the rest of a line, an unbalanced brace, a float that jumps pages, a reference to a label that doesn't exist. So check the build and look at the pages before writing the report.

1. **Rebuild and compare against the baseline.** Run `<skill-dir>/../_shared/scripts/check_build.sh <main>.tex <workdir>/build_after.txt` and compare it with `build_before.txt`.
   - The build must succeed.
   - There must be no new errors, undefined references or citations, multiply defined labels or missing files.
   - Account for any rise in overfull boxes or any change in page count: find the cause, and fix it if your edit caused it.
2. **Check that only the intended text changed.** Extract the text layer again and compare it with `text_before.txt`. Watch for:
   - text that vanished, e.g. swallowed by a `%` comment;
   - REVIEW or TODO comments leaking into the output;
   - stray braces, `??` or raw LaTeX.
3. **Look at the pages.** Render every page that contains an edit, plus its neighbours, and view them. Check for broken or moved floats, missing figures, text running into the margin, odd spacing, and widows created by your edits. Transitions and forward references add lines, so watch for floats that got pushed to a later page.
4. **Fix or revert** any edit that broke something, then repeat the check.

The terminal summary gets one line with the result, e.g. "Build check: PDF builds; no new warnings; pages 3, 6–7 and 9 checked visually." If something couldn't be fixed, say so clearly.

## Step 6: Report

Write `reviews/<date>/flow_paper.html` from `assets/report_template.html`. If a file with that name already exists (a second review on the same day), append `_2`, `_3` and so on, rather than overwriting.

Copy the template and fill it in. Keep its `<style>` block unchanged and don't load external resources, so the file opens anywhere, offline.

**The report and the terminal summary contain only what is *not* already in the `.tex`.** The author reviews direct edits and short REVIEW comments in the diff. So neither has a "What I changed" section, a list of edits or mechanical fixes, or the text or an index of REVIEW comments.

What the report does contain:
- the verdict: both cold readers' one-line theses (full-strength and Haiku) next to the intended one, and a traffic light for each layer;
- the 3–5 changes that matter most;
- the **paper map**: the page map, the section dependency sketch and the section-level skim, so the author can see the paper's shape at a glance;
- the **claim → evidence map** for the headline claims;
- the report points that `% REVIEW: See report point V-n` comments refer to, each with `id="V-n"`;
- paper-level experiment gaps, if any;
- **where to go deeper**: the sections that would benefit most from a `section-structural-review`, each with a one-line reason, and a hand-over list for the polishing review.

Don't open the report in a browser or launch any viewer. Just give the path; the author reads it in their editor.

**Save the snapshots for a later follow-up pass.** Once the report is written, after every edit, and before you delete the working directory:
1. Copy `<workdir>/snapshot_before/` (from Step 1) to `reviews/<date>/.snapshots/<report-stem>/before/`. Here `<report-stem>` is the report filename without `.html`, e.g. `flow_paper`.
2. Run `<skill-dir>/../_shared/scripts/snapshot_source.sh <repo-root> reviews/<date>/.snapshots/<report-stem>/after/ reviews/<date>/.snapshots/<report-stem>/before/`.

Each snapshot holds the `.tex` and `.bib` files and a checksum for each figure image. `after/REVIEW_COMMENTS.txt` lists the `% REVIEW` comments this review added.
`review-update` uses the pairs to separate the author's later revisions from the edits of this and other reviews, without git.

## Step 7: Terminal summary

End with a short message:
- the report path;
- one line per layer (✅/⚠️/❌ and a phrase);
- the top issues;
- paper-level experiment gaps, if any, each with its importance and difficulty written out;
- the sections to review in depth next, in priority order, with the command to run (e.g. "/section-structural-review results");
- one line with the counts waiting in the diff, not described: "N edits, M mechanical fixes, K REVIEW comments";
- the build-check line from Step 5;
- the numbered **two-option questions**, each with your recommendation.

Tell the author you'll implement their answers. When they reply, make those changes following the same editing rules, rerun the Step 5 check, append an "Author decisions" section to the report, and re-take the `after/` snapshot (same command), so your changes don't show up as the author's in a later follow-up pass. Do this only if the answers arrive in this session, before the author has edited anything else; otherwise leave the snapshots alone. If an answer settles a paper-wide convention (a name, a term, a section order), also offer to add it to the paper-specific section of `CLAUDE.md`, so later reviews follow it.

---

## Reference files

- `references/reviewer_briefs.md`: full briefs for every reviewer and the verifier. Read it before launching agents.
- `../_shared/references/sections/`: one guide per part of the paper. Reviewers use the structural checks, at paper level. `README.md` there is the index.
- `../_shared/references/sources.md`: condensed summaries of the external writing and reviewing sources the checks come from. Consult it when you need a principle's full context.
- `references/findings_format.md`: the format every subagent writes findings in.
- `references/editing_rules.md`: how to edit `.tex` safely, which edits this skill makes, and how to write REVIEW comments.
- `../_shared/scripts/check_build.sh`, `../_shared/scripts/render_pages.sh`, `../_shared/scripts/snapshot_source.sh`: build summary, page rendering and the source snapshot for follow-up passes, shared with the other review skills.
- `assets/report_template.html`: the styled HTML report skeleton. Copy it; don't restyle it.
