#!/usr/bin/env bash
# Build the paper and summarise the LaTeX log, so a before/after comparison is easy.
#
# Usage: check_build.sh [main.tex] [out.txt]
#   Runs `make pdf` if the makefile has that target, otherwise latexmk, then writes a summary
#   (build status, pages, errors, undefined refs/citations, multiply defined labels,
#   overfull/underfull boxes, missing files) to stdout and to out.txt if given.
#   Compare the summary from before your edits with the one after.
main="${1:-main.tex}"; out="${2:-}"; log="${main%.tex}.log"
if grep -qE '^pdf:' makefile Makefile 2>/dev/null; then make pdf >/tmp/check_build_$$.txt 2>&1; status=$?
else latexmk -pdf -interaction=nonstopmode -file-line-error "$main" >/tmp/check_build_$$.txt 2>&1; status=$?; fi
{
  echo "build_exit_status: $status"
  echo "pages: $(grep -oE 'Output written on .*\(([0-9]+) pages?' "$log" | grep -oE '[0-9]+ page' | grep -oE '[0-9]+' | tail -1)"
  echo "errors: $(grep -cE '^! |^.*:[0-9]+: ' "$log")"
  echo "undefined_references: $(grep -cE 'Reference .* undefined' "$log")"
  echo "undefined_citations: $(grep -cE 'Citation .* undefined' "$log")"
  echo "multiply_defined_labels: $(grep -cE 'multiply defined' "$log")"
  echo "overfull_boxes: $(grep -cE '^Overfull' "$log")"
  echo "underfull_boxes: $(grep -cE '^Underfull' "$log")"
  echo "missing_files: $(grep -cE 'not found|File .* not found' "$log")"
  echo "--- details (errors, undefined, overfull) ---"
  grep -nE '^! |^.*:[0-9]+: |Reference .* undefined|Citation .* undefined|multiply defined|^Overfull' "$log" | head -40
  [ $status -ne 0 ] && { echo "--- build output tail ---"; tail -20 /tmp/check_build_$$.txt; }
} | tee ${out:+"$out"}
rm -f /tmp/check_build_$$.txt
exit $status
