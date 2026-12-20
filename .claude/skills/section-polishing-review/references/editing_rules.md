# Editing Rules (Polishing)

The orchestrator applies the verified results to the `.tex`. The author reviews the diff and the report, so every change must read cleanly in a diff, be safe, and stay faithful to the author's voice and meaning.

## Edit directly by default

If you know what the better text is and what the author meant, make the edit. This covers:
- small fixes: throat-clearing, the naked "this", "utilize" → "use", `\citep`/`\citet`, `~\ref`, canonical terms, `e.g.\ `, ``` ``quotes'' ```, and punctuation after display maths;
- sentence-level rewrites: splitting an overloaded sentence, reordering clauses so familiar information comes first, cutting redundancy, replacing vague words with precise ones, turning a buried point into a topic sentence;
- caption first sentences, rewritten to state the takeaway when the figure clearly supports it.

A typical section gets **10–40 direct edits**. Don't manufacture edits for a section that is already clean.

What must not change:
- the **meaning**, including the strength and scope of any claim;
- the **numbers**;
- **citations**;
- the **author's voice**.

An edit that would change any of these isn't a polish.

## Use a REVIEW comment only when
- you're **not sure how** to make the edit well, for example when a paragraph needs restructuring and there are several reasonable ways to do it; or
- what the author **intended** is ambiguous ("does this mean X or Y?"); or
- the change is to a **figure image**, which the author edits.

## Formatting rules
1. **Keep the author's line convention.** If the source is one clause per line, keep that in every line you touch or add. Don't rewrap or reindent.
2. **Never touch:**
   - `\label{}` keys, `\ref` targets, citation keys, file paths and macro definitions;
   - commented-out alternative versions (for example, an abstract for another venue);
   - the author's guidance comments.

   Case conventions for names in prose never apply inside labels and paths.
3. **Escape LaTeX specials** in new prose and keep braces balanced. Never put a `%` comment inside a `\caption{…}` argument; put REVIEW comments on the line above the float or above `\caption`.
4. **No git.** The author handles version control.

## REVIEW comment format
Keep each comment to **1–2 lines**:

```latex
% REVIEW (clarity): "it" could mean the probe or the gradient; which is meant?
The probe, which averages gradients over many contexts, means it ...
```

If explaining the issue takes more than two lines, write that explanation as a numbered point in the report, and leave only a pointer in the `.tex`:

```latex
% REVIEW: See report point V-7.
```

**No duplication.** Each issue's explanation lives in exactly one place: either the `.tex` comment (short) or the report (long).

Place comments directly above the line they refer to, at the same indentation. Start them with `% REVIEW` so they can be grepped.

**IDs in comments.** Short comments carry no ID, because the verifier's working IDs have gaps and don't appear in the report. Only two kinds of comment carry an ID:
- pointers to report points: `% REVIEW: See report point V-n`, using the final consecutive numbers;
- pointers to questions: `% REVIEW: See question Qn`. Questions are numbered Q1, Q2… in the report and the terminal summary.

Nits are listed in the report without numbers.

## Cross-references
Before adding any `\ref`, `\cref`, `\Cref` or `\eqref`, grep for the matching `\label{...}` and check it exists. Reviewers sometimes propose plausible-looking labels that don't exist. If there's no label, point at the thing in words, or make it a REVIEW comment.

## Order of operations
1. Apply the edits bottom-up within each file, using exact-string replacement anchored on the OLD text.
   - If OLD isn't unique, extend it with context.
   - If the text has changed since the reviewer quoted it, adapt the edit, or turn it into a REVIEW comment.
2. Then insert the REVIEW comments, bottom-up.
3. Then run the post-edit build and page check (SKILL.md, Step 4b).
