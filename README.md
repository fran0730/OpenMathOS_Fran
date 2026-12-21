# Galois theory, up to the fundamental theorem for infinite extensions

Notes (LaTeX) and a Lean 4 formalisation attempt: start from field extensions,
build up Galois theory, and end with the fundamental theorem of infinite Galois
theory (the correspondence between intermediate fields and closed subgroups of
the Galois group with the Krull topology).

## Layout

| path | what |
|------|------|
| `notes/` | the write-up; compile with `latexmk -pdf main.tex` inside it |
| `lean/`  | Lean 4 files checking the statements and proofs |

## Plan of the notes

1. Field extensions: degree, the tower law, algebraic and transcendental elements.
2. Splitting fields; normal and separable extensions; the separable closure.
3. Automorphisms, fixed fields, Artin's lemma; the finite Galois correspondence.
4. The absolute Galois group as a profinite group; the Krull topology.
5. **The fundamental theorem for infinite extensions**: closed subgroups ↔
   intermediate fields, with openness ↔ finite degree and normality ↔ Galois.
6. Examples: $\mathrm{Gal}(\mathbb{C}/\mathbb{R})$, finite fields, $\hat{\mathbb{Z}}$.

## Status

Skeleton: statement and plan are in place; the proofs are to be written.

## Checking the Lean files

On this VM Mathlib is prebuilt and on `LEAN_PATH`, so a file is checked with

    lean lean/Galois.lean

Elsewhere: make a Lake project on the toolchain pinned in `lean/lean-toolchain`,
require Mathlib, `lake exe cache get`, then build.
