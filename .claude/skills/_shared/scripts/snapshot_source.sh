#!/usr/bin/env bash
# Snapshot the paper's source so a later follow-up pass (the review-update skill) can see what changed.
#
# Usage: snapshot_source.sh <repo-root> <dest-dir> [<before-dir>]
#
# <repo-root> is the paper's root, the directory that holds the main .tex file.
# Copies every .tex and .bib file under it into <dest-dir>, keeping relative paths, and writes
#   <dest-dir>/FIGURES.sha1         one checksum per figure image (png, jpg, pdf, svg, eps) below the root,
#                                   so a diff of two snapshots shows which figure images were regenerated;
#   <dest-dir>/SNAPSHOT_INFO        when the snapshot was taken (to the second) and what it holds.
# With <before-dir>, a snapshot taken before this review's edits, it also writes
#   <dest-dir>/REVIEW_COMMENTS.txt  every "% REVIEW" comment line added since <before-dir>, as "file: text",
#                                   so a follow-up pass knows exactly which REVIEW comments this review wrote.
#
# The review skills keep two snapshots per report:
#   reviews/<date>/.snapshots/<report-stem>/before/   taken at setup, before any edit
#   reviews/<date>/.snapshots/<report-stem>/after/    taken once the report is written (with <before-dir>)
#
# If <dest-dir> already holds a snapshot, it is replaced; any other non-empty directory is refused.
# Skips reviews/, .claude/ and hidden directories (.git, .latexdiff, ...). PDFs at the root are build
# outputs (main.pdf, blog exports), so the figure checksums only cover files in subdirectories.
# No git is involved: the author manages version control.

set -euo pipefail

root="${1:?usage: snapshot_source.sh <repo-root> <dest-dir> [<before-dir>]}"
dest="${2:?usage: snapshot_source.sh <repo-root> <dest-dir> [<before-dir>]}"
before="${3:-}"

root="$(cd "$root" && pwd)"
# Re-taking a snapshot replaces it, so files deleted since don't linger. Only ever clear an earlier snapshot.
if [[ -d "$dest" && -n "$(ls -A "$dest")" ]]; then
  if [[ -f "$dest/SNAPSHOT_INFO" ]]; then
    rm -rf "$dest"
  else
    echo "Refusing to write into $dest: it is not empty and is not an earlier snapshot." >&2
    exit 1
  fi
fi
mkdir -p "$dest"
dest="$(cd "$dest" && pwd)"

if command -v shasum >/dev/null 2>&1; then
  hash_cmd=(shasum -a 1)
else
  hash_cmd=(sha1sum)
fi

cd "$root"

prune=( \( -path ./reviews -o -path ./.claude -o -path './.*' -o -name node_modules \) -prune -o )

count=0
while IFS= read -r -d '' f; do
  mkdir -p "$dest/$(dirname "$f")"
  cp -p "$f" "$dest/$f"
  count=$((count + 1))
done < <(find . "${prune[@]}" -type f \( -name '*.tex' -o -name '*.bib' \) -print0)

find . "${prune[@]}" -type f -path './*/*' \
  \( -iname '*.png' -o -iname '*.jpg' -o -iname '*.jpeg' -o -iname '*.pdf' -o -iname '*.svg' -o -iname '*.eps' \) \
  -print0 | sort -z | xargs -0 "${hash_cmd[@]}" > "$dest/FIGURES.sha1" 2>/dev/null || true

review_count=""
if [[ -n "$before" ]]; then
  before="$(cd "$before" && pwd)"
  tmp="$(mktemp)"
  diff -ruN -x SNAPSHOT_INFO -x FIGURES.sha1 -x REVIEW_COMMENTS.txt "$before" "$dest" | awk -v d="$dest/" '
    /^\+\+\+ / { f = $2; if (index(f, d) == 1) f = substr(f, length(d) + 1); next }
    /^\+[[:space:]]*%[[:space:]]*REVIEW/ { line = substr($0, 2); sub(/^[[:space:]]+/, "", line); print f ": " line }
  ' > "$tmp" || true
  mv "$tmp" "$dest/REVIEW_COMMENTS.txt"
  review_count="$(wc -l < "$dest/REVIEW_COMMENTS.txt" | tr -d ' ')"
fi

{
  echo "taken: $(date '+%Y-%m-%d %H:%M:%S')"
  echo "repo: $root"
  echo "source files: $count"
  echo "figure images: $(wc -l < "$dest/FIGURES.sha1" | tr -d ' ')"
  if [[ -n "$before" ]]; then
    echo "compared with: $before"
    echo "REVIEW comments added: $review_count"
  fi
} > "$dest/SNAPSHOT_INFO"

echo "Snapshot written to $dest ($count source files${review_count:+, $review_count REVIEW comments added})."
