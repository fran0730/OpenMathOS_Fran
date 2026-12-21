import Mathlib.FieldTheory.Galois.Basic

/-!
# §3 Automorphisms, fixed fields, and Artin's theorem

For a subgroup `H` of `Gal(E/F)` with `E/F` finite, Artin's theorem says
`[E : E^H] = |H|`; taking `H` to be the whole group turns it into
`|Gal(E/F)| = [E : F]` for a finite Galois extension.
-/

namespace GaloisNotes.S3

open IntermediateField

section Artin

variable {F E : Type*} [Field F] [Field E] [Algebra F E]

/-- Artin's theorem: if `H` is a subgroup of `Gal(E/F)` and `E/F` is finite,
then `[E : E^H] = |H|`. -/
theorem artin_finrank_fixedField_eq_card [FiniteDimensional F E]
    (H : Subgroup Gal(E/F)) :
    Module.finrank (IntermediateField.fixedField H) E = Nat.card H :=
  IntermediateField.finrank_fixedField_eq_card (H := H)

/-- The same statement for a finite group `G` acting faithfully on a field `E`
by field automorphisms: `[E : E^G] = |G|`. -/
theorem artin_finrank_eq_card (E : Type*) [Field E] (G : Type*)
    [Group G] [Fintype G]
    [MulSemiringAction G E] [FaithfulSMul G E] :
    Module.finrank (FixedPoints.subfield G E) E = Fintype.card G :=
  FixedPoints.finrank_eq_card G E

/-- The number of automorphisms of a finite Galois extension equals
its degree. -/
theorem card_gal_eq_finrank [FiniteDimensional F E] [IsGalois F E] :
    Nat.card Gal(E/F) = Module.finrank F E :=
  IsGalois.card_aut_eq_finrank F E

/-- The fixed field of the full automorphism group is the base field. -/
theorem fixedField_top_eq_bot [FiniteDimensional F E] [IsGalois F E] :
    IntermediateField.fixedField (⊤ : Subgroup Gal(E/F)) = ⊥ :=
  IsGalois.fixedField_top

/-- Conversely: a finite extension whose full automorphism group has fixed
field `F` is Galois. -/
theorem isGalois_of_fixedField_top_eq_bot [FiniteDimensional F E]
    (h : IntermediateField.fixedField (⊤ : Subgroup Gal(E/F)) = ⊥) :
    IsGalois F E :=
  IsGalois.of_fixedField_eq_bot F E h

end Artin

end GaloisNotes.S3
