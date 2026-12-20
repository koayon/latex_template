# Section Guide: Introduction (and Contributions)

**Why it matters.** The intro is both an extended abstract and a gate. Most readers won't get past it, though they may skip ahead to the pictures. It should describe the paper's narrative on about one page, the way you'd explain the work to a smart friend at a whiteboard. "If you don't have someone's attention by now, you've lost them."

The intro *makes the claims*. The body exists to back them up.

## Structural checks

**The questions an intro answers**, usually about one paragraph each (Widom, Foerster, the template):
1. **What is the problem?**
2. **Why is it interesting and important, and to whom?**
3. **Why is it hard?** Does the naive approach work?
4. **Why hasn't it been solved before?** How does this paper reframe it?
5. **What are the key components of the solution?** Show them in a figure.
6. **What are the results**, with numbers? (Lipton: "don't tease the reader".)
7. **What are the implications and limitations?**

**Shape: a narrowing gap** (Mensh & Kording, rule 6). Each paragraph grows narrower: big problem in the field, a narrower problem inside it, this paper's specific gap, then the summary of the approach and results. Each paragraph moves from what is known to what remains unknown. There is no broad literature review; that belongs in Related Work.

**Other structural checks:**
- **Opening.** Start from why *we* care about the problem, with a concrete example or observation. Avoid a nebulous appeal to "the literature" or "much recent interest" (Simon Peyton Jones: "molehills not mountains"). A sentence that could open any ML paper wastes "the most precious real estate" (Lipton). Claims like "increasingly important" need *recent* citations.
- **Running example.** Ideally one concrete example is introduced here and recurs through the paper ("example → general problem → solution").
- **Say the payoff.** If the point is "A, therefore B", where B is good news about the work, say both. Don't just state A modestly (template guidance; Steinhardt: "don't make the reader wait for the payoff").
- **Direct route.** Take the most direct route to the idea, not the chronological path of discovery.
- **Novelty is clear.** It must be unambiguous what is new and what is prior work. Name the new difficulty that was overcome (Terry Tao: use the intro to "sell" the key points: merits, novelty, consequences).
- **Contributions list:**
  - a bulleted list of 2–4 items;
  - each item a *refutable* claim ("We show X outperforms Y on Z"), never "We study…" (Simon Peyton Jones);
  - each item forward-references the section, figure or table with its evidence;
  - the list matches the abstract's claims and the paper's actual evidence.
- **Hook figure.** There is a figure on page 1 or the top of page 2 that conveys the central point. The text refers to it.
- **Self-contained.** A reader who stops after the intro knows the whole story. Don't worry about spoiling the paper (Neel Nanda).
- **No standalone roadmap paragraph** ("The rest of the paper is organised as follows…"). Forward-reference from the narrative and contributions instead (Simon Peyton Jones, Cochrane).
- **No future work here** (Farquhar), and no long recap of prior work.
- **Length:** about 1 page, rarely more than 1.5 (Farquhar).

## Polishing checks
- **First sentence.** Is it worth an unusually large amount of time? A striking, *concrete* opener beats a generic one.
- **Paragraph openers.** Each paragraph opens with its point. Reading the first sentences in order should retell the intro (Karpathy).
- **Terms.** Terms introduced here are the canonical ones used through the rest of the paper.
- **Concrete over abstract.** Examples and numbers beat adjectives.
- **Balanced confidence.** Avoid both overclaiming and false modesty. Limitations appear briefly and honestly.

**Sources:** the author's `notes/intro.md` and the template's comments; Widom; Simon Peyton Jones; Mensh & Kording; Lipton; Steinhardt; Terry Tao; Farquhar; Foerster; Neel Nanda; Carlini ("an idea can only land if the reader is in the right frame of mind").

**Repo notes to read too, if they exist** (paths relative to the paper root; skip any that are missing):
- `notes/intro.md`
- `notes/cheatsheet.md` → 'Introduction'
- `notes/paper_structure.png` and `notes/10_rules.png` (Mensh & Kording)
- The intro's `%` comments in the .tex (the template spells out what it expects)

For fuller summaries of the external sources cited above, see `../sources.md`.
