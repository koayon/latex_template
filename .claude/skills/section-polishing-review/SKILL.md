---
name: section-polishing-review
description: Polishing review of a single section of a LaTeX research paper covering the top of the Scientific Prose Review Pyramid - clarity and beauty of prose, notation, figures and tables, citations and LaTeX typography - using parallel specialist subagents, then editing the .tex directly (typically 10-40 clarity edits), leaving short % REVIEW comments only where the intent is ambiguous, and writing a report to reviews/<date>/. Operates on exactly one section per run. Use this whenever the user asks to polish, tighten, copy-edit, line-edit, improve the writing/clarity/flow of sentences, make a section read better, check a section's figures/captions/notation/citations, or prepare a section for submission or beta-readers - even if they don't say "polishing". For argument/story/structure issues use paper-flow-review (whole paper) or section-structural-review (one section); for a fast typo-only pass use paper-typo-check; to re-check a report after revisions, use review-update.
---

# Section Polishing Review

This skill runs a *polishing review* of one section of a paper draft: the top two layers of the Scientific Prose Review Pyramid, **clarity** and **beauty**.
It works on exactly one section per run; the author calls it section by section.

Polishing assumes the foundations are in place: a clear thesis, supported contributions, a coherent story, a sound argument. The author normally runs a structural review first.
If you spot a big structural problem, **warn about it** in the report and the terminal summary, but carry on with the polish. The author is probably already working on it.

The feedback should be **candid, concrete, specific and critical**. Imagine reading the paper aloud. Flag every sentence that feels wrong, confusing, unsupported or awkward, and every sentence you had to read twice.
Give extra weight to the title, abstract, figures and intro, because most readers see nothing else.

## The layers

| Layer | Core questions |
|-------|----------------|
| **Clarity** | Are the figures easy to understand? Is the writing confusing at any point? Is the notation simple and consistent? Are the references right? |
| **Beauty** | Is the writing engaging and evocative? Are the figures beautiful and appealing? Does the page look inviting: figures, colour, boxes, no walls of text? |

## Inputs

The argument names the one section to polish, as either:
- a file path (`paper_sections/3_methods.tex`);
- a section name ("intro", "results", "abstract").

This skill only works at the level of a single section:
- If there is no argument, or it is "paper", "all" or "whole", ask which section to polish (AskUserQuestion). Don't guess, and don't polish the whole paper in one run.
- If the argument names several sections, ask which one to start with. Tell the author that each section gets its own run, and that they can call the skill again for the next one.

Resolve names by following the main `.tex` file's `\input`/`\import`/`\include` commands. If the name is ambiguous, pick the most plausible file and say which one you picked.

**Follow-up passes.** Before starting, look in `reviews/` for an earlier `polishing_<scope>*.html` (ignore `reviews/demo/`).
If one exists, the author has usually revised since and wants progress against it, not a fresh set of renumbered findings.
That's the `review-update` skill: it re-checks every earlier item, reports what is resolved, what is left and what the revisions introduced, and keeps the IDs stable.
- If the request says "update", "second pass", "re-check", "what's left" or similar, switch to `review-update` without asking.
- If it says "fresh" or "from scratch", run this skill.
- Otherwise ask (AskUserQuestion), recommending the update. Whenever an earlier report exists, this is the usual case.

## Workflow overview

1. **Set up:** resolve the scope, detect conventions, freshen the PDF, create a working directory.
2. **Review phase:** launch the specialist subagents in parallel. They are read-only.
3. **Verification phase:** a verifier filters the findings, resolves conflicting edits and assigns an action to each one.
4. **Apply phase:** you, and only you, edit the `.tex` directly, add `% REVIEW` comments and fix the easy nits.
5. **Report:** write `reviews/<YYYY-MM-DD>/polishing_<scope>.html`, a styled, self-contained HTML page, then snapshot the source for the next pass.
6. **Terminal summary:** structural warnings, counts, and two-option questions. Implement the answers when they come back.

Only you edit files. Several agents proposing edits to the same sentence is normal. The verifier reconciles those proposals, and one writer keeps the edits coherent.

**Never run git commands.** The author does all version control. Tell subagents the same.

## Models

**Check your own model before Step 1.** Every subagent except the Haiku reader runs on the strongest available Claude model, and so do you, because you orchestrate the review and apply the edits.
- Your system prompt names the model you're running on. If you can't tell whether a more capable one is available, treat that as "can't tell" below.
- If you are **not** on the strongest model, or you can't tell, stop and ask the author (AskUserQuestion) before doing anything else: switch with `/model` and rerun, or proceed on the current model. Don't run the review on a weaker model without asking.

**Pass the model explicitly.** Launch every subagent with `model` set to the alias of your own model family (e.g. `opus` when you are an Opus model), so all reviewers match you. Don't omit it: an omitted model can fall back to a configured default subagent model that is weaker.

**The Haiku reader** is the one exception: launch `read-aloud-haiku` with `model: "haiku"`. It runs *alongside* the full-strength `read-aloud` reviewer, never instead of it. It stands in for a faster, less expert reader: sentences that trip it up are the ones most likely to lose a skimming or non-specialist reader.

---

## Step 1: Set up

1. **Scope and paper map.** Resolve the target file and list every section file in order. Read the `.aux` `\contentsline` entries to get the PDF page range of each section.
2. **Conventions.** These matter a lot in a polishing review, because a "fix" that fights the house style is a regression. Read the project's `CLAUDE.md` first: paper-wide rules live there, such as naming, spelling, venue and footnote habits, and they override anything you infer. Then fill in the rest and write it all down for the subagents:
   - **Spelling variety.** Use `CLAUDE.md` if it says. Otherwise count US vs UK spellings (-ise/-ize, colour/color, modelling/modeling) in the body text and use the majority. If the text is genuinely mixed, pick the majority and add a question asking the author to confirm.
   - **Venue and register.** Use `CLAUDE.md` if it names a target venue. Otherwise take it from `helpers/pre_writing.md`. If several venues are listed (e.g. a blog post and a conference), polish for the most formal one and add a question confirming the choice. Register depends on the venue: a conference paper means no contractions and more hand-holding for outsiders.
   - **Project terminology.** Take canonical names and capitalisation from `CLAUDE.md`, the macros file (e.g. `0__macros.tex`) and the dominant usage in the text.
   - **Line convention.** Check whether the source uses one clause per line. If it does, edits must preserve that.
   - **Citation style.** natbib (`\citet`/`\citep`), plain `\cite`, or biblatex.
   - **Cross-reference style.** `\cref` vs `Figure~\ref`.
   - **Author guidance comments** in `main.tex` and the section files, e.g. "use \emph{} for emphasis not \textit".
3. **Author intent.** If present, read `helpers/pre_writing.md` for the audience. It tells you who needs hand-holding and which terms the audience already knows.
4. **PDF freshness.** Run `make pdf` (or `latexmk -pdf -interaction=nonstopmode <main>.tex`). latexmk rebuilds only when something changed, so trust its verdict over file modification times. If the build fails, continue with the stale PDF and note that in the report. Keep the `.log`, which the LaTeX-mechanics reviewer needs.
   - **Baseline for the post-edit check:** create the working directory (next item) first. Then, after the build, run `<skill-dir>/../_shared/scripts/check_build.sh <main>.tex <workdir>/build_before.txt`, and save the text layer of the scope's pages with `<skill-dir>/../_shared/scripts/render_pages.sh --text <pdf> <first> <last> > <workdir>/text_before.txt`. Step 4b compares against these.
   - **Snapshot before editing:** run `<skill-dir>/../_shared/scripts/snapshot_source.sh <repo-root> <workdir>/snapshot_before`, where `<repo-root>` is the paper's root, the directory holding the main `.tex`. It records the source before this review touches it; the report step saves it for later follow-up passes.
5. **Working directory and date.** Use your session scratchpad directory if you have one, otherwise `mktemp -d -t polishing-review`, for the working directory and `date +%Y-%m-%d` for the report folder. Create `reviews/<date>/` if needed.

## Step 2: Review phase (parallel subagents)

Read `references/reviewer_briefs.md` and launch every applicable reviewer **in one message**.

**Reading the PDF.** Render pages with the bundled script, then view the PNGs with the Read tool:
`<skill-dir>/../_shared/scripts/render_pages.sh <pdf> <first> <last> <workdir>/pages [dpi]`.
It extracts text with `--text <pdf> <first> <last>`. It uses poppler if installed and otherwise falls back to macOS PDFKit, so it works without extra installs on a Mac. Give reviewers the script path (or render their page range for them into the working directory). If both routes fail, have reviewers use the text layer and figure image files, and say in the report's meta line that layout wasn't checked visually.

**Scratch files.** Every temporary file lives in the working directory: rendered pages, builds, backups, helper scripts. Subagents must not scatter them elsewhere. Don't make backup copies of `.tex` files; the author's git history is the undo. Delete the working directory when the report is done.

**Read-aloud readers.** `read-aloud` and `read-aloud-haiku` get the shared ground rules *minus* "load your guides" and "use both views". Their briefs say PDF only, and a verbatim paste would contradict that.

For each reviewer, give the subagent:
- the path to a shared **context file**. Write `<workdir>/context.md` once. It holds the scope file and its PDF page range, the paper map, the main `.tex` path, the conventions from `CLAUDE.md` (and anything you inferred), and which helper files exist. Every reviewer reads it, so that information isn't pasted eight times;
- its brief, pasted in full;
- the absolute paths of the relevant **section guides** from `../_shared/references/sections/` (see the index in `README.md` there):
  - `prose` gets the guide for the section under review;
  - `figures-tables` gets `figures_and_captions.md` and `tables.md`;
  - `references-citations` gets `related_work.md`;
  - reviewers of the abstract get `abstract.md`.

  Each subagent reads its guides' *polishing checks* and the repo notes they list;
- the scope file and its PDF page range;
- the paper map;
- the conventions you detected;
- its findings path, `<workdir>/<reviewer-id>.md`;
- the path to `references/findings_format.md`;
- these instructions:
  - "Read-only: do not edit repository files and do not run git."
  - "Quote exact original text and give file:line for every finding."

| id | Runs when | Focus |
|----|-----------|-------|
| `prose` | always | Sentence- and paragraph-level clarity: reread flags, wordiness, vague words, the naked "this", passive voice, hedging, terminology drift. Proposes concrete rewrites. |
| `read-aloud` | always | Reads only the PDF pages of the scope, as a newcomer reading aloud. Records raw reactions, stumbles, rhythm, boredom and confusion. |
| `read-aloud-haiku` | always | Same brief as `read-aloud`, run on Haiku (see Models). A second, less expert read of the same pages. |
| `terminology-notation` | always | Terms and notation defined before use and used consistently, symbols never overloaded, macros, maths typography. |
| `figures-tables` | if the scope contains floats or refers to them | Looks at the images themselves and the captions: takeaway-first captions, captions that stand alone, colour, axes, legibility, booktabs, significant figures. |
| `references-citations` | always | Missing citations, the right citation command, how citations read in the prose, hygiene of the bibliography entries the scope cites. |
| `beauty-layout` | always | Engagement, openings, rhythm; on the PDF: page appearance, balance of figures to text, widows, overfull boxes, emphasis. |
| `latex-mechanics` | always | ChkTeX and log warnings, spacing, quotes, `\emph`, labels, `??`, other typographic nits. |
| `whole-paper-context` | always | Reads the whole paper: whether terms, numbers, notation and phrasing in the section match the rest; repeated sentences across sections; whether the section's register matches. |

If the section is an appendix, the `prose` reviewer keeps to clarity and skips line-level beauty.

## Step 3: Verification phase

When every reviewer has finished, launch **one** verifier with the `verifier` brief. It:
- **filters** out findings that are wrong, that fight the house conventions, that change the meaning, or that are pure taste with no reader benefit;
- **resolves conflicts** where several reviewers propose different edits to the same text;
- **assigns actions** (below);
- **collects structural warnings** from the reviewers' out-of-lane notes;
- writes `<workdir>/verified.md`.

## Step 4: Apply phase (you do this)

Read `verified.md` and `references/editing_rules.md`, then apply the actions:

- **`edit`**: make the change directly. Direct editing is the default in a polishing review: if you know what the better text is and what the author meant, just make the change.
  - That includes sentence rewrites, splitting long sentences, reordering clauses, tightening and cuts, as well as the small fixes: throat-clearing, the naked "this", "utilize" → "use", `\citep`/`\citet`, `~\ref`, canonical terms, and caption first sentences that state the takeaway.
  - Expect roughly **10–40 direct edits per section**. Typos have usually been fixed already, so these are mostly clarity and concision edits. Fewer is fine for a section that is already clean; don't manufacture edits.
- **`review-comment`**: use this *only* when you're not sure how to make the edit, or when what the author meant to say is ambiguous. Figure image changes are also comments, because the author edits figures.
  - Keep comments to 1–2 lines.
  - If an issue needs more explanation than that, put the explanation in the report as a numbered point, and leave only `% REVIEW: See report point V-n` in the `.tex`. Each issue's explanation lives in exactly one place, never both.
- **`question`**: a two-option choice for the author. Collect these for the terminal.
- **`nit-report`**: a nit that is not easy to fix safely. List it at the bottom of the report.

**Edits that need confirming.** If an edit is right *given* a fact only the author can confirm (e.g. "this component is new", or "these two numbers refer to the same setting"), make the edit and put a one-line `% REVIEW: Edit assumes X; please confirm.` directly above it. That is the only way to flag an applied edit, because the report doesn't describe edits.

**Number report points consecutively.** The verifier's `F-n` IDs are internal working numbers, with gaps wherever findings became direct edits or short comments. Before inserting any pointer comments:
1. Decide which findings become report points.
2. Renumber them `V-1, V-2, … V-n` in the order they appear in the report.
3. Use those final numbers in the `% REVIEW: See report point V-n` pointers and in every in-report link.

The author should never see a gap in the numbering.

**Scope.** Mechanical convention fixes can be made anywhere in the paper, not just in the scope: naming and capitalisation from `CLAUDE.md`, spelling variety, `~\ref` and the like. They show up in the diff, so don't list them in the report. Anything outside the scope that is *not* mechanical goes in the report under "Outside scope, for you to decide", and the `.tex` is left untouched.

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

Write `reviews/<date>/polishing_<scope>.html` from `assets/report_template.html`. If a file with that name already exists, append `_2`, `_3` and so on, rather than overwriting.

**What the report contains.** The report is a self-contained HTML file, built by copying `assets/report_template.html` and filling it in. Keep its `<style>` block unchanged and don't load external resources, so the file opens anywhere, offline.

**The report and the terminal summary contain only what is *not* already in the `.tex`.** The author reviews direct edits and short REVIEW comments in the diff themselves. So neither the report nor the terminal message has:
- a "What I changed" section;
- a list of edits;
- a list of mechanical fixes;
- the text or an index of REVIEW comments.

What the report does contain:
- the summary and structural warnings;
- the suggestions the author still has to act on;
- the report points that `% REVIEW: See report point V-n` comments refer to, each with `id="V-n"`.

Don't open the report in a browser or launch any viewer. Just give the path; the author reads it in their editor.

**Save the snapshots for a later follow-up pass.** Once the report is written, after every edit, and before you delete the working directory:
1. Copy `<workdir>/snapshot_before/` (from Step 1) to `reviews/<date>/.snapshots/<report-stem>/before/`. Here `<report-stem>` is the report filename without `.html`, e.g. `polishing_introduction`.
2. Run `<skill-dir>/../_shared/scripts/snapshot_source.sh <repo-root> reviews/<date>/.snapshots/<report-stem>/after/ reviews/<date>/.snapshots/<report-stem>/before/`.

Each snapshot holds the `.tex` and `.bib` files and a checksum for each figure image. `after/REVIEW_COMMENTS.txt` lists the `% REVIEW` comments this review added.
`review-update` uses the pairs to separate the author's later revisions from the edits of this and other reviews, without git.

## Step 6: Terminal summary

Give:
- the report path;
- any **structural warnings**, first and short;
- one line with the counts waiting in the diff, not described: "N edits in scope, M mechanical fixes elsewhere, K REVIEW comments", plus the number of remaining nits in the report;
- the 3–5 most impactful polish points;
- the numbered two-option questions, each with your recommendation.

When the author answers, implement the answers. If an answer settles a paper-wide convention (a name, a spelling, a term), offer to add it to the paper-specific section of `CLAUDE.md`. Then append an "Author decisions" section to the report, and re-take the `after/` snapshot (same command), so your changes don't show up as the author's in a later follow-up pass. Do this only if the answers arrive in this session, before the author has edited anything else; otherwise leave the snapshots alone.

---

## Reference files

- `references/reviewer_briefs.md`: the briefs, including the full polishing checklists. Read it before launching agents.
- `../_shared/references/sections/`: one guide per part of the paper (abstract and title, intro, background, methods, results, discussion, related work, conclusion, figures and captions, tables, appendix). Each has structural and polishing checks, plus pointers to the author's repo notes. `README.md` there is the index.
- `../_shared/references/sources.md`: condensed summaries of the external writing sources the checks come from (Cochrane, Gleave, Tao, Nielsen, Mensh & Kording, Neel Nanda, and others). Use it for a principle's full context, or to cite it in a REVIEW comment.
- `references/findings_format.md`: the format every subagent writes findings in.
- `references/editing_rules.md`: how to edit `.tex` safely and the REVIEW comment format.
- `assets/report_template.html`: the styled HTML report skeleton. Copy it; don't restyle it.
- `../_shared/scripts/check_build.sh`, `../_shared/scripts/render_pages.sh`, `../_shared/scripts/snapshot_source.sh`: build summary, page rendering and the source snapshot for follow-up passes, shared with the other review skills.
