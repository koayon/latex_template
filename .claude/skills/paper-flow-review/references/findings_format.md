# Findings Format

Every reviewer subagent writes a single markdown file in this format. The verifier reads all of them, so consistency matters more than prose.

## Reviewer findings file

```markdown
# <reviewer-id> findings: paper flow review

## Summary
<Reviewer-specific summary block, e.g. the cold reader's one-line thesis, five words and
expected-vs-delivered comparison; thesis-evidence's claim → evidence table; architecture's
page map and dependency sketch; flow's annotated section-level skim. Keep it tight.>

## Strengths
- <What works at paper level and should be protected during restructuring. Be specific.>

## Findings

### <reviewer-prefix>-<n>: <short title>
- **Layer:** thesis | contributions | story | architecture | flow | headline-evidence | (clarity, only if it hides a structural issue)
- **Location:** `path/to/file.tex:LINE`, a seam such as `3_methods.tex → 4_results.tex`, or `paper-level`
- **Quote:** "<exact text from the .tex, enough to locate it uniquely>"
- **Type:** deep-suggestion | writing-suggestion | raw-reaction
- **Severity:** make-or-break | major | minor
- **Issue:** <what is wrong and why it matters to the reader or the paper-level argument>
- **Principle:** <the source or rule behind it, e.g. "M&K rule 4: zig-zag", "Rush: Background is the import statement">
- **Suggestion:** <concrete direction: where content should move, what the transition should say, what order would work>
- **Proposed action:** edit | review-comment | question | report-only
- **Proposed edit (if action = edit):** OLD: "<exact old text>" → NEW: "<exact new text>"
- **Confidence:** high | medium | low

## Hand-over
- <One line per section-internal or sentence-level issue noticed in passing: `file:line` and the issue.
  These go to "Where to go deeper" or the polishing hand-over, not the main findings.>

## Out-of-lane notes
- <brief notes on important issues outside this reviewer's layer>
```

Feedback types, from the author's reviewing guide:
- **deep-suggestion**: resolving it takes real work, e.g. "the case study supports no stated contribution; either tie it to one or move it to the appendix".
- **writing-suggestion**: a presentational fix, e.g. add a transition, a forward reference or a section opening, or reorder two subsections.
- **raw-reaction**: an honest first reaction, even without a fix, e.g. "I didn't know why I was reading §5", "I'd have stopped here".

Reviewer prefixes: `CR` cold-reader, `CH` cold-reader-haiku, `TE` thesis-evidence, `ST` story, `AR` architecture, `FL` flow.

## Verified findings file (verifier only)

**Use `F-n` for the verifier's working IDs.** The orchestrator renumbers report points `V-1…V-n` afterwards, and a distinct prefix keeps the two numbering schemes apart.

```markdown
# Verified findings: paper flow review

## Verdict
| Layer | Verdict | One line |
|---|---|---|
| Thesis | ✅/⚠️/❌ | ... |
| Contributions | ... | ... |
| Story | ... | ... |
| Architecture | ... | ... |
| Flow | ... | ... |
| Headline evidence | ... | ... |

**Thesis as the cold reader understood it:** "..."
**Thesis as the Haiku cold reader understood it:** "..."
**Thesis the author intended (pre_writing):** "..."
**Gap:** <one or two sentences>
**Five words:** ...

## Top issues
1. <ID>: <one line>
...

## Strengths to protect
- ...

## Paper map
- **Page map:** p1: ... ; p2: ... ; ...
- **Dependency sketch:** §2 → §3 (notation X, Y); §3 → §4 (method components A, B); ... ; broken: ...
- **Section-level skim:** <headers and first/last sentences, annotated where the thread breaks>

## Claim → evidence
| # | Headline claim (quoted) | Where supported | Forward-referenced? | Strength |
|---|---|---|---|---|

## Findings (ranked)
### F-<n>: <title>  [from: FL-3, CR-1]
- Layer / Location / Quote / Type / Severity: as in the reviewer format
- **Issue:** ...
- **Suggestion:** ...
- **Action:** edit | review-comment | question | report-only
- **Edit:** OLD: "..." → NEW: "..."   (action = edit; connective tissue or mechanical only)
- **REVIEW comment text:** "<1–2 lines>" or "See report point (final number assigned by the orchestrator)" ; **Anchor:** "<exact text the comment sits above>"   (action = review-comment)
- **Options:** A) ... B) ... **Recommend:** A because ...   (action = question)

## Paper-level experiment gaps (ranked)
| # | Experiment | Fills gap in | Importance + why | Difficulty + what it takes |
|---|---|---|---|---|

## Where to go deeper
1. <section file> — <one-line reason> — routed findings: <IDs or one-liners>
...

## Hand-over to polishing review
- ...

## Dropped
- <ID>: <reason: incorrect / already addressed at X / immaterial / rote>
```
