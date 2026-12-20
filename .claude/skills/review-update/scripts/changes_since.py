#!/usr/bin/env python3
"""Split the changes since a previous review into the author's revisions and other reviews' edits.

Usage: changes_since.py <repo-root> <previous-report.html> <out-dir> <snapshot_source.sh>

Each review saves two snapshots of the source next to its report:
    reviews/<date>/.snapshots/<report-stem>/before/   taken before the review edited anything
    reviews/<date>/.snapshots/<report-stem>/after/    taken once its edits were done
Starting from the previous report's after/ snapshot, this script walks every later review's before/after
pair in time order (any review type), takes a fresh snapshot of the current source, and writes:
    <out-dir>/now/            the fresh snapshot: the source before this pass edits anything
    <out-dir>/author.diff     the author's changes: previous after/ -> next review's before/ -> ... -> now
    <out-dir>/reviews.diff    each intervening review's own edits (its before/ -> after/)
    <out-dir>/summary.txt     the segments, intervening reports, changed files and regenerated figures
It also lists later reports that have no snapshots, whose edits can't be separated from the author's.

Exit status: 0 on success; 2 if the previous report has no after/ snapshot. Then author.diff is empty and the
author's changes must be inferred from the report's quoted passages, but now/, reviews.diff (for later reviews
that do have snapshots) and summary.txt are still written.
No git is involved.
"""

import subprocess
import sys
from pathlib import Path

IGNORED = {"SNAPSHOT_INFO", "FIGURES.sha1", "REVIEW_COMMENTS.txt"}


def taken(snapshot: Path) -> str:
    info = snapshot / "SNAPSHOT_INFO"
    if info.exists():
        for line in info.read_text().splitlines():
            if line.startswith("taken:"):
                return line.split(":", 1)[1].strip()
    return ""


def files(snapshot: Path) -> dict:
    return {
        str(p.relative_to(snapshot)): p
        for p in snapshot.rglob("*")
        if p.is_file() and p.name not in IGNORED
    }


def figures(snapshot: Path) -> dict:
    path = snapshot / "FIGURES.sha1"
    out = {}
    if path.exists():
        for line in path.read_text().splitlines():
            parts = line.split(None, 1)
            if len(parts) == 2:
                out[parts[1]] = parts[0]
    return out


def compare(a: Path, b: Path) -> list:
    fa, fb = files(a), files(b)
    changes = []
    for name in sorted(set(fa) | set(fb)):
        if name not in fa:
            changes.append(f"A {name}")
        elif name not in fb:
            changes.append(f"D {name}")
        elif fa[name].read_bytes() != fb[name].read_bytes():
            changes.append(f"M {name}")
    ga, gb = figures(a), figures(b)
    for name in sorted(set(ga) | set(gb)):
        if ga.get(name) != gb.get(name):
            kind = "added" if name not in ga else "removed" if name not in gb else "regenerated"
            changes.append(f"F {name} ({kind})")
    return changes


def diff(a: Path, b: Path) -> str:
    cmd = ["diff", "-ruN"] + [x for name in sorted(IGNORED) for x in ("-x", name)] + [str(a), str(b)]
    result = subprocess.run(cmd, capture_output=True, text=True)
    if result.returncode > 1:
        sys.exit(f"diff failed: {result.stderr}")
    return result.stdout


def main() -> None:
    if len(sys.argv) != 5:
        sys.exit(__doc__)
    root, prev_report, out, snap_script = (Path(x).resolve() for x in sys.argv[1:])
    out.mkdir(parents=True, exist_ok=True)
    reviews = root / "reviews"

    subprocess.run(["bash", str(snap_script), str(root), str(out / "now")], check=True, capture_output=True)

    prev_dir = prev_report.parent / ".snapshots" / prev_report.stem
    prev_after = prev_dir / "after"
    summary = [f"Previous report: {prev_report.relative_to(root)}"]

    # Without snapshot timestamps, only the date folder orders reports. A report's modification time is no
    # guide (appending Author decisions changes it), so same-day reports count as later and are flagged.
    same_day = []

    def is_later(report: Path) -> bool:
        if report.parent.name == prev_report.parent.name:
            same_day.append(str(report.relative_to(root)))
            return True
        return report.parent.name > prev_report.parent.name

    have_prev = prev_after.exists()
    if have_prev:
        start_time = taken(prev_after)
        summary.append(f"Previous after/ snapshot taken: {start_time}")
    else:
        summary.append("NO SNAPSHOT for the previous report: the author's changes must be inferred from its quoted passages.")

    # Later reviews with snapshots, in time order; later reports without them are listed as warnings.
    intervening, unsnapshotted = [], []
    for report in sorted(reviews.glob("*/*.html")):
        if report.parent.name == "demo" or report == prev_report:
            continue
        snap = report.parent / ".snapshots" / report.stem
        after = snap / "after"
        before = snap / "before" if (snap / "before").exists() else after
        if not after.exists():
            if is_later(report):
                unsnapshotted.append(str(report.relative_to(root)))
            continue
        if (taken(before) > start_time) if have_prev else is_later(report):
            intervening.append((taken(before), snap, before, after))
    intervening.sort()

    author_parts, review_parts = [], []
    summary.append("")
    start = prev_after
    for when, snap, before, after in intervening:
        label = f"{snap.parent.parent.name}/{snap.name}"
        if have_prev:
            seg = compare(start, before)
            author_parts.append(f"### Author changes up to the {label} review ({when})\n" + diff(start, before))
            summary.append(f"Author segment up to {label}: {len(seg)} changes")
            summary += [f"  {c}" for c in seg]
        if before == after:
            summary.append(f"WARNING: {label} has no before/ snapshot; its edits can't be separated from the author's.")
        else:
            seg = compare(before, after)
            review_parts.append(f"### Edits made by the {label} review\n" + diff(before, after))
            summary.append(f"Edits by the {label} review: {len(seg)} changes")
            summary += [f"  {c}" for c in seg]
        start = after

    if have_prev:
        seg = compare(start, out / "now")
        author_parts.append("### Author changes up to now\n" + diff(start, out / "now"))
        summary.append(f"Author segment up to now: {len(seg)} changes")
        summary += [f"  {c}" for c in seg]

    if unsnapshotted:
        summary.append("")
        summary.append("Later reports without snapshots (their edits are mixed in with the author's):")
        summary += [f"  {r}" for r in unsnapshotted]
    if same_day:
        summary.append("")
        summary.append("Same-day reports, treated as later although their order is uncertain:")
        summary += [f"  {r}" for r in sorted(set(same_day))]

    (out / "author.diff").write_text("\n".join(author_parts))
    (out / "reviews.diff").write_text("\n".join(review_parts))
    (out / "summary.txt").write_text("\n".join(summary) + "\n")
    print("\n".join(summary))
    sys.exit(0 if have_prev else 2)


if __name__ == "__main__":
    main()
