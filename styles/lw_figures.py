#!/usr/bin/env python3
"""lw_figures.py: renders each figure of the paper as one PNG for `make lw_md`.

LessWrong's Markdown editor can't place images side by side, set their width or
show PDFs, so each LaTeX figure environment becomes a single PNG that looks like
the figure in the paper (panels side by side, the "(a)"/"(b)" sub-labels and
shared legends included; the main caption stays in the Markdown as text).

The script is a filter on the flattened LaTeX that `make lw_md` feeds to pandoc:
  * reads the flattened paper on stdin and writes it back on stdout, with every
    \\includegraphics inside a figure pointing at that figure's PNG (blog.lua then
    prints the same image once per panel, and lw.lua keeps only one);
  * writes <outdir>/build/figures.tex: the paper's preamble from main.tex and one
    page per figure (the figure without its main caption and label), builds it
    with pdflatex, and crops each page to a PNG in <outdir>.

Every PNG is cropped to the full text width of the paper (plus a small margin),
even when the figure is narrower, so all images share one pixel width: LessWrong
scales them all to the column width and each figure keeps its size relative to
the text, with fonts the same size across figures, as in the PDF.

PNGs are named after the figure's \\label plus a hash of the image
(fig:hook_figure -> fig-hook_figure-1a2b3c4d.png): LessWrong copies each image to
its own CDN and caches it by URL, so a changed figure needs a new URL. A
\\ContinuedFloat figure arrives as \\label{fig:continued-N} (rewritten by the
makefile), is named fig-continued-N-<hash>.png, and carries on the panel letters
of the figure before it. In a two-column style, figure* is drawn at the full text
width and figure at the width of one column. Figures made of subtables
(labels starting "tab:") are tables, so they are left alone. Old fig-*.png files
in the output directory are deleted on each run.

Images are linked as <url-base>/<file>, or, for images hosted one by one (imgur,
or LessWrong's own image hosting), by the URL listed for <file> in --url-map. A
changed figure gets a new file name, so it falls back to <url-base> (with a
warning) until its new URL is added.
"""

import argparse
import hashlib
import re
import subprocess
import sys
from pathlib import Path

FIGURE_RE = re.compile(r"(\\begin\{figure\*?\}(?:\s*\[[^\]]*\])?)(.*?)(\\end\{figure\*?\})", re.S)
SUBFIGURE_RE = re.compile(r"\\begin\{subfigure\}.*?\\end\{subfigure\}", re.S)
GRAPHICS_RE = re.compile(r"\\includegraphics\s*(\[[^\]]*\])?\s*\{[^}]*\}")


def strip_comments(tex):
    # Keep the % itself so line joining is unchanged; only the comment text goes,
    # so commented-out figures can't be picked up.
    return re.sub(r"(?<!\\)%.*", "%", tex)


def braced_end(s, i):
    """Index just past the {...} group that starts at s[i] == '{'."""
    depth, j = 0, i
    while j < len(s):
        if s[j] == "\\":
            j += 2
            continue
        if s[j] == "{":
            depth += 1
        elif s[j] == "}":
            depth -= 1
            if depth == 0:
                return j + 1
        j += 1
    raise ValueError("unbalanced braces in figure")


def remove_command(s, name):
    """Remove every top-level \\name[opt]{arg} from s (balanced braces)."""
    out, i = [], 0
    pat = re.compile(r"\\" + name + r"\b\s*(\[[^\]]*\])?\s*")
    while True:
        m = pat.search(s, i)
        if not m:
            out.append(s[i:])
            return "".join(out)
        out.append(s[i:m.start()])
        j = m.end()
        if j < len(s) and s[j] == "{":
            j = braced_end(s, j)
        i = j


def top_level(body):
    """Split the figure body into (is_subfigure, text) chunks."""
    chunks, i = [], 0
    for m in SUBFIGURE_RE.finditer(body):
        chunks.append((False, body[i:m.start()]))
        chunks.append((True, m.group(0)))
        i = m.end()
    chunks.append((False, body[i:]))
    return chunks


def figure_name(body, n):
    cont = re.search(r"\\label\{(fig:continued-\d+)[@}]", body)
    if cont:
        label = cont.group(1)
    else:
        outer = "".join(t for sub, t in top_level(body) if not sub)
        labels = re.findall(r"\\label\{([^}]*)\}", outer)
        label = labels[-1] if labels else f"fig:auto-{n}"
    return re.sub(r"[^A-Za-z0-9_-]+", "-", label)


def composite_body(body):
    """The figure as it will be drawn in the PNG: no main caption or label."""
    parts = []
    for sub, text in top_level(body):
        if not sub:
            text = remove_command(text, "caption")
            text = remove_command(text, "label")
            text = text.replace("\\ContinuedFloat", "")
        parts.append(text)
    return "".join(parts)


def preamble(main_tex):
    tex = Path(main_tex).read_text()
    return tex[: tex.index("\\begin{document}")]


def run(cmd, **kw):
    return subprocess.run(cmd, check=True, capture_output=True, text=True, **kw)


def render(figures, main_tex, outdir, dpi, pad_pt):
    build = outdir / "build"
    build.mkdir(parents=True, exist_ok=True)
    pages = []
    for name, body, wide in figures:
        # [H] and not figure*, which would float to another page
        pages.append(("\\LWwide" if wide else "\\LWnarrow") + "\\begin{figure}[H]" + body
                     + "\\end{figure}\n\\thispagestyle{empty}\n\\clearpage\n")
    doc = (
        preamble(main_tex)
        + "\\pagestyle{empty}\n\\begin{document}\n"
        # Switch between one and two columns, if the style has two.
        + "\\makeatletter\\newif\\ifLWtwo\\if@twocolumn\\LWtwotrue\\fi\n"
        + "\\def\\LWwide{\\ifLWtwo\\if@twocolumn\\onecolumn\\fi\\fi}\n"
        + "\\def\\LWnarrow{\\ifLWtwo\\if@twocolumn\\else\\twocolumn\\fi\\fi}\\makeatother\n"
        # icml2026.sty stops with an error at the end of a document without a title.
        + "\\csname icml@noticeprintedtrue\\endcsname\n"
        # Text block geometry, read back from the log to crop to the text width.
        + "\\typeout{LWGEOM \\the\\hoffset;\\the\\oddsidemargin;\\the\\textwidth;"
        + "\\the\\paperwidth;\\the\\paperheight}\n"
        + "".join(pages)
        + "\\end{document}\n"
    )
    tex_path = build / "figures.tex"
    tex_path.write_text(doc)
    # Built from the repo root so the preamble's relative paths (styles/,
    # paper_sections/) and the figure paths resolve as they do for main.tex.
    result = subprocess.run(
        ["pdflatex", "-interaction=nonstopmode", "-halt-on-error",
         f"-output-directory={build}", str(tex_path)],
        capture_output=True, text=True,
    )
    if result.returncode != 0:
        sys.stderr.write(result.stdout[-3000:])
        sys.exit("lw_figures.py: pdflatex failed on " + str(tex_path))
    log = (build / "figures.log").read_text(errors="replace")
    geom = re.search(r"LWGEOM ([\d.-]+)pt;([\d.-]+)pt;([\d.]+)pt;([\d.]+)pt;([\d.]+)pt", log)
    hoff, oddside, textwidth, paperw, paperh = (float(g) for g in geom.groups())
    # TeX points (1/72.27in) -> PDF points (1/72in).
    tp = 72 / 72.27
    left = (72.27 + hoff + oddside) * tp
    right = left + textwidth * tp
    pdf = build / "figures.pdf"
    bbox = run(["gs", "-q", "-dNOPAUSE", "-dBATCH", "-sDEVICE=bbox", str(pdf)]).stderr
    boxes = [tuple(map(float, m.groups())) for m in
             re.finditer(r"%%HiResBoundingBox: ([\d.]+) ([\d.]+) ([\d.]+) ([\d.]+)", bbox)]
    if len(boxes) != len(figures):
        sys.exit(f"lw_figures.py: expected {len(figures)} pages, got {len(boxes)}")
    scale = dpi / 72
    page_h = paperh * tp
    for page, ((name, _, _), (x0, y0, x1, y1)) in enumerate(zip(figures, boxes), start=1):
        cx0 = min(left, x0) - pad_pt
        cx1 = max(right, x1) + pad_pt
        top = page_h - y1 - pad_pt
        bottom = page_h - y0 + pad_pt
        run(["pdftoppm", "-png", "-r", str(dpi), "-f", str(page), "-l", str(page),
             "-x", str(round(cx0 * scale)), "-y", str(round(top * scale)),
             "-W", str(round((cx1 - cx0) * scale)), "-H", str(round((bottom - top) * scale)),
             "-singlefile", str(pdf), str(build / name)])
    for old in outdir.glob("fig-*.png"):
        old.unlink()
    files = {}
    for name, _, _ in figures:
        png = (build / f"{name}.png").read_bytes()
        files[name] = f"{name}-{hashlib.sha256(png).hexdigest()[:8]}.png"
        (outdir / files[name]).write_bytes(png)
    return files


def main():
    ap = argparse.ArgumentParser(description=__doc__.split("\n")[0])
    ap.add_argument("--main", default="main.tex", help="main .tex file (for the preamble)")
    ap.add_argument("--outdir", default="lw_figures", help="where the PNGs go")
    ap.add_argument("--url-base", default="",
                    help="URL the PNGs will be hosted under; default: the relative outdir path")
    ap.add_argument("--url-map", default="",
                    help="file of '<png file name> <url>' lines, for images hosted one by one "
                         "(e.g. imgur, or LessWrong itself); takes precedence over --url-base")
    ap.add_argument("--dpi", type=int, default=250)
    ap.add_argument("--pad", type=float, default=4.0, help="margin around each figure (pt)")
    args = ap.parse_args()

    tex = strip_comments(sys.stdin.read())
    outdir = Path(args.outdir)
    base = args.url_base.rstrip("/") if args.url_base else args.outdir.rstrip("/")

    # Pass 1: find the figures. Pass 2 (after rendering, once the hashed file
    # names are known): point their \\includegraphics at the PNGs.
    figures = []
    had_panels = False  # whether the figure before this one had any
    for m in FIGURE_RE.finditer(tex):
        body = m.group(2)
        if not re.search(r"\\label\{tab:", body):
            name = figure_name(body, len(figures) + 1)
            # Carry on the panel letters: (c) after (b), and not (a) again.
            carry_on = name.startswith("fig-continued-") and had_panels
            start = "\\ContinuedFloat" if carry_on else ""
            had_panels = carry_on or bool(SUBFIGURE_RE.search(body))
            figures.append((name, start + composite_body(body), "figure*" in m.group(1)))
    names = [f for f, _, _ in figures]
    if len(set(names)) != len(names):
        sys.exit("lw_figures.py: two figures share a label: " + ", ".join(names))
    files = render(figures, args.main, outdir, args.dpi, args.pad)
    url_map = {}
    if args.url_map:
        for line in Path(args.url_map).read_text().splitlines():
            parts = line.split()
            if len(parts) == 2 and not line.lstrip().startswith("#"):
                url_map[Path(parts[0]).name] = parts[1]
        missing = [f for f in files.values() if f not in url_map]
        if missing:
            sys.stderr.write("lw_figures.py: not in " + args.url_map + " (new or changed figures; "
                             "upload them and add their URLs): " + ", ".join(missing) + "\n")

    n = 0

    def rewrite(m):
        nonlocal n
        begin, body, end = m.groups()
        if re.search(r"\\label\{tab:", body):
            return m.group(0)
        n += 1
        file = files[figure_name(body, n)]
        src = url_map.get(file, f"{base}/{file}")
        return begin + GRAPHICS_RE.sub(lambda _: "\\includegraphics{" + src + "}", body) + end

    sys.stdout.write(FIGURE_RE.sub(rewrite, tex))
    sys.stderr.write(f"lw_figures.py: wrote {len(figures)} PNGs to {outdir}/\n")


if __name__ == "__main__":
    main()
