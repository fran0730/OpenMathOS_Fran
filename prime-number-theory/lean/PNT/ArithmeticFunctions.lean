import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
import Mathlib.NumberTheory.ArithmeticFunction.Moebius
import Mathlib.NumberTheory.Chebyshev

/-!
# §1 Arithmetic functions

The functions used throughout: the Möbius function `μ`, the von Mangoldt
function `Λ`, and the Chebyshev functions `θ`, `ψ` and `π`.
-/

namespace PNTNotes.S1

open ArithmeticFunction
open scoped Chebyshev

/-- On a prime `p`, the von Mangoldt function is `log p`. -/
theorem vonMangoldt_apply_prime (p : ℕ) (hp : p.Prime) :
    ArithmeticFunction.vonMangoldt p = Real.log p :=
  ArithmeticFunction.vonMangoldt_apply_prime hp

/-- The defining identity of `Λ`: `∑_{d | n} Λ(d) = log n`. -/
theorem sum_vonMangoldt_divisors (n : ℕ) :
    ∑ d ∈ n.divisors, ArithmeticFunction.vonMangoldt d = Real.log n :=
  ArithmeticFunction.vonMangoldt_sum

/-- `θ n = ∑_{p ≤ n} log p` over the primes `p ≤ n`. -/
theorem theta_eq_sum_log (n : ℕ) :
    θ (n : ℝ) = ∑ p ∈ n.primesLE, Real.log p :=
  Chebyshev.theta_eq_sum_primesLE_log n

/-- `ψ x = ∑_{k ≥ 1} θ (x ^ (1/k))`: prime powers grouped by their
exponent. -/
theorem psi_eq_sum_theta {x : ℝ} (hx : 0 ≤ x) :
    ψ x = ∑ k ∈ Finset.Icc 1 ⌊Real.log x / Real.log 2⌋₊,
      θ (x ^ (1 / (k : ℝ))) :=
  Chebyshev.psi_eq_sum_theta hx

/-- The Möbius function `μ` is the arithmetic function of Mathlib; it is
the convolution inverse of the constant function `1`. -/
noncomputable def moebius : ArithmeticFunction ℤ := ArithmeticFunction.moebius

end PNTNotes.S1
