# Editing Rules

These rules govern how the orchestrator applies review results to the `.tex` source. The author will read the diff and the report, so edits should be easy to review and must never break the build.

## Principles

1. **Edit only the connective tissue.** This skill edits lightly. Make direct edits only for:
   - a transition sentence between sections or subsections;
   - a section or subsection opening that says why the reader is about to read it, or a closing that says what they now know;
   - a forward or backward reference, e.g. a "(\Cref{sec:results})" pointer on a contribution bullet;
   - a stale or wrong signpost ("in the next section…" pointing at the wrong section, a roadmap sentence in the wrong order);
   - mechanical convention fixes from `CLAUDE.md` (naming, capitalisation, spelling variety), anywhere in the paper.

   Everything else — reordering, moving content between sections or to the appendix, cutting, rewording claims, fixing numbers — becomes a `% REVIEW` comment, a report point or a question. Those changes need the author's judgement, and a paper-level review sees too little of each section's detail to make them safely.
2. **Write in the author's voice.** A new transition or opening sentence should sound like the surrounding text: same terms, same register, same sentence length. Reuse the paper's existing names for methods and concepts. Never introduce a synonym. Keep additions short; one sentence is usually enough.
3. **Preserve the author's formatting.** Many papers use *one clause per line*, where a line break follows each clause or punctuation mark, so that diffs stay readable.
   - Keep that convention in any line you touch or add.
   - Don't rewrap paragraphs.
   - Don't reindent.
4. **Never touch:**
   - `\label{}` keys, `\ref`/`\cref` targets or citation keys (unless the finding is that one is wrong);
   - file paths in `\includegraphics`/`\input`/`\import`;
   - macro definitions;
   - commented-out alternative versions (for example, an abstract for another venue);
   - the author's guidance comments.

   Case-sensitive words inside labels and paths must stay as they are, even if a naming convention says otherwise in prose.
5. **Follow project conventions.** Before editing, check for a `CLAUDE.md`, a macros file (for example `0__macros.tex`) and the dominant spelling (US or UK) and terminology.
6. **Don't break compilation.** Escape `%`, `&`, `_` and `#` in prose. Keep braces balanced. After all edits, run the post-edit build and page check (SKILL.md, Step 5).
7. **No git.** Don't commit, stage, stash or checkout. The author does version control.

## REVIEW comment format

Keep each comment to **1–2 lines**, placed directly above the line it refers to, at the same indentation:

```latex
% REVIEW (architecture): This paragraph introduces a new metric inside Results; move its definition to §3?
We additionally measure top-5 agreement.
```

If the issue needs more explanation than two lines, write it as a numbered point in the report, and leave only a pointer in the `.tex`:

```latex
% REVIEW: See report point V-3.
```

- **No duplication.** Each issue's explanation lives in exactly one place: the short `.tex` comment or the report point.
- Start comments with `% REVIEW` so the author can grep for them. Tag the layer in parentheses where it helps: `(thesis)`, `(story)`, `(architecture)`, `(flow)`, `(evidence)`.
- **IDs in comments.** Short comments carry no ID. Only two kinds of comment carry one:
  - pointers to report points: `% REVIEW: See report point V-n`, using the final consecutive numbers;
  - pointers to questions: `% REVIEW: See question Qn`.
- For a whole-section issue (e.g. "move this section after §5"), put the comment directly under the `\section`/`\subsection` line.
- For a seam issue between two sections, put the comment at the end of the earlier section, or directly under the later section's heading, whichever is where the fix would go.
- Never put REVIEW comments inside a `figure`/`table` float's `\caption{}` argument, because a `%` there can swallow the closing brace. Put them on the line above `\caption`.

## Cross-references

Before adding any `\ref`, `\cref`, `\Cref` or `\eqref`, grep for the matching `\label{...}` and check it exists. Reviewers sometimes propose plausible-looking labels that don't exist. If there's no label, point at the thing in words, or make it a REVIEW comment suggesting a label. Match the reference style the paper already uses (`\Cref` vs `Section~\ref`).

## Order of operations

1. Apply the `edit` actions first, working from the bottom of each file upwards, so that line numbers for later edits stay valid.
2. Then insert the REVIEW comments, again working bottom-up.
3. Use exact-string replacement anchored on the quoted text rather than line numbers, because line numbers shift.
   - If an anchor isn't unique, extend it with neighbouring text.
   - If the text has changed since the reviewer quoted it, re-read the passage and adapt, or downgrade the edit to a REVIEW comment.
