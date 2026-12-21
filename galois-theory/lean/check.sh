#!/usr/bin/env bash
# Check the Lean files of the Galois notes.
#   ./check.sh          compile every section, then check the root file
#   ./check.sh Tutorial just check Tutorial.lean
# Silence means every proof was accepted; errors are printed with file:line.
set -e
cd "$(dirname "$0")"

if [ "$1" = "Tutorial" ]; then
  lean Tutorial.lean
  exit 0
fi

# The root file imports the section modules, so they must be compiled first:
# Lean looks for a module `Galois.FieldExtensions` in
# Galois/FieldExtensions.olean.
for f in Galois/*.lean; do
  lean -o "${f%.lean}.olean" "$f"
done

# `.` makes the current directory part of the module search path.
LEAN_PATH=".:$LEAN_PATH" lean Galois.lean
