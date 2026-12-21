# Galois theory, up to the fundamental theorem for infinite extensions

Notes (LaTeX) and a Lean 4 formalisation: field extensions, splitting
fields, normal and separable extensions, Artin's theorem, the finite Galois
correspondence, the Krull topology, and the fundamental theorem of infinite
Galois theory.

## Layout

| path | what |
|------|------|
| `notes/main.tex` | the write-up (12 pages); `\input`s the section files |
| `notes/sections/01-…` … `07-…` | one LaTeX file per section |
| `lean/Galois/FieldExtensions.lean` | §1, Lean |
| `lean/Galois/SplittingNormalSeparable.lean` | §2, Lean |
| `lean/Galois/Artin.lean` | §3, Lean |
| `lean/Galois/FiniteCorrespondence.lean` | §4, Lean |
| `lean/Galois/KrullTopology.lean` | §5, Lean |
| `lean/Galois/FundamentalTheorem.lean` | §6, Lean |
| `lean/Galois/Examples.lean` | §7, Lean |
| `lean/Galois.lean` | root file importing all seven |
| `lean/Tutorial.lean` | a guided tour of Lean 4, using these files as examples |

## The sections

1. Field extensions: degree, the tower law, algebraic elements, minimal
   polynomials, algebraic closures.
2. Splitting fields; normal and separable extensions; Galois extensions.
3. Automorphisms and fixed fields; Dedekind's lemma; Artin's theorem
   `[K : K^G] = |G|`; `|Gal(K/k)| = [K:k]` for finite Galois `K/k`.
4. The finite Galois correspondence, with the normal-subgroup dictionary.
5. Profinite groups and the Krull topology on `Gal(K/k)`.
6. **The fundamental theorem for infinite extensions**: closed subgroups ↔
   intermediate fields, openness ↔ finite degree, normality ↔ Galois.
7. Examples: `C/R`, algebraic closures, finite fields (`Ẑ`), a dense
   non-closed subgroup, `Gal(Q̄/Q)`.

Every theorem in the notes carries the name of its Lean counterpart.

## Building

    cd notes && latexmk -pdf main.tex

## Checking the Lean files

On the Open Math OS VM Mathlib is prebuilt and on `LEAN_PATH`, so a single
section is checked with

    lean lean/Galois/Artin.lean

and all of them at once with

    cd lean
    for f in Galois/*.lean; do lean -o "${f%.lean}.olean" "$f"; done
    LEAN_PATH=".:$LEAN_PATH" lean Galois.lean

Elsewhere, use a Lake project on the toolchain of `lean/lean-toolchain`
with Mathlib required (`lake exe cache get`, then build).
