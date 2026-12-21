# Lean files

`Galois.lean` states the fundamental theorem of infinite Galois theory as it is
formalised in Mathlib (`Mathlib.FieldTheory.Galois.Infinite`) and proves a few
small consequences from it.

## Checking

On the Open Math OS VM Mathlib is prebuilt and on `LEAN_PATH`, so from the
repository root:

    lean lean/Galois.lean

On another machine, with the toolchain of `lean-toolchain` installed:

    lake new galois math
    cd galois
    lake exe cache get
    # copy Galois.lean into it, then
    lake env lean Galois.lean
