import Mathlib.FieldTheory.Galois.Infinite
import Mathlib.Analysis.Complex.Polynomial.Basic
import Mathlib.FieldTheory.IsAlgClosed.AlgebraicClosure

/-!
# §7 Examples

Two standard examples: `ℂ/ℝ` (the smallest non-trivial Galois extension,
with group of order two) and the algebraic closure of a field of
characteristic zero.
-/

namespace GaloisNotes.S7

/-- The complex numbers are an algebraic closure of the reals. -/
instance isAlgClosure_real_complex : IsAlgClosure ℝ ℂ :=
  ⟨Complex.isAlgClosed, inferInstance⟩

/-- `ℂ/ℝ` is a Galois extension. -/
theorem isGalois_complex_real : IsGalois ℝ ℂ :=
  IsAlgClosure.isGalois ℝ ℂ

/-- `Gal(ℂ/ℝ)` has two elements: the identity and complex conjugation. -/
theorem card_gal_complex_real : Nat.card Gal(ℂ/ℝ) = 2 := by
  rw [IsGalois.card_aut_eq_finrank]
  simp

/-- The algebraic closure of a field of characteristic zero is Galois
over it. -/
theorem isGalois_algebraicClosure (k : Type*) [Field k] [CharZero k] :
    IsGalois k (AlgebraicClosure k) :=
  IsAlgClosure.isGalois k (AlgebraicClosure k)

end GaloisNotes.S7
