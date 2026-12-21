import Mathlib.NumberTheory.LSeries.RiemannZeta
import Mathlib.NumberTheory.LSeries.ZetaZeros
import Mathlib.NumberTheory.EulerProduct.Basic

/-!
# §3 The Riemann zeta function

Definition, Euler product, the pole at `1`, and the Dirichlet series
`ζ(s) = ∑ n^{-s}` for `Re s > 1`.
-/

namespace PNTNotes.S3

open Filter
open scoped Topology

/-- For `Re s > 1` the zeta function is the Dirichlet series
`∑_{n ≥ 1} n^{-s}`. -/
theorem zeta_eq_tsum {s : ℂ} (hs : 1 < s.re) :
    riemannZeta s = ∑' n : ℕ, 1 / (n : ℂ) ^ s :=
  zeta_eq_tsum_one_div_nat_cpow hs

/-- `ζ` has a simple pole at `s = 1` with residue `1`:
`(s - 1) ζ(s) → 1` as `s → 1`. -/
theorem residue_one :
    Tendsto (fun s : ℂ => (s - 1) * riemannZeta s) (𝓝[≠] 1) (𝓝 1) :=
  riemannZeta_residue_one

/-- Euler product.  If `f : ℕ →*₀ F` is completely multiplicative and
`∑ ‖f n‖ < ∞`, then `∏_{p ≤ N} (1 - f p)⁻¹ → ∑_n f n` as `N → ∞`. -/
theorem euler_product {F : Type*} [NormedField F] [CompleteSpace F]
    {f : ℕ →*₀ F} (h : Summable fun n => ‖f n‖) :
    Tendsto (fun N : ℕ => ∏ p ∈ Nat.primesBelow N, (1 - f p)⁻¹)
      atTop (𝓝 (∑' n, f n)) :=
  EulerProduct.eulerProduct_completely_multiplicative h

/-- `ζ` is holomorphic away from its pole at `1`. -/
theorem diffAt_zeta {s : ℂ} (hs : s ≠ 1) :
    DifferentiableAt ℂ riemannZeta s :=
  _root_.differentiableAt_riemannZeta hs

/-- `ζ(s) ≠ 0` whenever `Re s ≥ 1`: in particular `ζ` has no zeros on the
line `Re s = 1` (Hadamard--de la Vallée Poussin). -/
theorem zeta_ne_zero_of_one_le_re {s : ℂ} (hs : 1 ≤ s.re) :
    riemannZeta s ≠ 0 :=
  riemannZeta_ne_zero_of_one_le_re hs

/-- The same statement on the line `Re s = 1`, in the notation of the
notes: `ζ(1 + i t) ≠ 0` for every real `t`. -/
theorem zeta_one_add_mul_I_ne_zero (t : ℝ) :
    riemannZeta (1 + t * Complex.I) ≠ 0 := by
  apply riemannZeta_ne_zero_of_one_le_re
  simp

end PNTNotes.S3
