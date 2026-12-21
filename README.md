# Prueba OpenMathOS

El objetivo es poner a prueba el modelo OpenMathOS y ver cómo integrarlo para el trabajo. Comenzamos con un proyecto introductorio a Teoría de Galois. Finalmente, otro proyecto con el Teorema de los Números Primos y el Teorema de Dirichlet. Con la correspondiente verificación en Lean.

| folder | subject | main theorem |
|--------|---------|--------------|
| `galois-theory/` | Galois theory | the infinite Galois correspondence |
| `prime-number-theory/` | number theory | the Prime Number Theorem |

## Checking

    ./check.sh          # the 80-column rule, both Lean projects, both PDFs
    ./tools/watch.sh    # re-check automatically on every change
    ./tools/linecheck.py

A pre-commit hook runs `./check.sh` before every commit.

## Conventions

- Every plain-text file keeps its lines at most 80 columns long.
  `./tools/linecheck.py` enforces this, and it runs as part of
  `./check.sh`; `.editorconfig` records the limit for editors.
- The Lean toolchain is pinned in each `lean/lean-toolchain`
  (Lean 4.33.1, with Mathlib prebuilt on this machine).
