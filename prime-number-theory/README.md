# The Prime Number Theorem

## The goal

A self-contained proof of the Prime Number Theorem: the number of primes
below `x` is asymptotic to `x / log x`.

## The theorem

For `π(x) = #{p ≤ x : p prime}`,

    π(x) ~ x / log x   as x → ∞,   i.e.  π(x) log x / x → 1,

equivalently `ψ(x) ~ x` and `θ(x) ~ x` for the Chebyshev functions
`ψ(x) = ∑_{n ≤ x} Λ(n)` and `θ(x) = ∑_{p ≤ x} log p`, and equivalently
`p_n ~ n log n` for the n-th prime.

## Layout

| path | what |
|------|------|
| `notes/main.tex` | the write-up (8 pages); inputs the section files |
| `notes/sections/01-…` … `06-…` | one LaTeX file per section |
| `lean/PNT/ArithmeticFunctions.lean` | §1 arithmetic functions |
| `lean/PNT/Chebyshev.lean` | §2 Chebyshev's estimates |
| `lean/PNT/Zeta.lean` | §3 the Riemann zeta function |
| `lean/PNT/Statement.lean` | §6 the statement of the PNT (the one `sorry`) |
| `lean/PNT.lean` | root file importing all four |
| `check.sh` | Lean + LaTeX for this project |

## The sections

1. Arithmetic functions and the von Mangoldt function `Λ`: Möbius
   inversion, `∑_{d | n} Λ(d) = log n`, `ψ(x) = ∑_k θ(x^{1/k})`,
   partial summation.
2. Chebyshev's estimates: `θ(x) ≤ (log 4) x`,
   `θ(n) ≥ n log 2 − log(n+1) − 2√n log n`, `ψ(x) ≍ x`, `π(x) ≍ x/log x`,
   Euclid's theorem, Euler's `∑ 1/p = ∞`.
3. The Riemann zeta function: Euler product, continuation with a simple
   pole at 1, `ζ(s) ≠ 0` for `Re s = 1`.
4. The logarithmic derivative: `−ζ'/ζ(s) = ∑ Λ(n) n^{-s}` and its
   Mellin transform `−ζ'/ζ(s) = s ∫_1^∞ ψ(x) x^{-s−1} dx`.
5. Newman's analytic theorem (1980) and its contour-integral proof.
6. The Prime Number Theorem: `ψ(x) ~ x` from Newman, then
   `π(x) ~ x/log x` by partial summation, and `p_n ~ n log n`.

Every theorem of the notes carries the name of its Lean counterpart.

## Status of the Lean files

Checked against Mathlib 4.33.1: the definitions and the results of
sections 1–3 (in the form in which Mathlib has them).  The statements of
sections 4–5 are not formalised, and the Prime Number Theorem itself is
formalised only as a proposition plus a `sorry` theorem
(`PNTNotes.Statement.prime_number_theorem`) — that `sorry` is the goal.

## Checking

    ./check.sh              # Lean + LaTeX for this project
    ./lean/check.sh         # Lean only
