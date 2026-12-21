# The Prime Number Theorem

## The goal

A self-contained course on the Prime Number Theorem, with full proofs:
the number of primes below `x` is asymptotic to `x / log x`, and the
asymptotic statement is equivalent to the non-vanishing of the Riemann
zeta function on the line `Re s = 1`.

## The theorem

For `π(x) = #{p ≤ x : p prime}`,

    π(x) ~ x / log x   as x → ∞,   i.e.  π(x) log x / x → 1,

equivalently `ψ(x) ~ x` and `θ(x) ~ x` for the Chebyshev functions
`ψ(x) = ∑_{n ≤ x} Λ(n)` and `θ(x) = ∑_{p ≤ x} log p`, and equivalently
`p_n ~ n log n` for the n-th prime.

Equivalent form (Section 7 of the notes): the above holds if and only if
`ζ(s) ≠ 0` for all `s` with `Re s = 1`, `s ≠ 1`.

## Layout

| path | what |
|------|------|
| `notes/main.tex` | the write-up (14 pages); inputs the section files |
| `notes/sections/01-…` … `08-…` | one LaTeX file per section |
| `lean/PNT/ArithmeticFunctions.lean` | §1 arithmetic functions |
| `lean/PNT/Chebyshev.lean` | §2 Chebyshev's estimates |
| `lean/PNT/Zeta.lean` | §3 the Riemann zeta function |
| `lean/PNT/Statement.lean` | §7 the statement of the PNT and the equivalence |
| `lean/PNT.lean` | root file importing all four |
| `check.sh` | Lean + LaTeX for this project |

## The sections

1. Arithmetic functions and Dirichlet convolution: the ring of
   arithmetic functions, Möbius inversion, `Λ`, `∑_{d | n} Λ(d) = log n`,
   `ψ(x) = ∑_k θ(x^{1/k})`, Abel summation.
2. Chebyshev's estimates: Legendre's formula, `C(n,k) | lcm(1,…,n)`,
   `θ(n) ≥ n log 2 − log(n+1) − 2√n log n`, `θ(n) ≤ n log 4`,
   `ψ(x) ≍ x`, `π(x) ≍ x/log x`, Euclid, Euler's `∑ 1/p = ∞`.
3. The Riemann zeta function: Euler product, continuation with a simple
   pole at 1, and the proof that `ζ(s) ≠ 0` for `Re s = 1`.
4. The logarithmic derivative: `−ζ'/ζ(s) = ∑ Λ(n) n^{-s}` and its
   Mellin transform `−ζ'/ζ(s) = s ∫_1^∞ ψ(x) x^{-s−1} dx`.
5. Newman's analytic theorem (1980), with the contour-integral proof.
6. The Prime Number Theorem: `ψ(x) ~ x` from Newman, then
   `π(x) ~ x/log x` by partial summation, and `p_n ~ n log n`.
7. **The equivalence**: PNT ⇔ `ζ(s) ≠ 0` for `Re s = 1`; the easy
   direction by integration by parts, the hard one by Newman; the
   Ikehara–Wiener theorem and the asymmetry of the two directions.
8. Complements: error terms, the Riemann hypothesis, primes in
   arithmetic progressions, and the status of the Lean files.

Every theorem of the notes carries the name of its Lean counterpart.

## Status of the Lean files

Checked against Mathlib 4.33.1: the definitions and the results of
sections 1–3 in the form in which Mathlib has them, including the
non-vanishing `ζ(s) ≠ 0` for `Re s ≥ 1`.  The two implications of
Theorem 7.1 and the Prime Number Theorem itself are formalised only as
propositions in `PNT/Statement.lean`, with the one `sorry` of the
repository (`PNTNotes.Statement.prime_number_theorem`) as the goal.
Sections 4–5 are not formalised.

## Checking

    ./check.sh              # Lean + LaTeX for this project
    ./lean/check.sh         # Lean only
