#!/usr/bin/env bash
# Render PDF pages to PNG (to view with the Read tool) or extract their text.
#
# Usage:
#   render_pages.sh <pdf> <first> <last> <outdir> [dpi]    # PNGs: <outdir>/p01.png, p02.png, ...
#   render_pages.sh --text <pdf> <first> <last>            # page text to stdout
#
# Uses poppler (pdftoppm/pdftotext) if installed, otherwise macOS PDFKit via swift.
set -euo pipefail

mode=png
if [[ "${1:-}" == "--text" ]]; then mode=text; shift; fi
pdf="$1"; first="$2"; last="$3"; out="${4:-}"; dpi="${5:-110}"

if [[ $mode == png ]]; then
  mkdir -p "$out"
  if command -v pdftoppm >/dev/null; then
    pdftoppm -f "$first" -l "$last" -r "$dpi" -png "$pdf" "$out/p"
    # normalise names to p01.png
    for f in "$out"/p-*.png; do [ -e "$f" ] || continue; n=${f##*-}; n=${n%.png}; mv "$f" "$out/p$(printf %02d $((10#$n))).png"; done
    exit 0
  fi
elif command -v pdftotext >/dev/null; then
  for ((i=first; i<=last; i++)); do echo "=== PAGE $i"; pdftotext -f $i -l $i -layout "$pdf" -; done
  exit 0
fi

if [[ "$(uname)" == "Darwin" ]] && command -v swift >/dev/null; then
  script=$(mktemp -t render_pages).swift
  cat > "$script" <<'SWIFT'
import PDFKit
import AppKit
let a = CommandLine.arguments
let doc = PDFDocument(url: URL(fileURLWithPath: a[2]))!
let first = Int(a[3])!, last = min(Int(a[4])!, doc.pageCount)
if a[1] == "text" {
  for i in (first-1)..<last { print("=== PAGE \(i+1)"); print(doc.page(at: i)?.string ?? "") }
} else {
  let out = a[5]; let scale = CGFloat(Double(a[6])! / 72.0)
  for i in (first-1)..<last {
    guard let page = doc.page(at: i) else { continue }
    let b = page.bounds(for: .mediaBox)
    let w = Int(b.width * scale), h = Int(b.height * scale)
    let rep = NSBitmapImageRep(bitmapDataPlanes: nil, pixelsWide: w, pixelsHigh: h, bitsPerSample: 8,
      samplesPerPixel: 4, hasAlpha: true, isPlanar: false, colorSpaceName: .deviceRGB, bytesPerRow: 0, bitsPerPixel: 0)!
    NSGraphicsContext.saveGraphicsState()
    NSGraphicsContext.current = NSGraphicsContext(bitmapImageRep: rep)
    let ctx = NSGraphicsContext.current!.cgContext
    ctx.setFillColor(NSColor.white.cgColor); ctx.fill(CGRect(x: 0, y: 0, width: w, height: h))
    ctx.scaleBy(x: scale, y: scale); page.draw(with: .mediaBox, to: ctx)
    NSGraphicsContext.restoreGraphicsState()
    let name = String(format: "%@/p%02d.png", out, i + 1)
    try! rep.representation(using: .png, properties: [:])!.write(to: URL(fileURLWithPath: name))
  }
}
SWIFT
  swift "$script" "$mode" "$pdf" "$first" "$last" "$out" "$dpi"
  rm -f "$script"
  exit 0
fi

echo "No PDF renderer available: install poppler (brew install poppler / apt-get install poppler-utils)." >&2
exit 2
