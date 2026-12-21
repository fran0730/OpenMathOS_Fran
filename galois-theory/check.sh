#!/usr/bin/env bash
# Check the Galois theory project: its Lean files and its LaTeX notes.
#   ./check.sh
# One line per step; exit status 0 only if everything is fine.
set -u
cd "$(dirname "$0")"
fail=0

echo "== Lean (7 sections + root) =="
if ./lean/check.sh; then
  echo "   Lean: OK"
else
  echo "   Lean: FAILED"
  fail=1
fi

echo "== Lean tutorial =="
if out=$(./lean/check.sh Tutorial 2>&1); then
  echo "   Tutorial: OK"
else
  echo "$out" | tail -20
  echo "   Tutorial: FAILED"
  fail=1
fi

echo "== LaTeX notes =="
if (cd notes && latexmk -pdf -interaction=nonstopmode -halt-on-error \
      main.tex >/dev/null 2>&1); then
  pages=$(pdfinfo notes/main.pdf | awk '/Pages/{print $2}')
  echo "   LaTeX: OK ($pages pages)"
else
  echo "   LaTeX: FAILED (see notes/main.log)"
  fail=1
fi

exit $fail
