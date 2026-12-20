---
name: paper-typo-check
description: Fast typo pass over a LaTeX paper section (or the whole paper) - fixes spelling mistakes, repeated words, obvious grammar slips, punctuation and small LaTeX typos directly in the .tex while preserving the author's wording, conventions and line breaks. Single agent per section, built for speed. Use this whenever the user asks for a typo check, spell check, proofread, "quick pass", "fix typos", "catch mistakes", or a light copy-edit of a .tex file or paper - even for a single section. Not for rewording or style (use section-polishing-review) or argument/structure feedback (use paper-flow-review for the whole paper, section-structural-review for a section).
---

# Paper Typo Check

This is a quick, low-risk pass that catches the mistakes a careful proofreader would. It fixes them directly and leaves everything else alone.

It is deliberately narrow:
- **no rephrasing**;
- **no style opinions**;
- **no restructuring**.

The author wants to run it often and trust the diff at a glance. A typo pass that also rewrites sentences breaks that trust.

## Scope

The argument can be a file path, a section name, several of either, or "paper" / nothing for the whole paper. Resolve section names through the main `.tex` file's `\input`/`\import` commands.

- **One or two files:** do it yourself, in this conversation. That's the fastest route.
- **Three or more files, or the whole paper:** launch one subagent per file, all in a single message so they run in parallel. Give each one this skill's instructions (the sections below), the conventions you detected, and its single file. Each subagent edits only its own file, so they can't collide. Each returns its change list.
- Include appendix files for whole-paper runs.

## Models

Run on the strongest available Claude model. Your system prompt names the model you're running on. If you are **not** on the strongest model, or can't tell, ask the author (AskUserQuestion) before starting: switch with `/model`, or proceed on the current model.

When you launch per-file subagents, set `model` to the alias of your own model family (e.g. `opus` when you are an Opus model) rather than omitting it, so they match you and don't fall back to a weaker default.

## Before you start (about 30 seconds)

Detect the conventions once and apply them everywhere. Read the project's `CLAUDE.md` first: paper-wide rules live there and override anything you infer.
- **Spelling variety.** Use `CLAUDE.md` if it says. Otherwise count US vs UK spellings (-ise/-ize, colour/color, modelling/modeling, behaviour/behavior) in body text and use the majority. Don't "fix" words to the other variety.
- **Project terms.** Take canonical spellings and capitalisation of method names from `CLAUDE.md` and the macros file (e.g. `0__macros.tex`). If a canonical term is misspelt or wrongly capitalised in prose, that counts as a typo.
- **Line convention.** Many papers put one clause per line. Never join or split lines.
- **What counts as text.** Everything that renders counts, including footnotes and captions. `%` comments don't count.
- **`e.g.` / `i.e.`** Follow the paper's majority form (`e.g.,` or `e.g.\ `). If there are too few instances to tell, use `e.g.\ `.

## What to fix directly
- **Spelling mistakes and misspelt words:** "teh", "recieve", "seperate", "occurence", "accomodate", "dependant" (when the adjective is meant).
- **Repeated words:** "the the", "a a", "to to". Watch for repeats across a line break, since the clause-per-line style makes them easy to miss.
- **Obvious grammar slips:**
  - subject–verb agreement ("the results shows");
  - a/an ("a example", "an LLM" is correct);
  - a missing or duplicated article or preposition where the intent is unambiguous;
  - its/it's, then/than, affect/effect, principle/principal, compliment/complement;
  - wrong word forms ("loose" meaning "lose").
- **Punctuation slips:**
  - a doubled period;
  - a space before a comma or period;
  - a missing sentence-final period;
  - unbalanced parentheses in prose;
  - a missing space after a period.
- **Comma splices**, where two independent clauses are joined only by a comma. Replace the comma with a semicolon (or a full stop, if the clause-per-line layout makes that cleaner). Don't reword.
- **Canonical names** misspelt or wrongly capitalised in prose (see Conventions).
- **Mechanical house-style rules from `CLAUDE.md`.** If `CLAUDE.md` sets a rule that can be applied without rewording, apply it. Examples:
  - no contractions: "it's" → "it is", "we're" → "we are", "doesn't" → "does not";
  - a spelling variety;
  - a naming convention.

  These count as typo fixes for this paper, not as rewording.
- **Small LaTeX typos** that affect the output:
  - straight `"quotes"` → ``` ``quotes'' ```;
  - `e.g. ` / `i.e. ` mid-sentence → `e.g.\ ` / `i.e.\ ` (or `e.g.,` if that's the house style);
  - a missing `~` in `Figure \ref` / `Table \ref` / `Section \ref` → `Figure~\ref`;
  - a doubled space before a `\cite`;
  - `\cite` repeated for the same key in one place.

## What NOT to touch
- **Wording, style, sentence structure or word choice,** even if it could be better. That belongs to the polishing review.
- **Anything inside `%` comments.** Those are notes, not output.
- **Maths content,** except obvious text typos inside `\text{}`.
- **Code:** `\label{}`, `\ref{}`, `\cite{}` keys, file paths, macro names and environment names, even when they contain "misspellings" or lowercase versions of canonical names.
- **Commented-out alternative versions,** and the bibliography file.
- **Deliberate informalities or coinages.** If a word looks like it might be a coinage or a technical term, leave it and list it.
- **git.** Never run git commands. The author handles commits.

If a fix is ambiguous (it could change meaning, or you aren't sure it's wrong), **don't change it**. List it instead.

## Procedure

Read the whole file once. For each fix, use an exact-string edit on the smallest unique span. Don't rewrite whole lines. Keep line breaks exactly as they are.

## Check the build afterwards

Typo fixes can still break things: a stray `%`, a brace, a changed `\ref`. Run `<skill-dir>/../_shared/scripts/check_build.sh <main>.tex` before you start, and again after the fixes.
- The build must still succeed.
- There must be no new errors, undefined references or citations, overfull boxes or page-count changes.

If something broke, fix or revert the edit responsible. For a single section this takes a few seconds, so always do it. When several subagents are working, the orchestrator runs it once, after all of them have finished.

## Output (terminal only; no report file)

```
Typo check: <file(s)>  ·  <US|UK> spelling
Fixed (N):
  3_methods.tex:42   "recieve" → "receive"
  3_methods.tex:57   "the the" → "the"
  ...
Not changed, please check (M):
  3_methods.tex:88   "datas": typo for "data", or deliberate?
```

End with one line on the build check, e.g. "Build check: PDF builds, no new warnings." Keep it scannable. If nothing needed fixing, say so in one line.
