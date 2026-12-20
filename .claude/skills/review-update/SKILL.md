---
name: review-update
description: Follow-up pass on an existing paper-review report (paper-flow-review, section-structural-review or section-polishing-review) after the author has revised the paper. Re-checks every earlier finding, question and experiment against the current .tex, marks each Resolved, Improved, Open, Regressed or Settled, finds issues the revisions introduced, makes the edits the original review would, and writes a new report to reviews/<date>/ that opens with a "Progress since the last pass" table and shows previous → now for every verdict and point. Use this whenever the user says they have addressed or revised after a review and wants it checked again, asks for a second or third pass or an updated or refreshed review, asks what is left from a review or how their progress compares with a flow, structural or polishing review, or reruns one of those reviews on a scope that already has a report - even if they don't say "update". For a first review of a scope use the original skill.
---

# Review Update

This skill runs a *follow-up pass* on a review report that already exists.
The author has read a flow, structural or polishing report, answered its questions and revised the paper.
Now they want to know three things: what their revisions fixed, what is left, and whether the revisions introduced anything new.

A fresh review answers a different question.
It re-derives every finding from scratch and renumbers them, which leaves the author to cross-reference two long reports by hand.
A follow-up pass carries the earlier report forward instead:
- every earlier item keeps its ID and gets a status;
- the verdict shows how each layer moved;
- the new report opens with a progress table the author can read in a minute.

It works for all three report-writing review skills:

| Review type | Original skill | Report file | Scope |
|---|---|---|---|
| Flow | `paper-flow-review` | `flow_paper.html` | whole paper |
| Structural | `section-structural-review` | `structural_<scope>.html` | one section |
| Polishing | `section-polishing-review` | `polishing_<scope>.html` | one section |

The original skill remains the authority on *what* to review and *how* to edit.
This skill adds two things: *how to compare against the last pass* and *how to present progress*.
So you read the original skill's files throughout. Except for the shared scripts, they live in `../<original-skill>/` relative to this skill's directory:
- `SKILL.md`: its edit scope, report rules and terminal summary;
- `references/editing_rules.md`: how to edit the `.tex`;
- `references/reviewer_briefs.md`: reader briefs and the verifier's critique filters;
- `references/findings_format.md`;
- `assets/report_template.html`: the report skeleton and its `<style>` block;
- `../_shared/scripts/check_build.sh`, `../_shared/scripts/render_pages.sh`, `../_shared/scripts/snapshot_source.sh`.

Where this skill and the original differ (setup, numbering, report naming, what the report shows), this skill wins.
In particular, ignore the original's "Follow-up passes" paragraph: you are already in the follow-up pass.

**Never run git.** No diffs, commits, stashes or checkouts: the author manages version control.
Source snapshots (Step 2) are how this skill sees what changed.

## Status vocabulary

Every tracked item gets exactly one status, judged against **what the item asked for**, not against whether the text moved.
- A reworded sentence that keeps the overclaim is still Open.
- A passage that was cut, taking the problem with it, is Resolved.

| Status | Badge | Meaning |
|---|---|---|
| ✅ Resolved | `b-green` | The issue is gone. |
| ◐ Improved | `b-blue` | Real progress, but something specific is left. |
| ○ Open | `b-orange` | Unchanged or nearly so. |
| ⤺ Regressed | `b-red` | Worse than at the last pass, or an earlier fix has been undone. |
| ✔ Settled | `b-grey` | The author decided to keep it as it is. Record the decision and stop chasing it. |
| ✗ Withdrawn | `b-grey` | On re-reading, the earlier finding was wrong. Say so plainly; don't dress it up as the author's fix. |
| 🆕 New | `b-grey` | Introduced by the revisions. These get new IDs (below). |

The badge classes already exist in the shared `<style>` block of all three templates, so the report needs no new CSS.

## IDs stay stable

In a follow-up pass, stable IDs matter more than gap-free numbering, for two reasons:
- `% REVIEW: See report point V-n` pointers in the `.tex` must keep resolving;
- the author thinks of items by their IDs ("I've done V-3").

This deliberately overrides the original skills' rule about consecutive numbering. So:
- **Never renumber or reuse** an earlier `V-n`, `N-n` or `Qn`, even when it is resolved.
- **Earlier `N-n` items** from a previous follow-up pass are tracked exactly like `V-n` items. They move into Report points under their layer, keeping their IDs. The "New from the revisions" section only holds this pass's new items.
- **New issues** found in this pass become `N-n`, continuing after the highest `N` in the previous report (`N-1` if it had none).
- **New questions** continue the `Q` numbering.
- Suggested experiments aren't referenced from the `.tex`, so they can be re-sorted and renumbered by importance as usual.

## Models

Same rule as the original skills: check your own model before Step 1.
- Every subagent except the Haiku reader runs on the strongest available Claude model, passed explicitly as `model`. You do too.
- If you are not on the strongest model, or can't tell, ask the author before going further: switch with `/model`, or proceed.
- The Haiku reader runs *alongside* its full-strength counterpart, never instead of it.

---

## Step 1: Set up

1. **Review type and scope.** Take both from the request ("update the flow review", "second pass on the methods polish").
   - If the type is unclear, look at which reports exist in `reviews/` for that scope.
   - If more than one fits, ask (AskUserQuestion).
   - Section scopes resolve to files exactly as in the original skill.
2. **Find the previous report.** It is the most recent `reviews/<date>/<type>_<scope>*.html`, taking the latest date and then the highest `_n` suffix. Ignore `reviews/demo/`.
   - The previous report may itself be a follow-up pass. That's fine: the chain continues.
   - If there is no previous report, there is nothing to update. Say so and offer the original skill.
3. **Read the previous report in full**, including collapsed `<details>` and the Author decisions section. Note:
   - its date;
   - whether it was a first pass or a follow-up (its meta line says);
   - its reviewers.
4. **Read the original skill's files** (listed above), the project's `CLAUDE.md` and, if it has real content, `helpers/pre_writing.md`.
5. **Working directory, date and build baseline.**
   - Use your session scratchpad, otherwise `mktemp -d -t review-update`.
   - `<repo-root>` below means the paper's root, the directory holding the main `.tex` file.
   - `date +%Y-%m-%d` gives the report folder.
   - Run `<this-skill-dir>/../_shared/scripts/check_build.sh` into `<workdir>/build_before.txt`.
   - Save the text layer of the scope's pages with `render_pages.sh --text`.

## Step 2: Work out what changed

1. **Split the changes.** Run:

   `python3 <this-skill-dir>/scripts/changes_since.py <repo-root> <previous-report.html> <workdir>/changes <this-skill-dir>/../_shared/scripts/snapshot_source.sh`

   Each review saves a `before/` and an `after/` snapshot next to its report, under `reviews/<date>/.snapshots/<report-stem>/`. Starting from the previous report's `after/`, the script walks every later review of any type in time order. It writes:
   - `changes/now/`: the current source, before this pass edits anything. Step 7 saves it as this pass's `before/`.
   - `changes/author.diff`: the **author's** revisions, with two known exceptions. It also includes answer edits a review made in a later session, which the previous report's Author decisions section records. And it includes edits by later reviews that have no snapshots, which `summary.txt` lists. Check both before crediting a change to the author.
   - `changes/reviews.diff`: edits made by reviews that ran in between, e.g. a structural review of one section between two flow passes. They are not the author's work: don't credit them to the author, and don't re-review them as new text.
   - `changes/summary.txt`: changed files per segment, regenerated figure images (from the `FIGURES.sha1` checksums), and later reports that have no snapshots.
2. **Read the intervening reports** that `summary.txt` lists. Their findings may bear on your ledger items. For example, a section review might have found that the Methods misdescribe the protocol behind a flow point. Cite them where they do ("the 5 Oct related-work review found …").
3. **No snapshot.** If the previous report predates snapshots, the script exits with status 2 and leaves `author.diff` empty. Then:
   - re-locate each ledger item by its quoted text;
   - re-read the scope in full;
   - treat changes inside the scope of a later report *without snapshots* as possibly that review's, and describe them neutrally ("§4.1 now says …") rather than crediting anyone. Later reviews that do have snapshots are still separated out in `reviews.diff`;
   - say in the report's meta line that changes were inferred from the quoted passages, not from a snapshot.
4. **The author's answers.** Collect them from:
   - the previous report's Author decisions section;
   - this conversation;
   - any reply the author wrote into or next to a `% REVIEW` comment;
   - the author's `% TODO` comments in scope.

   Some answers will not have been implemented yet, e.g. when the author answered after the session ended. Implementing those is part of this pass (Step 4).

   TODOs are statements of intent ("Your TODO under Table 1 agrees it should be softened"). Cite them where they bear on an item, but never edit or delete them.
5. **Heavy rewrite check.** If most of the previous report's quoted passages no longer exist and the scope reads as a new draft, tracking items against it would give a misleading picture. Tell the author, and ask (AskUserQuestion) whether to run a fresh review with the original skill instead.
6. **Write the ledger**, `<workdir>/ledger.md`, with one entry per trackable item. Each entry gives:
   - its ID, kind, title and previous status;
   - its location and the exact text it quoted;
   - what it asked the author to do.

   The ledger covers:
   - every verdict layer, top change, report point (`V-n` and earlier `N-n`), question, suggested experiment, and claim, figure, footnote, hand-over, outside-scope and nit entry in the previous report. Items without a report ID get internal keys such as `C-3`, `E-2` or `H-4`, for the subagents only; these keys never appear in the report;
   - **the previous pass's short `% REVIEW` comments** (key `R-n`). Their explanation lives only in the `.tex`, so the report doesn't list them. Take them from the previous `after/REVIEW_COMMENTS.txt`. It lists every comment that report owns: the ones its review added, plus, for a follow-up pass, the earlier ones it carried forward (Step 7). Without that file, include only comments you can attribute with confidence: a pointer whose ID and location match one of this report's points, or a comment whose topic plainly matches one of its items. Comments that belong to other reviews are not yours to track or delete. For example, a structural review's "See question Q1" is not the flow review's Q1;
   - items the previous report listed as already resolved or settled. They get a quick regression check only, because a revision can undo an earlier fix.
7. **Context file.** Write `<workdir>/context.md`. It holds:
   - the review type and scope, the previous report's path and date, and the snapshot status;
   - the paper map with PDF page ranges, and the conventions from `CLAUDE.md`;
   - the author's answers (noting which are still unimplemented) and relevant TODOs;
   - the intervening reports and what they changed;
   - the paths of `ledger.md`, `changes/` and the scripts.

## Step 3: Re-check (parallel subagents)

Read `references/briefs.md`. Launch these in one message, so they run concurrently:

| id | Runs when | Job |
|----|-----------|-----|
| `recheck` | always | Every ledger item: where it lives now, its status, what changed and what's left. For a ledger of more than about 40 items, split it into two or three `recheck-a/b/c` agents by report section. |
| `new-issues` | always | Reviews only the changed passages and the seams they touch, through the original review's lens. For section reviews, that means changes inside the scope plus changes elsewhere that touch it. Finds issues the revisions introduced, regressions and inconsistencies between revised and unrevised text. |
| readers | by default (see `briefs.md`) | The original skill's two readers, rerun cold: `cold-reader` + `cold-reader-haiku` for flow and structural reviews, `read-aloud` + `read-aloud-haiku` for polishing. |

Every subagent is read-only and writes one findings file in the working directory.

## Step 4: Verify and decide (you do this)

The inputs are much smaller than in a first pass, so you verify them yourself rather than launching a verifier.
1. **Check the statuses.** Re-open the source for every Resolved, Regressed and Withdrawn call, and confirm it against the current text. These are the calls the author will act on, or stop acting on.
2. **Link new findings to old items.** When a `new-issues` finding is about an existing ledger item, fold it into that item instead of opening an `N-n`. An earlier fix that a revision has undone is that item Regressed, not a new point. Keep `N-n` for genuinely new issues.
3. **Filter the new issues** with the critique filters from the original skill's verifier brief: correct, material, not rote, in scope.
4. **Assign actions**, exactly as in the original skill's apply phase (`edit`, `review-comment`, `question`, `report-only` or `nit-report`), to:
   - the new issues;
   - the remaining parts of Improved and Open items, where the fix is now clear and within the original skill's edit scope;
   - **answers the author has given but nobody has implemented yet**. Implement them as the original skill would have done when the answers arrived.

   If one of your own direct edits fixes a new issue, it gets no `N-n`: the fix is in the diff.
5. **Re-rank** the open items to pick the 3–5 that matter most now: "What matters most now" in flow and structural reports, "Top polish points" in polishing reports.
   - An item the author has partly fixed can drop down the ranking.
   - A regression usually goes near the top.

## Step 5: Apply, then check the build

Follow the original skill's editing rules and edit scope:
- flow reviews fix connective tissue only;
- structural reviews make every edit they are confident about;
- polishing reviews edit directly by default.

Expect fewer edits than in a first pass, because only changed text is new.

**Existing `% REVIEW` comments.** Touch only the comments that belong to this report: its `R-n` ledger items, which include its pointer comments.
All three review skills write pointers in the same form (`See report point V-3`, `See question Q1`), so a matching ID alone proves nothing. A pointer that isn't in this report's `REVIEW_COMMENTS.txt` belongs to another review. Without that file, it also has to sit where this report's point is.
- If the issue is Resolved, Settled or Withdrawn, delete the comment. A stale comment costs the author a check every time they meet it.
- If the issue is still Open or Improved, keep the comment. If the text it pointed at has moved, move the comment with it.
- If the author has written a reply into the comment, leave the whole thread for them to delete, and record their answer in the report.
- Never touch comments from other reviews, `% TODO` comments or other author comments.

**New `% REVIEW` comments** follow the original format, pointing at `N-n` report points where more than two lines are needed.

Then run the original skill's post-edit check (Step 4b, or Step 5 for flow):
- rebuild and compare against the baseline;
- compare the text layers;
- look at every edited page.

## Step 6: Report

Write `reviews/<today>/<base filename>`, where the base filename is the review type's file name from the table above, without any `_n` suffix (e.g. `reviews/2026-10-09/flow_paper.html`).
- If that file already exists (say the previous report is from today), append `_2`, `_3` and so on.
- **Never overwrite the previous report.** It is the record this pass is measured against.

Read `references/report_guide.md`, which has the structure and the HTML components, then build the report from the original skill's template:
- keep the template's `<style>` block exactly, and keep its sections in its order;
- add a **Progress** section first and a **New from the revisions** section after the report points;
- rewrite every section to describe the paper *as it is now*, with the previous state shown compactly: a `previous → now` badge pair, a "Last pass" column, or a "Since the last pass" line.

**Whose changes the report describes.**
- "What changed" and "Since the last pass" describe the *author's* revisions. That confirms the review saw them.
- When this pass implemented one of the author's answers, say so explicitly: "Per Q1, I changed …".
- Edits from intervening reviews are attributed to those reviews.
- This pass's other edits and new REVIEW comments are not listed, as in the original skills: the author reviews them in the diff.

Don't open the report in a browser. Give the path; the author reads it in their editor.

## Step 7: Snapshot

Save this pass's snapshots, so the next pass can tell the author's changes apart from this pass's:
1. Copy `<workdir>/changes/now/` to `reviews/<today>/.snapshots/<report-stem>/before/`. Here `<report-stem>` is the report filename without `.html`, e.g. `flow_paper` or `structural_methods_2`.
2. Run `<this-skill-dir>/../_shared/scripts/snapshot_source.sh <repo-root> reviews/<today>/.snapshots/<report-stem>/after/ reviews/<today>/.snapshots/<report-stem>/before/`. Passing `before/` makes it record, in `after/REVIEW_COMMENTS.txt`, the `% REVIEW` comments this pass added.
3. Append to that file the earlier comments this report still owns: the `R-n` comments you kept because their issues are still open. Use the same `file: text` format, one per line. Ownership then carries forward, so the next pass can still track and delete them.

Then delete the working directory.

## Step 8: Terminal summary

End with a short message:
- the report path, and the previous report it was compared with;
- a one-line tally, e.g. "Since 27 Sep: 9 resolved, 8 improved, 5 open, 1 regressed; 7 new";
- the verdict changes, one line per layer, e.g. "Thesis ⚠️ → ✅";
- the top items now, re-ranked;
- suggested experiments that have been run, and the top ones that haven't, each with its importance and difficulty;
- one line with the counts waiting in the diff, not described: "N edits, M mechanical fixes, K REVIEW comments added, R removed";
- the build-check line;
- the numbered two-option questions, new ones only, each with your recommendation.

Tell the author you'll implement their answers. When they reply:
1. Make the changes under the same editing rules and rerun the build check.
2. Add the answers to the report's Author decisions section.
3. If the answers arrive in this session, before the author has edited anything else, redo Step 7's items 2 and 3 (re-take `after/` and append the comments it still owns), so your changes don't show up as the author's next time. If the author has edited in between, leave the snapshots alone; the next pass will see your answer edits in `author.diff`, and the decision cards explain them.

If an answer settles a paper-wide convention, offer to add it to the paper-specific section of `CLAUDE.md`.

---

## Reference files

- `references/briefs.md`: briefs for `recheck`, `new-issues` and the rerun readers, plus the shared ground rules.
- `references/report_guide.md`: how each section of a flow, structural or polishing report changes in a follow-up pass, with copyable HTML components.
- `scripts/changes_since.py`: splits the changes since the previous report into the author's revisions and the edits of intervening reviews, from the saved snapshots.
- The original skill's files, as listed at the top.
