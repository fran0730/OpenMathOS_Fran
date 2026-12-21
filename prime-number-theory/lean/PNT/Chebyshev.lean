import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.SumPrimeReciprocals

/-!
# §2 Chebyshev's estimates

The elementary bounds for `θ`, `ψ` and `π`, and the two classical
consequences: infinitely many primes, and the divergence of `∑ 1/p`.
-/

namespace PNTNotes.S2

open scoped Chebyshev

/-- Chebyshev's upper bound: `θ(x) ≤ (log 4) x` for `x ≥ 0`. -/
theorem theta_le_log4_mul_x {x : ℝ} (hx : 0 ≤ x) :
    θ x ≤ Real.log 4 * x :=
  Chebyshev.theta_le_log4_mul_x hx

/-- Chebyshev's lower bound, with the error term of Mathlib:
`θ(n) ≥ n log 2 - log (n + 1) - 2 √n log n`. -/
theorem theta_ge (n : ℕ) :
    (n : ℝ) * Real.log 2 - Real.log ((n : ℝ) + 1)
        - 2 * Real.sqrt n * Real.log n ≤ θ (n : ℝ) :=
  Chebyshev.theta_ge n

/-- `ψ(x) ≤ (log 4 + 4) x` for `x ≥ 0`. -/
theorem psi_le_const_mul_self {x : ℝ} (hx : 0 ≤ x) :
    ψ x ≤ (Real.log 4 + 4) * x :=
  Chebyshev.psi_le_const_mul_self hx

/-- `ψ(n) ≥ n log 2 - log (n + 1)`. -/
theorem psi_ge (n : ℕ) :
    (n : ℝ) * Real.log 2 - Real.log ((n : ℝ) + 1) ≤ ψ (n : ℝ) :=
  Chebyshev.psi_ge n

/-- `θ(n)` is the logarithm of the primorial `n#`. -/
theorem theta_eq_log_primorial (x : ℝ) :
    θ x = Real.log (primorial ⌊x⌋₊) :=
  Chebyshev.theta_eq_log_primorial x

/-- `ψ(n)` is the logarithm of `lcm(1, …, n)`. -/
theorem psi_eq_log_lcmUpto (n : ℕ) :
    ψ (n : ℝ) = Real.log (Nat.lcmUpto n) :=
  Chebyshev.psi_eq_log_lcmUpto n

/-- `2^n ≤ (n + 1) · lcm(1, …, n)`: the inequality behind the lower
bound for `ψ`. -/
theorem two_pow_le_mul_lcmUpto (n : ℕ) :
    2 ^ n ≤ (n + 1) * Nat.lcmUpto n :=
  Chebyshev.two_pow_le_mul_lcmUpto n

/-- `ψ x = ∑_{k ≥ 1} θ (x ^ (1/k))`. -/
theorem psi_eq_sum_theta {x : ℝ} (hx : 0 ≤ x) :
    ψ x = ∑ k ∈ Finset.Icc 1 ⌊Real.log x / Real.log 2⌋₊,
      θ (x ^ (1 / (k : ℝ))) :=
  Chebyshev.psi_eq_sum_theta hx

/-- `ψ x - θ x = O(√x)`: the prime powers with exponent `≥ 2`
contribute only that much. -/
theorem psi_sub_theta_le_mul_sqrt :
    ∃ C : ℝ, ∀ x : ℝ, ψ x - θ x ≤ C * Real.sqrt x :=
  Chebyshev.psi_sub_theta_le_mul_sqrt

/-- The prime counting function is `θ(x) / log x` plus an integral. -/
theorem primeCounting_eq_theta_div_log_add_integral {x : ℝ} (hx : 2 ≤ x) :
    (Nat.primeCounting ⌊x⌋₊ : ℝ) =
      θ x / Real.log x + ∫ t in (2 : ℝ)..x, θ t / (t * Real.log t ^ 2) :=
  Chebyshev.primeCounting_eq_theta_div_log_add_integral hx

/-- `π(x) ≤ (log 4 + ε) x / log x` for large `x`: the upper half of
`π(x) ≍ x / log x`. -/
theorem eventually_primeCounting_le {ε : ℝ} (hε : 0 < ε) :
    ∀ᶠ x : ℝ in Filter.atTop,
      (Nat.primeCounting ⌊x⌋₊ : ℝ) ≤ (Real.log 4 + ε) * x / Real.log x :=
  Chebyshev.eventually_primeCounting_le hε

/-- An explicit upper bound for `π`. -/
theorem pi_le_log4_mul_div {x : ℝ} (hx : 1 < x) :
    (Nat.primeCounting ⌊x⌋₊ : ℝ) ≤ Real.log 4 * x / Real.log (Real.sqrt x)
      + Real.sqrt x :=
  Chebyshev.pi_le_log4_mul_div hx

/-- An explicit lower bound for `π`. -/
theorem pi_ge (n : ℕ) :
    ((n : ℝ) * Real.log 2 - Real.log ((n : ℝ) + 1)) / Real.log n
      ≤ (Nat.primeCounting n : ℝ) :=
  Chebyshev.pi_ge n

/-- Euclid's theorem: there are infinitely many primes. -/
theorem infinitely_many_primes : {p : ℕ | p.Prime}.Infinite :=
  Nat.infinite_setOfPred_prime

/-- Euler's theorem: `∑_p 1/p` diverges. -/
theorem not_summable_one_div_prime :
    ¬ Summable (fun p : Nat.Primes => (1 : ℝ) / p) :=
  Nat.Primes.not_summable_one_div

end PNTNotes.S2
