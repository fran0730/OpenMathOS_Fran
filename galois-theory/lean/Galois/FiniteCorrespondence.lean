import Mathlib.FieldTheory.Galois.Basic

/-!
# §4 The finite Galois correspondence

For a finite Galois extension `E/F` the map `L ↦ Gal(E/L)` is an
order-reversing bijection between the intermediate fields and the
subgroups of `Gal(E/F)`, with inverse `H ↦ E^H`.
-/

namespace GaloisNotes.S4

open IntermediateField

variable {F E : Type*} [Field F] [Field E] [Algebra F E]

/-- The Galois correspondence for a finite Galois extension `E/F`: the
intermediate fields correspond, order-reversingly, to the subgroups of
`Gal(E/F)`. -/
noncomputable def galoisCorrespondence [FiniteDimensional F E] [IsGalois F E] :
    IntermediateField F E ≃o (Subgroup Gal(E/F))ᵒᵈ :=
  IsGalois.intermediateFieldEquivSubgroup

/-- First round trip: `E^{Gal(E/L)} = L`. -/
theorem fixedField_fixingSubgroup [FiniteDimensional F E] [IsGalois F E]
    (L : IntermediateField F E) :
    IntermediateField.fixedField L.fixingSubgroup = L :=
  IsGalois.fixedField_fixingSubgroup L

/-- Second round trip: `Gal(E/E^H) = H`. -/
theorem fixingSubgroup_fixedField [FiniteDimensional F E]
    (H : Subgroup Gal(E/F)) :
    (IntermediateField.fixedField H).fixingSubgroup = H :=
  IntermediateField.fixingSubgroup_fixedField H

/-- The correspondence reverses inclusions. -/
theorem fixingSubgroup_le_iff [FiniteDimensional F E] [IsGalois F E]
    (K L : IntermediateField F E) :
    K ≤ L ↔ L.fixingSubgroup ≤ K.fixingSubgroup := by
  constructor
  · exact IntermediateField.fixingSubgroup_le
  · intro h
    have h' : K ≤ IntermediateField.fixedField L.fixingSubgroup :=
      (IntermediateField.le_iff_le L.fixingSubgroup K).mpr h
    rwa [IsGalois.fixedField_fixingSubgroup L] at h'

/-- `[E : L] = |Gal(E/L)|`. -/
theorem card_fixingSubgroup_eq_finrank [FiniteDimensional F E] [IsGalois F E]
    (L : IntermediateField F E) :
    Nat.card L.fixingSubgroup = Module.finrank L E :=
  IsGalois.card_fixingSubgroup_eq_finrank L

/-- `|Gal(E/F)| = [L : F] · |Gal(E/L)|`: the degree formula
`[L : F] = [G : Gal(E/L)]` written as a product. -/
theorem card_gal_eq_finrank_mul_card_fixingSubgroup [FiniteDimensional F E]
    [IsGalois F E]
    (L : IntermediateField F E) :
    Nat.card Gal(E/F) = Module.finrank F L * Nat.card L.fixingSubgroup := by
  rw [IsGalois.card_aut_eq_finrank F E,
    IsGalois.card_fixingSubgroup_eq_finrank L,
    ← Module.finrank_mul_finrank F L E]

/-- The fixing subgroup of a Galois intermediate field is normal. -/
theorem normal_of_isGalois [FiniteDimensional F E] [IsGalois F E]
    (L : IntermediateField F E) [IsGalois F L] : L.fixingSubgroup.Normal :=
  IsGalois.fixingSubgroup_normal_of_isGalois L

/-- Conversely, the fixed field of a normal subgroup is Galois over `F`. -/
theorem isGalois_of_normal [FiniteDimensional F E] [IsGalois F E]
    (H : Subgroup Gal(E/F)) [H.Normal] :
    IsGalois F (IntermediateField.fixedField H) :=
  IsGalois.of_fixedField_normal_subgroup H

/-- For a normal subgroup, `Gal(E/F)/H ≅ Gal(E^H/F)`. -/
noncomputable def normalAutEquivQuotient [FiniteDimensional F E] [IsGalois F E]
    (H : Subgroup Gal(E/F)) [H.Normal] :
    Gal(E/F) ⧸ H ≃* Gal(IntermediateField.fixedField H/F) :=
  IsGalois.normalAutEquivQuotient H

end GaloisNotes.S4
