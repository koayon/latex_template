# Plotting Guide

`paper_style.py` handles the fonts, sizes and colours. This guide covers the judgement calls.
Read it yourself, or give it to Claude with a chart to clean up:

> Clean up this plot using `plotting/PLOTTING.md` and `plotting/paper_style.py`.
> First tell me in one sentence what the chart should show. Then fix it, look at the result, and list what you changed.
> Never change the data.

## Before plotting

1. **Write the claim in one sentence.** That sentence opens the caption. If you can't write it, the chart isn't ready.
2. **Keep only what supports the claim.** Move everything else to the appendix or cut it.
3. **Pick the simplest chart that shows it:**
   - comparing a few methods: bars, sorted by value or in the paper's usual order
   - a trend: lines, but more than about four get hard to read
   - noisy data: the points drawn faintly, with a smoothed line on top (say in the caption how you smoothed it)
   - the same comparison in several settings: small panels with shared axes
   - two or three numbers: a sentence, not a chart

## Making the point obvious

4. **One strong colour for the point, grey for everything else.** Use a second colour only for a second comparison that the text discusses.
   A new colour suggests a new category, so for emphasis within one category use a lighter or darker shade.
5. **Same method, same colour, same order** in every figure, table and caption. Set them once at the top of the plotting code.
6. **Label lines and bars directly.** Use a legend only when direct labels would collide, and put it in the same order as the data.
7. **Explain the important part on the chart** with one short note or a shaded region. One is usually enough.
   Shade a region grey if it is background (`ps.region`), or in colour if it is the main message (`ax.axvspan(start, end, color=ps.BLUE, alpha=0.1, lw=0)`).

## Being honest

8. **Show uncertainty**, and say in the caption what it is (standard deviation, standard error or a 95% interval) and over how many runs or examples.
9. **Bars start at zero.** Lines don't have to, but say so if the axis is cut.
10. **Panels that will be compared share an axis range.** Don't use two y-axes in one panel.
11. **Say which direction is better** if it isn't obvious, e.g. "Loss (lower is better)".

## Removing clutter

12. **Remove anything that can go without losing meaning:** boxes, heavy gridlines, repeated axis labels, extra ticks, decimals that don't matter.
13. **Don't give the same number twice.** If the values are on the bars, drop the y-axis numbers.
14. **Use words, not code names:** "Accuracy (%)", not `acc_mean`. Include the units.
15. **No title on figures in a paper**, because the caption does that job. Put the claim on the chart (`ps.headline`) for posts and talks.

## Size and files

16. **Make the figure at its printed size** (`ps.FULL`, `ps.HALF` or `ps.THIRD`) and include it in LaTeX without a width. Text is then 8pt on the page.
17. **Save with `ps.save`.** Don't use `bbox_inches="tight"`, which changes the size.
18. **Keep the plotting script and its data** next to the figure, so that anyone can redraw it.

## For posts and talks only

Papers have a caption and a patient reader. Posts and talks have neither, so put more words on the chart.
`plotting/examples/post.png` shows all of these together.

19. **Use bigger text:** `ps.use(post=True)`.
20. **Put the claim on the chart** with `ps.headline`. If your tool makes it easy, colour the key words to match the data.
21. **Say why, next to the data.** Add a short reason beside the line or bar that matters (`ps.note`), and a dashed reference line such as chance or human performance.
22. **Fade what matters least.** Draw minor baselines in pale grey without labels, and leave the point markers off the lines (`markers=False`).

## Final check

Look at the saved image, not only the code:

- Cover the caption. Is the claim clear within five seconds?
- Can you read everything at the printed size?
- Does it still work in greyscale and for a colour-blind reader?
- Does any text overlap or run off the edge?

See also `notes/visuals.md` in the paper template for advice on captions.
