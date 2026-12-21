#!/usr/bin/env bash
# Compile the section modules and check the root file PNT.lean.
#   ./check.sh
set -e
cd "$(dirname "$0")"

# The root file imports the section modules, so they must be compiled
# first: Lean looks for a module `PNT.Chebyshev` in PNT/Chebyshev.olean.
for f in PNT/*.lean; do
  lean -o "${f%.lean}.olean" "$f"
done

# `.` makes the current directory part of the module search path.
LEAN_PATH=".:$LEAN_PATH" lean PNT.lean
