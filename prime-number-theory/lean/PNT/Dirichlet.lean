import Mathlib.NumberTheory.LSeries.Nonvanishing
import Mathlib.NumberTheory.LSeries.PrimesInAP

/-!
# §9 Dirichlet characters and the PNT in arithmetic progressions

The definitions and the two theorems of §9 that Mathlib has: the
non-vanishing of `L(s, χ)` on `Re s = 1` for `χ ≠ 1`, and Dirichlet's
theorem on primes in arithmetic progressions.
-/

namespace PNTNotes.S9

open DirichletCharacter

variable {N : ℕ} [NeZero N] (χ : DirichletCharacter ℂ N)

/-- Non-vanishing of `L(s, χ)` on the line `Re s = 1` for a
non-principal character `χ` (Hadamard--de la Vallée Poussin). -/
theorem LFunction_ne_zero_of_re_eq_one (hχ : χ ≠ 1) {s : ℂ} (hs : s.re = 1) :
    DirichletCharacter.LFunction χ s ≠ 0 :=
  DirichletCharacter.LFunction_ne_zero_of_re_eq_one χ hs (Or.inl hχ)

/-- The same statement for `Re s ≥ 1`. -/
theorem LFunction_ne_zero_of_one_le_re (hχ : χ ≠ 1) {s : ℂ} (hs : 1 ≤ s.re) :
    DirichletCharacter.LFunction χ s ≠ 0 :=
  DirichletCharacter.LFunction_ne_zero_of_one_le_re χ (Or.inl hχ) hs

/-- Dirichlet's theorem: if `q ≥ 1` and `a` is a unit modulo `q`, there
are infinitely many primes `p ≡ a (mod q)`. -/
theorem infinite_primes_in_AP {q : ℕ} [NeZero q] {a : ZMod q} (ha : IsUnit a) :
    {p : ℕ | p.Prime ∧ (p : ZMod q) = a}.Infinite :=
  Nat.infinite_setOfPred_prime_and_eq_mod ha

end PNTNotes.S9
