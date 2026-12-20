# Editing Rules

These rules govern how the orchestrator applies review results to the `.tex` source. The author will read the diff and the report, so edits should be easy to review and must never break the build.

## Principles

1. **Edit directly whenever you know what the fix is and what the author meant.** That includes:
   - rewording a sentence that overclaims or contradicts another section;
   - fixing a number so it matches its table;
   - adding a forward reference or a transition;
   - rewriting a topic sentence so the paragraph leads with its point.

   Use a `% REVIEW` comment only when you're unsure how to make the change, when the author's intent is ambiguous, or when the fix needs something only the author has (new experiments, new content, a choice of framing).
2. **Preserve the author's formatting.** Many papers use *one clause per line*, where a line break follows each clause or punctuation mark, so that diffs stay readable.
   - Keep that convention in any line you touch or add.
   - Don't rewrap paragraphs.
   - Don't reindent.
3. **Never touch:**
   - `\label{}` keys, `\ref`/`\cref` targets or citation keys (unless the finding is that one is wrong);
   - file paths in `\includegraphics`/`\input`/`\import`;
   - macro definitions;
   - commented-out alternative versions (for example, an abstract for another venue);
   - the author's guidance comments.

   Case-sensitive words inside labels and paths must stay as they are, even if a naming convention says otherwise in prose.
4. **Follow project conventions.** Before editing, check for a `CLAUDE.md`, a macros file (for example `0__macros.tex`) and the dominant spelling (US or UK) and terminology. Use the paper's existing names for methods and concepts. Never introduce a synonym.
5. **Don't break compilation.** Escape `%`, `&`, `_` and `#` in prose. Keep braces balanced. After all edits, run the post-edit build and page check (SKILL.md, Step 4b).
6. **No git.** Don't commit, stage, stash or checkout. The author does version control.

## REVIEW comment format

Keep each comment to **1–2 lines**, placed directly above the line it refers to, at the same indentation:

```latex
% REVIEW (structure): Solution appears before the gap; move after the "however" paragraph?
Our method filters out noisy training examples before fitting.
```

If the issue needs more explanation than two lines, write it as a numbered point in the report, and leave only a pointer in the `.tex`:

```latex
% REVIEW: See report point V-3.
```

- **No duplication.** Each issue's explanation lives in exactly one place: the short `.tex` comment or the report point.
- Start comments with `% REVIEW` so the author can grep for them.

  **IDs in comments.** Short comments carry no ID, because the verifier's working IDs have gaps and don't appear in the report. Only two kinds of comment carry an ID:
- pointers to report points: `% REVIEW: See report point V-n`, using the final consecutive numbers;
- pointers to questions: `% REVIEW: See question Qn`. Questions are numbered Q1, Q2… in the report and the terminal summary.

Nits are listed in the report without numbers.
- For a whole-section issue, put the comment directly under the `\section`/`\subsection` line, or at the top of the section file.
- Never put REVIEW comments inside a `figure`/`table` float's `\caption{}` argument, because a `%` there can swallow the closing brace. Put them on the line above `\caption`.

## Cross-references
Before adding any `\ref`, `\cref`, `\Cref` or `\eqref`, grep for the matching `\label{...}` and check it exists. Reviewers sometimes propose plausible-looking labels that don't exist. If there's no label, point at the thing in words, or make it a REVIEW comment.

## Order of operations

1. Apply the `edit` actions first, working from the bottom of each file upwards, so that line numbers for later edits stay valid.
2. Then insert the REVIEW comments, again working bottom-up.
3. Use exact-string replacement anchored on the quoted text rather than line numbers, because line numbers shift.
   - If an anchor isn't unique, extend it with neighbouring text.
   - If the text has changed since the reviewer quoted it, re-read the passage and adapt, or downgrade the edit to a REVIEW comment.
