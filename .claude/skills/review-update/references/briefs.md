# Follow-up Pass Briefs

Paste the shared ground rules and the reviewer's brief into each subagent's prompt.
Also give it the paths it needs: `context.md`, `ledger.md`, the `changes/` folder (`author.diff`, `reviews.diff`, `summary.txt`), the previous report, and the path of the findings file it should write.

## Shared ground rules

- Read `<workdir>/context.md` first. It holds:
  - the review type and scope;
  - the paper map and PDF page ranges;
  - the conventions from `CLAUDE.md`;
  - the author's answers;
  - the reviews that ran between the last pass and now;
  - the paths you need.
- Don't edit any file in the repository, and don't run git. Write only to your findings file.
- Every claim about the source quotes the exact *current* text and gives `file:line`.
- `changes/author.diff` holds the author's revisions. `changes/reviews.diff` holds edits made by other reviews that ran in between: never credit those to the author.
- Two kinds of change in `author.diff` are not the author's either. Before crediting one, rule them out:
  - answer edits a review made in a later session, which the previous report's Author decisions section describes;
  - edits by later reviews without snapshots, which `summary.txt` lists, when the change falls inside that review's scope.
- The previous report is a baseline, not gospel. If an earlier finding doesn't hold up on re-reading, say so.
- Judge the paper as it is now. Don't credit an intention: a `% TODO` that plans a fix is not the fix.
- Keep it tight. The orchestrator turns your file into report text, so give facts and quotes, not prose.

---

## `recheck`

**Goal:** a status and a short, concrete account for every item in the ledger (or in your share of it).

For each item:
1. **Find where the issue lives now.**
   - Search the current source for the quoted text.
   - If the quote is gone, use `changes/author.diff` and `changes/reviews.diff` (or the location and the surrounding text) to find what replaced it.
   - If the passage was cut or moved, say where it went.
2. **Decide the status** from the vocabulary in `context.md`: Resolved, Improved, Open, Regressed, Settled or Withdrawn.
   - Judge against what the item *asked for*. A reworded sentence that keeps the problem is Open. A cut that removes it is Resolved.
   - Settled means the author decided to keep it, per the answers in `context.md` or a reply in a `% REVIEW` comment.
   - For items the previous report already listed as resolved or settled, only check that they haven't regressed.
   - If an intervening review changed the passage, say so, and say whether its edit or the author's moved the item.
3. **Write the account:**
   - **What changed:** one or two sentences on the author's revision, quoting the new text where it helps.
   - **What's left:** the specific remaining work, or "Nothing."
   - For Improved and Open items, say whether the original suggestion still fits, or whether a better one applies to the new text. Give the better one concretely.

Some kinds of item need more than that:
- **Verdict layers:** the previous badge, your current badge and one line on what moved it or still holds it back.
- **Questions:** the author's answer, whether it has been implemented and where, and anything left.
- **Suggested experiments:** whether results now appear in the paper (a new figure, table or number). Mark each Run, Partly run, Not yet run or Dropped. If it was run, give the result in one line.
- **Claim → evidence rows:** the claim's current wording, where it is supported now, and its current strength badge.
- **Figure cards (polishing):** whether `changes/summary.txt` lists the image as regenerated, and whether the caption and image issues are fixed. For an image, look at the rendered page.
- **Reader-log breaks:** whether the passage that lost the reader has changed enough to fix the break.
- **Short `% REVIEW` comments (`R-n`):** whether the comment is still in the source and whether its issue is fixed. Then the orchestrator can delete it or keep it.

Output, `<workdir>/recheck.md` (or `recheck-a.md` and so on), one block per item:

```markdown
### V-8 · Baseline tuned less than our method
- **Status:** Regressed (previous: Open)
- **Now at:** `paper_sections/3_methods.tex:88`, "We use the default settings for the baseline …"
- **What changed:** The tuning procedure is clearer, but the sentence that justified the baseline settings is now commented out (line 91).
- **What's left:** Restore the sentence, or give the baseline the same search budget and report the result.
- **Suggestion still fits:** yes
```

End with a tally line: counts per status.

---

## `new-issues`

**Goal:** find what the revisions broke or introduced. This is not a fresh review.

1. **Read every changed passage** in `changes/author.diff`, in the current source, with enough context around it:
   - the paragraph before and after;
   - for flow reviews, the opening and closing of the section it sits in.

   For a section review, that means changes inside the scope file, plus changes elsewhere that touch it (e.g. a number that the scope repeats).
   Edits in `changes/reviews.diff` were made by other reviews: don't review them as new text, but do note where they conflict with the author's revisions.
   Without a snapshot, compare the current scope against the quotes in the previous report to work out what changed, and say that's what you did.
2. **Review only that text, and the seams it touches**, through the original review's lens:
   - **Flow:** does the change shift the thesis or the story? Break a hand-over, forward reference or promise? Bring in terminology the other sections don't use? Make a headline number disagree across the TLDR or abstract, the intro, the figures and the conclusion?
   - **Structural:** does the change hold up on the five pyramid layers within the section? Check new claims against their evidence and new hedges for proportion, and watch for new contradictions with the rest of the paper.
   - **Polishing:** clarity and beauty of the new text, conventions from `CLAUDE.md`, captions of changed or regenerated figures, and new footnotes.
3. **Look specifically for:**
   - **regressions:** a fix from an earlier pass that has been undone or reintroduced elsewhere;
   - **revised-vs-unrevised inconsistencies:** a number, term or claim changed in one place but not in the others that repeat it;
   - **side effects** of edits made for the author's decisions;
   - **new footnotes, figures and stubs** (`[CITE X]`, `[STAT]`, `\ldots`, a bare "here" with no link). Flag stubs only if they matter.
4. **Don't review unchanged text** for fresh issues. That's a fresh review's job, and mixing the two would make the progress picture misleading.
   - If something material in unchanged text jumps out anyway, list it under "Missed last time".
   - Give at most three such items, and only material ones.

Output, `<workdir>/new-issues.md`, in the original skill's `references/findings_format.md`. Use the prefix `X-` for IDs; the orchestrator assigns the final `N-n` numbers.
- When a finding is really about an existing ledger item (most often a regression), add `**Ledger item:** V-8` to it, so the orchestrator folds it into that item rather than opening a new one.
- Put "Missed last time" items in their own section at the end.

---

## Rerun readers

Use the original skill's reader briefs from its `references/reviewer_briefs.md`, unchanged, with its ground rules minus "load your guides" and "use both views":
- flow and structural reviews: `cold-reader` and `cold-reader-haiku`;
- polishing reviews: `read-aloud` and `read-aloud-haiku`, on the changed pages only.

The Haiku one runs on Haiku; the other runs on the strongest model.
Add one instruction: *"Don't read any earlier review report. You are a first-time reader."* A reader who knows the old findings reads for them, and that defeats the purpose.

**When to rerun.** Rerun the readers by default. Their verdict is the best evidence of whether thesis-level and story-level changes have landed.
Without a snapshot, always rerun them, because you can't tell how much changed.
With one, skip them only when both of these hold:
- the revisions are small and local, roughly fewer than ten changed passages;
- none of the changes touches what the readers judge: the TLDR or abstract, the intro, Figure 1, section openings or the conclusion for flow and structural reviews, or the scope's text for polishing.

When you skip them, the report carries the previous readers' sections forward, labelled "(previous pass)".
