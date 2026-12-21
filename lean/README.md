# Lean files

One file per section of the notes, plus a root file importing them all.

| file | section |
|------|---------|
| `Galois/FieldExtensions.lean` | §1 field extensions |
| `Galois/SplittingNormalSeparable.lean` | §2 splitting fields, normal and separable |
| `Galois/Artin.lean` | §3 fixed fields and Artin's theorem |
| `Galois/FiniteCorrespondence.lean` | §4 the finite Galois correspondence |
| `Galois/KrullTopology.lean` | §5 the Krull topology |
| `Galois/FundamentalTheorem.lean` | §6 the infinite Galois correspondence |
| `Galois/Examples.lean` | §7 examples |
| `Tutorial.lean` | a guided tour of Lean 4 through these files (start here) |

Each theorem of the notes names its counterpart here, e.g. the fundamental
theorem itself is `GaloisNotes.S6.infiniteGaloisCorrespondence`.

## Where to start

`Tutorial.lean` is a single commented file introducing Lean 4 from zero:
propositions as types, tactic mode, definitions and inductive types,
typeclasses (how `[IsGalois F E]` is found), then three proofs read
straight out of the Galois files, and four exercises.

    lean lean/Tutorial.lean

## Checking

On the Open Math OS VM Mathlib is prebuilt and on `LEAN_PATH`, so from the
repository root a single file is checked with

    lean lean/Galois/FundamentalTheorem.lean

and the whole project with

    cd lean
    for f in Galois/*.lean; do lean -o "${f%.lean}.olean" "$f"; done
    LEAN_PATH=".:$LEAN_PATH" lean Galois.lean

On another machine, use a Lake project on the toolchain of `lean-toolchain`
(Lean 4.33.1) with Mathlib required, then `lake exe cache get`.
