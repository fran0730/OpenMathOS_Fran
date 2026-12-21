import Mathlib.FieldTheory.Galois.Basic

/-!
# §1 Field extensions

The basic vocabulary of field extensions, as it is used in the notes:
the tower law, the degree of a simple extension, and the minimal polynomial.
-/

namespace GaloisNotes.S1

open IntermediateField

section TowerLaw

/-- The tower law: for fields `k ⊆ L ⊆ K` with `L/k` and `K/L` finite,
`[K : k] = [L : k] · [K : L]`. -/
theorem tower_law {k L K : Type*} [Field k] [Field L] [Field K]
    [Algebra k L] [Algebra L K] [Algebra k K] [IsScalarTower k L K]
    [FiniteDimensional k L] [FiniteDimensional L K] :
    Module.finrank k K = Module.finrank k L * Module.finrank L K :=
  (Module.finrank_mul_finrank k L K).symm

end TowerLaw

section SimpleExtensions

variable {k K : Type*} [Field k] [Field K] [Algebra k K]

/-- For `α` algebraic over `k`, the degree of `k(α)/k` is the degree of the
minimal polynomial of `α`. -/
theorem finrank_adjoin_simple_eq_natDegree {α : K} (hα : IsIntegral k α) :
    Module.finrank k k⟮α⟯ = (minpoly k α).natDegree :=
  IntermediateField.adjoin.finrank hα

/-- The minimal polynomial of an algebraic element is irreducible. -/
theorem irreducible_minpoly {α : K} (hα : IsIntegral k α) :
    Irreducible (minpoly k α) :=
  minpoly.irreducible hα

/-- The minimal polynomial of an algebraic element is non-zero. -/
theorem minpoly_ne_zero_of_isIntegral {α : K} (hα : IsIntegral k α) :
    minpoly k α ≠ 0 :=
  minpoly.ne_zero hα

/-- An algebraic element over a field is integral. -/
theorem isIntegral_of_isAlgebraic {α : K} (hα : IsAlgebraic k α) :
    IsIntegral k α :=
  (isAlgebraic_iff_isIntegral).mp hα

/-- Every finite extension is algebraic. -/
theorem isAlgebraic_of_finiteDimensional [FiniteDimensional k K] :
    Algebra.IsAlgebraic k K :=
  Algebra.IsAlgebraic.of_finite k K

/-- A finitely generated algebraic extension is finite. -/
theorem finiteDimensional_adjoin_of_finite {S : Set K} [Finite S]
    (h : ∀ x ∈ S, IsAlgebraic k x) :
    FiniteDimensional k (IntermediateField.adjoin k S) :=
  IntermediateField.finiteDimensional_adjoin fun x hx =>
    (isAlgebraic_iff_isIntegral).mp (h x hx)

/-- A simple algebraic extension is finite. -/
theorem finiteDimensional_adjoin_simple {α : K} (hα : IsAlgebraic k α) :
    FiniteDimensional k k⟮α⟯ :=
  IntermediateField.adjoin.finiteDimensional
    ((isAlgebraic_iff_isIntegral).mp hα)

end SimpleExtensions

end GaloisNotes.S1
