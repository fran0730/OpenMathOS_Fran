import Mathlib.NumberTheory.Chebyshev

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

/-- **The goal of the project**: the Prime Number Theorem.  Not proved
yet, hence `sorry`. -/
theorem prime_number_theorem : PrimeNumberTheorem := by
  sorry

end PNTNotes.Statement
