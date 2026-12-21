import Mathlib.FieldTheory.Galois.Infinite

/-!
# §6 The fundamental theorem of infinite Galois theory

For a Galois extension `K/k` that need not be finite, the map
`L ↦ Gal(K/L)` is an order-reversing bijection between the intermediate
fields and the *closed* subgroups of `Gal(K/k)` for the Krull topology.
-/

namespace GaloisNotes.S6

open IntermediateField

variable {k K : Type*} [Field k] [Field K] [Algebra k K]

/-- The fundamental theorem of infinite Galois theory: intermediate fields of
`K/k` correspond, order-reversingly, to the closed subgroups of `Gal(K/k)`. -/
noncomputable def infiniteGaloisCorrespondence [IsGalois k K] :
    IntermediateField k K ≃o (ClosedSubgroup Gal(K/k))ᵒᵈ :=
  InfiniteGalois.IntermediateFieldEquivClosedSubgroup

/-- First round trip: `K^{Gal(K/L)} = L`. -/
theorem fixedField_fixingSubgroup [IsGalois k K] (L : IntermediateField k K) :
    IntermediateField.fixedField L.fixingSubgroup = L :=
  InfiniteGalois.fixedField_fixingSubgroup L

/-- Second round trip: for a closed subgroup `H`, `Gal(K/K^H) = H`. -/
theorem fixingSubgroup_fixedField [IsGalois k K] (H : ClosedSubgroup Gal(K/k)) :
    (IntermediateField.fixedField (H : Subgroup Gal(K/k))).fixingSubgroup =
      (H : Subgroup Gal(K/k)) :=
  InfiniteGalois.fixingSubgroup_fixedField H

/-- The fixing subgroup of any intermediate field is closed. -/
theorem fixingSubgroup_isClosed [IsGalois k K] (L : IntermediateField k K) :
    IsClosed (L.fixingSubgroup : Set Gal(K/k)) :=
  InfiniteGalois.fixingSubgroup_isClosed L

/-- `L/k` is finite if and only if `Gal(K/L)` is open. -/
theorem isOpen_iff_finite [IsGalois k K] (L : IntermediateField k K) :
    IsOpen (L.fixingSubgroup : Set Gal(K/k)) ↔ FiniteDimensional k L :=
  InfiniteGalois.isOpen_iff_finite L

/-- `L/k` is Galois if and only if `Gal(K/L)` is normal in `Gal(K/k)`. -/
theorem normal_iff_isGalois [IsGalois k K] (L : IntermediateField k K) :
    L.fixingSubgroup.Normal ↔ IsGalois k L :=
  InfiniteGalois.normal_iff_isGalois L

/-- For a closed normal subgroup `H`: `Gal(K/k)/H ≅ Gal(K^H/k)`. -/
noncomputable def normalAutEquivQuotient [IsGalois k K]
    (H : ClosedSubgroup Gal(K/k))
    [(H : Subgroup Gal(K/k)).Normal] :
    Gal(K/k) ⧸ (H : Subgroup Gal(K/k)) ≃*
      Gal(IntermediateField.fixedField (H : Subgroup Gal(K/k))/k) :=
  InfiniteGalois.normalAutEquivQuotient H

/-- The two finiteness conditions at once: `L/k` is finite Galois exactly when
`Gal(K/L)` is open and normal. -/
theorem isOpen_and_normal_iff [IsGalois k K] (L : IntermediateField k K) :
    IsOpen (L.fixingSubgroup : Set Gal(K/k)) ∧ L.fixingSubgroup.Normal ↔
      FiniteDimensional k L ∧ IsGalois k L :=
  InfiniteGalois.isOpen_and_normal_iff_finite_and_isGalois L

end GaloisNotes.S6
