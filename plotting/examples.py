"""Draws one example of each kind of chart, with made-up numbers: python examples.py"""

from pathlib import Path

import numpy as np
import paper_style as ps

OUT = Path(__file__).parent / "examples"
ps.use()
PNG = ("png",)  # leave this out in real use, to get the PDF for the paper as well

# 1. Comparing methods
names = ["Baseline 1", "Baseline 2", "Baseline 3", "Ours"]
fig, ax = ps.figure(ps.HALF)
ps.bars(ax, names, [31.1, 35.7, 37.7, 55.2], errors=[3.6, 3.8, 3.7, 3.7], highlight="Ours")
ps.ylabel(ax, "Accuracy (%)")
ps.save(fig, OUT / "bars", PNG)

# 2. A trend, with the part that matters explained on the chart
x = np.arange(0, 57, 8)
series = {
    "Ours": np.array([3, 15, 16, 25, 27, 40, 39, 36]),
    "Baseline 1": np.array([0, 1, 1, 7, 4, 27, 18, 21]),
    "Baseline 2": np.array([0, 0, 0, 1, 3, 23, 17, 20]),
}
fig, ax = ps.figure(ps.HALF)
ps.region(ax, 0, 32, "only ours works here")
ps.lines(ax, x, series, bands={"Ours": (series["Ours"] - 4, series["Ours"] + 4)}, highlight="Ours")
ps.ylabel(ax, "Accuracy (%)")
ax.set_xlabel("Layer")
ax.set_xticks(x[::2])
ax.set_ylim(0, 50)
ps.save(fig, OUT / "lines", PNG)

# 3. The same comparison in several settings: small panels with shared axes
fig, axes = ps.figure(ps.FULL, 1.7, ncols=3, sharey=True)
for i, (ax, title) in enumerate(zip(axes, ["Small model", "Medium model", "Large model"])):
    scale = 0.6 + 0.2 * i
    panel = {name: y * scale for name, y in series.items() if name != "Baseline 2"}
    ps.lines(ax, x, panel, highlight="Ours", markers=False)
    for label in ax._end_labels if i < 2 else []:
        label.set_visible(False)  # label the lines once, in the last panel
    ax.set_title(title)
    ax.set_xticks([0, 16, 32, 48])
axes[1].set_xlabel("Layer")
axes[0].set_ylabel("Accuracy (%)")
axes[0].set_ylim(0, 45)
ps.save(fig, OUT / "panels", PNG)

# 4. The same trend for a post or a talk: bigger text and more words (see PLOTTING.md)
ps.use(post=True)
fig, ax = ps.figure(5, 3.4)
for scale in (0.5, 0.65, 0.8):  # minor baselines, faded and not labelled
    ax.plot(x, series["Baseline 2"] * scale, color="#CFCFCF", lw=0.8, zorder=2)
ax.axhline(10, color="#8C8C8C", lw=0.8, ls="--", zorder=1)
ax.annotate("chance", (18, 10), xytext=(0, 3), textcoords="offset points", color=ps.MUTED, style="italic")
main = {"Ours": series["Ours"], "Best baseline": series["Baseline 1"]}
ps.lines(ax, x, main, highlight="Ours", markers=False)
ps.note(ax, "already works\nat layer 8", (8, 15), (-22, 38))
ps.headline(fig, "Our method works much earlier in the model", "Accuracy, %")
ax.set_xlabel("Layer")
ax.set_xticks(x[::2])
ax.set_ylim(0, 46)
ps.save(fig, OUT / "post", PNG)
