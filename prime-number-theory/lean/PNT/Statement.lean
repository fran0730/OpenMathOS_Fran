import Mathlib.NumberTheory.Chebyshev
import Mathlib.NumberTheory.LSeries.ZetaZeros

/-!
# The statement of the Prime Number Theorem

The goal of the project, written as a `Prop` so that it can be quoted
without proving it, and stated once in the form `π(x) log x / x → 1` and
once in the equivalent form `ψ(x) / x → 1`.

The theorem `prime_number_theorem` below is the one `sorry` of the
repository: everything else is proved.
-/

namespace PNTNotes.Statement

open Filter
open scoped Chebyshev

/-- The Prime Number Theorem: `π(x) log x / x → 1` as `x → ∞`, where
`π(x) = #{p ≤ x : p prime}`. -/
def PrimeNumberTheorem : Prop :=
  Tendsto (fun x : ℝ => (Nat.primeCounting ⌊x⌋₊ : ℝ) * Real.log x / x)
    atTop (nhds 1)

/-- The equivalent form through the Chebyshev function `ψ`:
`ψ(x) / x → 1`. -/
def PsiAsymptotic : Prop :=
  Tendsto (fun x : ℝ => Chebyshev.psi x / x) atTop (nhds 1)

/-- The Prime Number Theorem, in the `ψ` form. -/
def PrimeNumberTheoremPsi : Prop := PsiAsymptotic

/-- The non-vanishing of `ζ` on the line `Re s = 1`: `ζ(1 + i t) ≠ 0`
for all real `t`.  This is a theorem (Mathlib), see
`PNTNotes.S3.zeta_one_add_mul_I_ne_zero`. -/
def NoZerosOnLine : Prop := ∀ t : ℝ, riemannZeta (1 + t * Complex.I) ≠ 0

/-- The easy direction of the equivalence: the Prime Number Theorem
implies that `ζ` has no zeros on `Re s = 1`. -/
def PNTImpliesNoZeros : Prop := PrimeNumberTheorem → NoZerosOnLine

/-- The hard direction: if `ζ` has no zeros on `Re s = 1`, then the
Prime Number Theorem holds (Newman's analytic theorem). -/
def NoZerosImpliesPNT : Prop := NoZerosOnLine → PrimeNumberTheorem

/-- **The goal of the project**: the Prime Number Theorem.  Not proved
yet, hence `sorry`. -/
theorem prime_number_theorem : PrimeNumberTheorem := by
  sorry

end PNTNotes.Statement
