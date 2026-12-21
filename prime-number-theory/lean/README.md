# Lean files

One file per section of the notes, plus a root file importing them all.

| file | section |
|------|---------|
| `PNT/ArithmeticFunctions.lean` | §1 arithmetic functions |
| `PNT/Chebyshev.lean` | §2 Chebyshev's estimates |
| `PNT/Zeta.lean` | §3 the Riemann zeta function |
| `PNT/Statement.lean` | §6 the statement of the Prime Number Theorem |

`PNT/Statement.lean` contains the one `sorry` of the repository: the
statement of the Prime Number Theorem, the goal of the project.

## Checking

On the Open Math OS VM Mathlib is prebuilt and on `LEAN_PATH`, so from
the repository root

    lean lean/PNT/Chebyshev.lean

checks one file, and

    cd lean
    for f in PNT/*.lean; do lean -o "${f%.lean}.olean" "$f"; done
    LEAN_PATH=".:$LEAN_PATH" lean PNT.lean

checks the whole project.  On another machine, use a Lake project on the
toolchain of `lean-toolchain` (Lean 4.33.1) with Mathlib required.
