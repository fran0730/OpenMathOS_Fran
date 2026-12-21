#!/usr/bin/env bash
# Check the whole repository: the 80-column rule, and each project's
# Lean files and LaTeX notes.
#   ./check.sh
set -u
cd "$(dirname "$0")"
fail=0

echo "== 80-column rule =="
./tools/linecheck.py || fail=1

for proj in galois-theory prime-number-theory; do
  if [ -d "$proj" ]; then
    echo "== $proj =="
    ./$proj/check.sh || fail=1
  fi
done

if [ $fail -eq 0 ]; then echo "ALL OK"; else echo "SOME CHECKS FAILED"; fi
exit $fail
