# Mathematics notes with Lean 4 checks

Two self-contained projects.  Each folder has a `README.md` stating the
goal and the theorem to be proved, LaTeX notes in `notes/`, and Lean 4
files in `lean/` checking the statements against Mathlib.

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
