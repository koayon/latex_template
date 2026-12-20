"""A chart style for papers: one strong colour for the point, greys for everything else.

Copy this folder into your coding repo. It only needs matplotlib.

    import paper_style as ps

    ps.use()
    fig, ax = ps.figure(ps.HALF)
    ps.bars(ax, ["Baseline", "Ours"], [35.7, 55.2], errors=[4.1, 3.8], highlight="Ours")
    ps.ylabel(ax, "Accuracy (%)")
    ps.save(fig, "figures/accuracy")

In LaTeX, include the PDF without a width, so that the text prints at the size set here:

    \\includegraphics{figures/accuracy.pdf}
"""

from pathlib import Path

import matplotlib as mpl
import matplotlib.pyplot as plt
from matplotlib import font_manager

HERE = Path(__file__).parent

# Printed widths in inches. The text is 5.5 inches wide in the COLM, ICLR and NeurIPS styles.
FULL, HALF, THIRD = 5.5, 2.65, 1.75

# The same colours as paper_sections/0__macros.tex
BLUE, VERMILLION, GREEN, ORANGE = "#0072B2", "#D55E00", "#009E73", "#E69F00"
INK, MUTED = "#262626", "#737373"
GREYS = ["#4D4D4D", "#7F7F7F", "#A6A6A6", "#C8C8C8"]  # for lines, which need telling apart
BAR_GREY = "#BDBDBD"


def use(font="palatino", post=False):
    """Switch on the style. Use font="times" for ICLR, NeurIPS and ICML.

    post=True makes the text 45% larger, for blog posts and slides.
    """
    for file in (HERE / "fonts").glob("*.ttf"):
        font_manager.fontManager.addfont(file)
    plt.style.use(HERE / "paper.mplstyle")
    if font == "times":
        mpl.rcParams.update({"font.family": "STIXGeneral", "mathtext.fontset": "stix"})
    else:
        mpl.rcParams.update(
            {
                "font.family": "Paper Pagella",
                "mathtext.fontset": "custom",
                "mathtext.rm": "Paper Pagella",
                "mathtext.it": "Paper Pagella:italic",
                "mathtext.bf": "Paper Pagella:bold",
                "mathtext.fallback": "stix",
            }
        )
    if post:
        for part in ("font", "axes.title", "axes.label", "xtick.label", "ytick.label", "legend.font"):
            key = "font.size" if part == "font" else part + "size"
            mpl.rcParams[key] *= 1.45


def figure(width=HALF, height=None, nrows=1, ncols=1, **kwargs):
    """Make a figure at its printed size."""
    height = height or (1.9 if width <= HALF else 2.2) * nrows
    return plt.subplots(nrows, ncols, figsize=(width, height), layout="constrained", **kwargs)


def colours(names, highlight=None, overrides=None):
    """Blue for the highlighted name and greys, dark to light, for the others."""
    rest = [n for n in names if n != highlight]
    result = {n: GREYS[min(i, len(GREYS) - 1)] for i, n in enumerate(rest)}
    if highlight is not None:
        result[highlight] = BLUE
    return {**result, **(overrides or {})}


def bars(ax, labels, values, errors=None, highlight=None, overrides=None, fmt="{:.1f}"):
    """Bars with their values on top, which makes the y-axis numbers unnecessary.

    Every bar is the same grey except the highlighted one. If a method has its own colour
    in your other figures, pass it here too: overrides={"Method X": ps.VERMILLION}.
    """
    palette = {name: BLUE if name == highlight else BAR_GREY for name in labels} | (overrides or {})
    errors = errors if errors is not None else [0] * len(values)
    ax.bar(labels, values, width=0.68, color=[palette[n] for n in labels])
    if any(errors):
        ax.errorbar(labels, values, yerr=errors, fmt="none", ecolor=INK, elinewidth=0.8)
    for i, (name, value, error) in enumerate(zip(labels, values, errors)):
        strong = name == highlight
        ax.annotate(
            fmt.format(value),
            (i, value + error),
            xytext=(0, 2.5),
            textcoords="offset points",
            ha="center",
            color=palette[name] if strong else INK,
            weight="bold" if strong else "normal",
        )
    ax.set_ylim(0, max(v + e for v, e in zip(values, errors)) * 1.12)
    ax.grid(False)
    ax.set_yticks([])
    ax.tick_params(axis="x", length=0)


def lines(ax, x, series, bands=None, highlight=None, overrides=None, markers=True):
    """Lines labelled at their right-hand end, so that no legend is needed.

    series: {name: values}. bands: {name: (low, high)}, for confidence intervals.
    """
    palette = colours(series, highlight, overrides)
    labels = []
    for name, y in sorted(series.items(), key=lambda item: item[0] == highlight):
        strong = name == highlight
        z = 4 if strong else 3
        if bands and name in bands:
            ax.fill_between(x, *bands[name], color=palette[name], alpha=0.15, lw=0, zorder=z - 2)
        ax.plot(
            x, y, color=palette[name], lw=1.8 if strong else 1.2, marker="o" if markers else None, zorder=z
        )
        labels.append(
            ax.annotate(
                name,
                (x[-1], y[-1]),
                xytext=(6, 0),
                textcoords="offset points",
                va="center",
                color=palette[name],
                weight="bold" if strong else "normal",
                annotation_clip=False,
            )
        )
    ax._end_labels = labels


def ylabel(ax, text):
    """A horizontal y-axis label above the chart, which is easier to read than a rotated one."""
    ax.annotate(
        text, (0, 1), xytext=(0, 6), xycoords="axes fraction", textcoords="offset points", ha="left", color=MUTED
    )


def region(ax, start, end, text=None):
    """Shade a range of x and say what it means."""
    ax.axvspan(start, end, color="#F0F0F0", lw=0, zorder=0)
    if text:
        ax.annotate(
            text,
            (start, 1),
            xycoords=("data", "axes fraction"),
            xytext=(4, -4),
            textcoords="offset points",
            va="top",
            style="italic",
            color=MUTED,
        )


def note(ax, text, point, offset=(15, 15)):
    """Explain one point on the chart. offset is in points."""
    ax.annotate(
        text,
        point,
        xytext=offset,
        textcoords="offset points",
        color=MUTED,
        arrowprops={"arrowstyle": "-", "color": "#8C8C8C", "lw": 0.6, "shrinkB": 3},
    )


def headline(fig, claim, detail=None):
    """Put the claim on the chart itself, for posts and slides. In a paper, put it in the caption."""
    fig.suptitle(claim, x=0.01, ha="left", weight="bold", size=1.25 * mpl.rcParams["font.size"])
    if detail:
        fig.axes[0].set_title(detail, weight="normal", color=MUTED, pad=2)


def _spread_end_labels(fig, gap=1.15):
    """Move labels apart vertically where they would overlap."""
    fig.draw_without_rendering()
    points = 72 / fig.dpi
    for ax in fig.axes:
        labels = sorted(
            getattr(ax, "_end_labels", []), key=lambda label: ax.transData.transform(label.xy)[1]
        )
        last = None
        for label in labels:
            y = ax.transData.transform(label.xy)[1] * points
            target = y if last is None else max(y, last + gap * label.get_size())
            label.xyann = (label.xyann[0], target - y)
            last = target


def save(fig, path, formats=("pdf", "png")):
    """Save at the exact size of the figure. The PDF is for the paper and the PNG for posts."""
    _spread_end_labels(fig)
    path = Path(path)
    path.parent.mkdir(parents=True, exist_ok=True)
    for ext in formats:
        # No timestamp, so that git only sees a change when the chart changes
        metadata = {"CreationDate": None} if ext == "pdf" else None
        # bbox_inches="tight" would change the size, and so the printed size of the text
        fig.savefig(path.with_suffix(f".{ext}"), metadata=metadata)
    plt.close(fig)
