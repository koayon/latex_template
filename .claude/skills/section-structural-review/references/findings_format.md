# Findings Format

Every reviewer subagent writes a single markdown file in this format. The verifier reads all of them, so consistency matters more than prose.

## Reviewer findings file

```markdown
# <reviewer-id> findings: <scope>

## Summary
<Reviewer-specific summary block, e.g. the cold reader's one-line thesis, five words and
figures-test story; structure's page map and topic-sentence skim; the adversarial reviewer's
alternative-hypotheses table. Keep it tight.>

## Strengths
- <What works and should be protected during rewrites. Be specific.>

## Findings

### <reviewer-prefix>-<n>: <short title>
- **Layer:** thesis | contributions | story | structure | soundness | (clarity, only if it hides a structural issue)
- **Location:** `path/to/file.tex:LINE` (or `paper-level`)
- **Quote:** "<exact text from the .tex, enough to locate it uniquely>"
- **Type:** deep-suggestion | writing-suggestion | raw-reaction
- **Severity:** make-or-break | major | minor
- **Issue:** <what is wrong and why it matters to the reader or the argument>
- **Principle:** <the source or rule behind it, e.g. "M&K rule 5: results before gap", "Trott: causal claim, internal validity">
- **Suggestion:** <concrete direction or replacement; what would resolve it>
- **Proposed action:** edit | review-comment | question | report-only
- **Proposed edit (if action = edit):** OLD: "<exact old text>" → NEW: "<exact new text>"
- **Confidence:** high | medium | low

## Out-of-lane notes
- <brief notes on important issues outside this reviewer's layer>
```

Feedback types, from the author's reviewing guide:
- **deep-suggestion**: resolving it takes real work. Examples: "this argument faces objection X, which you don't address"; "to be convinced I'd need ablation Y".
- **writing-suggestion**: a purely presentational fix. Examples: reorder, reframe, cut, add a forward reference, a clarifying question ("by this do you mean X or Y?"), or "what are you trying to say here?".
- **raw-reaction**: an honest first reaction, even without a fix. Examples: "I got lost here", "this surprised me", "boring", "so what?". Report the first reaction, not the one you had after puzzling it out.

Reviewer prefixes: `CR` cold-reader, `CH` cold-reader-haiku, `TC` thesis-contributions, `ST` story, `SU` structure, `SC` soundness-claims, `SA` soundness-adversarial, `SI` section-isolated, `WP` whole-paper-context.

## Verified findings file (verifier only)

**Use `F-n` for the verifier's working IDs.** The orchestrator renumbers the report points `V-1…V-n` afterwards, and a distinct prefix keeps the two numbering schemes from being confused.

```markdown
# Verified findings: structural review of <scope>

## Verdict
| Layer | Verdict | One line |
|---|---|---|
| Thesis | ✅/⚠️/❌ | ... |
| Contributions | ... | ... |
| Story | ... | ... |
| Structure | ... | ... |
| Soundness | ... | ... |

**Thesis as the cold reader understood it:** "..."
**Thesis as the Haiku cold reader understood it:** "..."
**Thesis the author intended (pre_writing):** "..."
**Gap:** <one or two sentences>

## Top issues
1. <ID>: <one line>
...

## Strengths to protect
- ...

## Findings (ranked)
### F-<n>: <title>  [from: SC-3, SA-1]
- Layer / Location / Quote / Type / Severity: as in the reviewer format
- **Issue:** ...
- **Suggestion:** ...
- **Action:** edit | review-comment | question | report-only
- **Edit:** OLD: "..." → NEW: "..."   (action = edit)
- **REVIEW comment text:** "<1–2 lines>" or "See report point (final number assigned by the orchestrator)" ; **Anchor:** "<exact text the comment sits above>"   (action = review-comment; only when unsure how to fix, the intent is ambiguous, or the fix needs the author)
- **Options:** A) ... B) ... **Recommend:** A because ...   (action = question)

## Suggested experiments (ranked)
| # | Experiment | Addresses | Importance + why | Difficulty + what it takes |
|---|---|---|---|---|

## Outside scope
- Mechanical (edit anywhere): F-<n> <file>:<line> OLD → NEW (<rule>)
- For the author to decide: <file>:<line> <issue>

## Hand-over to polishing review
- ...

## Dropped
- <ID>: <reason: incorrect / already addressed at X / immaterial / rote>
```
