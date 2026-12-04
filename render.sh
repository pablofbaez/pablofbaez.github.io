#!/usr/bin/env bash
# Renders the English site to _site/ and the Spanish site to _site/es/,
# then prints both CV pages to PDF with headless Chrome.
set -euo pipefail
quarto render --profile en
quarto render --profile es --no-clean

chrome=$(command -v google-chrome || command -v chromium || command -v chromium-browser || true)
if [[ -z "$chrome" ]]; then
  echo "Chrome not found; skipping CV PDFs" >&2
  exit 0
fi
for page in _site/cv.html _site/es/cv.html; do
  "$chrome" --headless=new --disable-gpu --no-pdf-header-footer --virtual-time-budget=10000 \
    --print-to-pdf="${page%.html}.pdf" "file://$PWD/$page" 2>/dev/null
done
