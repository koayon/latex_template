# Findings Format (Polishing)

Every reviewer subagent writes one markdown file in this format.

## Reviewer findings file

```markdown
# <reviewer-id> findings: <scope>

## Summary
<Reviewer-specific block: e.g. glossary table (terminology-notation), 5-second takeaways per
figure (figures-tables), the reading log highlights (read-aloud). Keep it short.>

## Strengths
- <lines/passages/figures that work well: protect them>

## Findings

### <prefix>-<n>: <short title>
- **Layer:** clarity | beauty
- **Category:** prose | terminology | notation | figure | table | caption | citation | layout | latex | consistency
- **Location:** `path/to/file.tex:LINE` (read-aloud may give `PDF p.N ¶M` instead)
- **Quote:** "<exact original text>"
- **Type:** writing-suggestion | raw-reaction | deep-suggestion
- **Severity:** major | minor | nit
- **Issue:** <why the reader is worse off>
- **Principle:** <e.g. "Cochrane: throat-clearing", "Tao: three-use rule", "visuals.md: declarative caption">
- **Proposed action:** edit | review-comment | question | nit-report
- **OLD:** "<exact text>"
- **NEW:** "<replacement>"      (for edits and suggested rewrites)
- **Confidence:** high | medium | low

## Out-of-lane notes
- <structural issues noticed, one line each>
```

Prefixes: `PR` prose, `RA` read-aloud, `RH` read-aloud-haiku, `TN` terminology-notation, `FT` figures-tables, `RC` references-citations, `BL` beauty-layout, `LM` latex-mechanics, `WP` whole-paper-context.

## Verified findings file (verifier only)

**Use `F-n` for the verifier's working IDs.** The orchestrator renumbers the report points `V-1…V-n` afterwards, and a distinct prefix keeps the two numbering schemes from being confused.

```markdown
# Verified findings: polishing review of <scope>

## Structural warnings
- <merged out-of-lane notes, or "none">

## Top polish points
1. ...

## Strengths to protect
- ...

## Edits (apply directly)
### F-<n> [from PR-3, RA-2] <file>:<line>
- OLD: "..."
- NEW: "..."
- Why: <one line>

## REVIEW comments
(Only when unsure how to edit, or the intent is ambiguous.)
### F-<n> [from ...] <file>:<line>
- Anchor: "<exact text the comment sits above>"
- Comment: "<1–2 lines>"  OR  "See report point (final number assigned by the orchestrator)"
- Report point (only if the comment is a pointer): "<the longer explanation, written once, for the report>"

## Footnote verdicts
- <file>:<line> "<first words>": move to text | drop or appendix | keep, and the action taken

## Outside scope
- Mechanical (edit anywhere): F-<n> <file>:<line> OLD → NEW (<rule, e.g. CLAUDE.md naming>)
- For the author to decide (report-only): <file>:<line> <issue>

## Questions
### F-<n>
- A) ... B) ... Recommend: ...

## Nits for the report
- F-<n> <file>:<line>: <nit> (why not auto-fixed)

## Dropped
- <ID>: <reason>
```
