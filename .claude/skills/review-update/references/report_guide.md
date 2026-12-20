# Follow-up Report Guide

A follow-up report is the original skill's report, rebuilt for the paper as it is now and carrying the last pass forward.
This skill always writes a new file and keeps every ID stable.

## Principles

- **Same template, same sections, same order.** Copy the original skill's `assets/report_template.html`, keep its `<style>` block exactly, and add only the two new sections described below.
- **Describe the paper now; show the past compactly.** Every section is rewritten for the current draft. The previous state appears only as:
  - a `previous → now` badge pair;
  - a "Last pass" column;
  - a "Since the last pass" line.

  Don't paste the old text back in.
- **Name the comparison.** Say "since the first pass" when the previous report was a first pass, and "since the last pass" otherwise. Name its date in the Progress intro.
- **Resolved items shrink.** A resolved point collapses to one line. Items resolved in an *earlier* pass move into one collapsed list. The report should not grow pass after pass.
- **Credit the author's work specifically.** "You dropped 'small' in the intro and the conclusion" is more useful than "Improved wording". Quote the new text where it helps.
- **Address the author as "you",** as the original reports do.
- **Attribute every change.** "What changed" describes the author's revisions. Where this pass implemented one of the author's answers, say "Per Q1, I changed …". Edits from reviews that ran in between are attributed to them ("the 5 Oct related-work review added …").
- **No list of this pass's other edits** and no REVIEW-comment index: the author sees those in the diff.

## Page skeleton

1. **Meta line.** Mark the pass and what was compared:
   ```html
   <div class="meta">{{DATE}} · {{scope}} · <b>{{second|third}} pass, after your revisions{{ and answers}}</b> · compared with <code>{{reviews/…/flow_paper.html}}</code> ({{previous date}}) · changes: {{source snapshot diff | inferred from quoted passages (no snapshot)}}{{ · reviews in between: structural_related_work (5 Oct)}} · PDF: {{fresh|stale}} · build check: {{result}} · this pass: recheck, new-issues{{, cold-reader, cold-reader-haiku | readers carried over}}</div>
   ```
2. **Nav.** Add `<a href="#progress">Progress</a>` first and `<a href="#new">New from revisions</a>` after Report points. Where the template links "Questions", link "Questions" (only if there are new or unanswered questions) and then "Author decisions" (only if any were answered).
3. **Progress** (new; see the component below).
4. The template's own sections, each transformed as described in the next section.
5. **New from the revisions** (new) goes directly after Report points.

## Section by section

### Common sections

Apply each row only where the original template has that section. The polishing template has no Verdict, reader cards or experiments; its "Top polish points" and "What reads well" play the roles of Top changes and What's working. Don't add sections a template doesn't have, apart from Progress and New from the revisions.

| Section | In a follow-up pass |
|---|---|
| Verdict (flow, structural) | The middle column becomes "{{First/Last}} pass → now", with a badge pair. The one-liner says what moved the layer, or what still holds it back. |
| Reader cards | If the readers were rerun, give the new takeaways, each with one small "Last pass: “…”" line under it. If not, keep the old ones with "(previous pass)" in the label. Update the Gap card to say whether earlier gaps have closed. |
| Top changes (flow, structural: "What matters most now") / Top polish points (polishing) | Re-ranked open items only, 3–5 of them, each with a status badge. Open with one `small` line: "Re-ranked after your revisions. {{Which earlier top items are resolved.}}" |
| What's working / What reads well | Lead with a bullet "**New since the last pass:** …". Keep earlier strengths that still hold, and drop any that the revisions removed. |
| Report points | Keep every ID, and bring in the previous pass's `N-n` items under their layer. Add a status badge before the severity badge in each summary. Split each body into "Since the last pass:" and "Still to do:". Give `open` to Make-or-break and Major points that are Open or Regressed. Collapse resolved points to one line. Rewrite the intro line to say what happened to the old `% REVIEW` pointers. |
| Questions and Author decisions | Both sit where the template has Questions: first "Questions for you" (new questions, plus any earlier ones still unanswered, keeping their Qn), then "Author decisions" (a card for each answered question, using the component below). A question appears in one of the two, never both. |
| Suggested experiments / experiment gaps | Add a status badge to each experiment: Run ✓, Partly run, Not yet run or Dropped. Give the result in one line where one was run. Add new entries prompted by new issues or by the author's decisions, with a `b-grey` "New" badge. Re-sort if importance has changed. Open with "{{n}} of {{m}} run since the last pass." |
| Outside scope / hand-over lists | Mark done items "✓", keep open items, and add new ones. Drop items that have been done for two passes. |
| Reader's log | A fresh log if the readers were rerun, plus one line: "Compared with the last pass: {{breaks that are gone ✓; breaks that remain}}". Otherwise keep the old log, labelled "(previous pass)", with a ✓ on each break that has since been fixed. |

### Flow only (`flow_paper`)

- **Paper map.** Regenerate it for the current PDF, under the heading "as it stands now". In the page map's Note column, say what has moved since the last pass (e.g. "footnote load on p5 down from four to one ✓"). In Section dependencies, tag each line with a badge:
  - `b-green` "Fixed" for a dependency repaired since the last pass;
  - `b-orange` "Still" for one that is still broken;
  - `b-red` "Broken" for a new break.
- **Claim → evidence.** Columns: `#`, Claim (current wording), Supported in, Last pass, Now. Show the strength badge in both columns, with a `small` note after the Now badge ("wording ✓, scope ✗"). The template's Forward-ref? column can fold into the note to save width.
- **Where to go deeper.** Write "Updated priority order." Tick off routed issues that are done, and re-rank the sections.

### Structural only (`structural_<scope>`)

- **Optional tables** (claim → evidence, alternative hypotheses): add a Last pass column next to the current verdict.
- **Outside scope** and **Hand-over**: as in the common table.

### Polishing only (`polishing_<scope>`)

- **Structural warnings.** Give each warning a status badge. Fold resolved warnings into one line at the end.
- **Summary.** Its first sentence states the progress ("Most of the clarity points are fixed; the figures are where the work is now"). The rest is the usual verdict for the current text.
- **Figures & tables.** One card per float that changed or still needs work, with a status badge. Use the regenerated images listed in `changes/summary.txt` to say whether an image was regenerated ("Image regenerated ✓; the legend order is fixed").
- **Footnotes.** Add a Status column to the table.
- **Remaining nits.** Drop fixed nits. Write "{{n}} of {{m}} fixed since the last pass" in the summary line.

---

## Components

Use these with the classes from the shared `<style>` block, and escape `<`, `>` and `&` in quoted text.

### Progress section

Give one row per issue the author would recognise as a thing to do:
- every earlier top change and report point (`V-n`, and `N-n` from a previous follow-up pass), merging a top change into the row of the point it links to;
- every question, as its decision;
- for polishing reviews, every structural warning;
- any short `% REVIEW` comment (`R-n`) about a material issue, e.g. "Scale claim (`% REVIEW` kept)".

Items resolved or settled in an *earlier* pass get no row: they live in the collapsed list at the end of Report points, unless they have regressed.
Claim rows, experiments, hand-over items and nits are tracked in their own sections, not here.
Keep the previous report's order, so the author can read the two reports side by side; "What matters most now" does the ranking.
In the status key, list only the statuses this report actually uses.

```html
<!-- ============ PROGRESS ============ -->
<h2 id="progress">Progress since the {{first|last}} pass</h2>
<p class="small">Compared with the {{previous date}} report. Status key:
  <span class="badge b-green">✅ Resolved</span>
  <span class="badge b-blue">◐ Improved</span> (real progress, something left)
  <span class="badge b-orange">○ Open</span> (unchanged or nearly so)
  <span class="badge b-red">⤺ Regressed</span>
  <span class="badge b-grey">✔ Settled</span> (kept by your decision)
  <span class="badge b-grey">🆕 New</span> (introduced by the revisions).</p>
<div class="card">
<table>
  <tr><th>Item</th><th>Status</th><th>What changed</th><th>What’s left</th></tr>
  <tr><td>{{short name}} (<a href="#V-1">V-1</a>)</td><td><span class="badge b-blue">◐ Improved</span></td>
      <td>{{the author's revision, quoting new text where it helps}}</td>
      <td>{{the specific remaining work, or “Nothing.”}}</td></tr>
</table>
</div>
<p class="small"><b>Tally:</b> {{n}} resolved · {{n}} improved · {{n}} open · {{n}} regressed · {{n}} settled · {{n}} new.</p>
```

### Verdict row

```html
<table class="verdict">
  <tr><th>Layer</th><th>{{First|Last}} pass → now</th><th>One line</th></tr>
  <tr><td>1. Thesis</td><td><span class="badge b-orange">⚠️</span>→ <span class="badge b-green">✅ Solid</span></td>
      <td>{{what moved it, or what still holds it back}}</td></tr>
</table>
```

The previous badge shows the icon only, to fit the column.

### Reader card, rerun

```html
<div class="card left-blue"><div class="label">What a first-time reader takes away</div>“{{new takeaway}}”
  <div class="small" style="margin-top:6px">Last pass: “{{previous takeaway}}”</div></div>
```

### Top-change card

```html
<div class="card left-orange">
  <strong>1. {{title}}</strong><br>
  <span class="badge b-grey">{{layer}}</span><span class="badge b-orange">Major</span><span class="badge b-orange">○ Open</span>
  <a href="#V-8" class="small">V-8</a>
  <div>{{2–3 sentences: where it stands now and the next step}}</div>
</div>
```

### Report point, still open or improved

```html
<details id="V-1" open>
  <summary><span class="point-id">V-1</span><strong>{{title, narrowed if the issue has narrowed}}</strong>
    <span class="badge b-blue">◐ Improved</span><span class="badge b-orange">Major</span>
    <span class="small"><code>{{file or seam}}</code></span></summary>
  <div class="body">
    <blockquote>{{current text, if quoting helps}}</blockquote>
    <p><b>Since the last pass:</b> {{what you changed}}</p>
    <p><b>Still to do:</b></p>
    <ul><li>{{a concrete remaining step}}</li></ul>
  </div>
</details>
```

### Report point, resolved this pass

```html
<details id="V-4">
  <summary><span class="point-id">V-4</span><strong>{{title}}</strong>
    <span class="badge b-green">✅ Resolved</span><span class="badge b-grey">{{severity}}</span></summary>
  <div class="body"><p>{{one line: how it was resolved}}</p></div>
</details>
```

### Resolved or settled in earlier passes

Put this at the end of Report points. Keep each id, so old links still land.

```html
<details><summary><strong>Resolved or settled in earlier passes ({{n}})</strong></summary><div class="body"><ul>
  <li id="V-2"><span class="point-id">V-2</span>{{title}} <span class="small">· resolved {{date}}</span></li>
</ul></div></details>
```

### New from the revisions

```html
<!-- ============ NEW ============ -->
<h2 id="new">New from the revisions</h2>
<p class="small">Issues introduced by this round of edits{{, plus anything material the last pass missed}}.</p>
<details id="N-1" open>
  <summary><span class="point-id">N-1</span><strong>{{title}}</strong>
    <span class="badge b-grey">🆕 New</span><span class="badge b-orange">Major</span>
    <span class="small"><code>{{file}}</code></span></summary>
  <div class="body">
    <blockquote>{{quoted text}}</blockquote>
    <p>{{the issue and the fix}}</p>
  </div>
</details>
```

For something the last pass missed in unchanged text, use `<span class="badge b-grey">Missed last pass</span>` in place of the 🆕 badge.
If the section would be empty, keep the heading with one line, "Nothing new: the revisions didn't introduce issues.", because that is useful to know.

### Claim → evidence row (flow)

```html
<tr><th>#</th><th>Claim (current wording)</th><th>Supported in</th><th>Last pass</th><th>Now</th></tr>
<tr><td>3</td><td>“{{claim}}”</td><td>{{§4.1, Fig 2c}}</td>
    <td><span class="badge b-orange">Overclaims</span></td>
    <td><span class="badge b-green">Matches</span> <span class="small">{{hedge added ✓}}</span></td></tr>
```

### Experiment status

Add one badge after the importance and difficulty badges:
- `<span class="badge b-green">Run ✓</span>`, with a result line: `<div class="why"><b>Result:</b> {{…}}</div>`;
- `<span class="badge b-blue">Partly run</span>`;
- `<span class="badge b-grey">Not yet run</span>`;
- `<span class="badge b-grey">Dropped</span>`, with the author's reason.

### Author decision card

```html
<!-- ============ AUTHOR DECISIONS ============ -->
<h2 id="decisions">Author decisions</h2>
<p class="small">Your answers to the last pass’s questions, what was done, and what’s left.</p>
<div class="card left-green" id="Q1">
  <strong>Q1. {{the decision, stated as the choice made}}</strong> <span class="badge b-green">Implemented</span>
  <div>{{You said … · what changed and where · anything left, marked “✅ Done” or still open inside a list}}</div>
</div>
```

A decision card can do more than record the answer:
- respond to it, e.g. "Agreed: …", or a respectful disagreement with the reason;
- critique the author's own draft of the change;
- offer a suggested sentence for them to adopt.

Badges and borders:

| Badge | Border | When |
|---|---|---|
| `b-green` "Implemented" | `left-green` | The answer has been carried out in the `.tex`. |
| `b-green` "Decided" | `left-green` | The answer needs no edit. |
| `b-blue` "Partly implemented" | `left-blue` | Some of it has been done. |
| `b-blue` "Suggestions" | `left-blue` | You asked for ideas rather than an edit. |

Unanswered questions get no card: they stay in "Questions for you".
