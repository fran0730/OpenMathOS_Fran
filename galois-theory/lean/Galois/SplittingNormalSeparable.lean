import Mathlib.FieldTheory.Galois.Basic

/-!
# §2 Splitting fields, normal and separable extensions

`IsGalois F E` is by definition `Algebra.IsSeparable F E ∧ Normal F E`;
the lemmas below record the two halves and the splitting-field criterion.
-/

namespace GaloisNotes.S2

/-- Galois = separable + normal. -/
theorem isGalois_iff_separable_and_normal {F E : Type*} [Field F] [Field E]
    [Algebra F E] :
    IsGalois F E ↔ Algebra.IsSeparable F E ∧ Normal F E :=
  isGalois_iff

/-- In a Galois extension the minimal polynomial of every element splits
completely over the extension. -/
theorem minpoly_splits_of_isGalois {F E : Type*} [Field F] [Field E]
    [Algebra F E]
    [IsGalois F E] (x : E) : ((minpoly F x).map (algebraMap F E)).Splits :=
  IsGalois.splits F x

/-- Every element of a Galois extension is separable over the base field. -/
theorem separable_of_isGalois {F E : Type*} [Field F] [Field E] [Algebra F E]
    [IsGalois F E] (x : E) : IsSeparable F x :=
  IsGalois.separable F x

/-- A separable splitting field is a Galois extension. -/
theorem isGalois_of_separable_splitting_field {F E : Type*} [Field F] [Field E]
    [Algebra F E]
    {p : Polynomial F} [Polynomial.IsSplittingField F E p] (hp : p.Separable) :
    IsGalois F E :=
  IsGalois.of_separable_splitting_field hp

/-- A Galois extension is algebraic. -/
theorem isAlgebraic_of_isGalois {F E : Type*} [Field F] [Field E] [Algebra F E]
    [IsGalois F E] :
    Algebra.IsAlgebraic F E :=
  inferInstance

/-- A normal extension is integral: every element is algebraic over the base. -/
theorem isIntegral_of_normal {F E : Type*} [Field F] [Field E] [Algebra F E]
    [Normal F E]
    (x : E) : IsIntegral F x :=
  Algebra.IsIntegral.isIntegral x

end GaloisNotes.S2
