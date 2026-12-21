import Mathlib.FieldTheory.Galois.Infinite

/-!
# Galois theory for infinite extensions — first Lean checks

This file records the statement of the fundamental theorem of infinite Galois
theory as it is formalised in Mathlib (`Mathlib.FieldTheory.Galois.Infinite`),
together with a few small consequences proved here, so that the chain
notes -> statement -> Lean check is exercised end to end.
-/

namespace GaloisNotes

open IntermediateField

section GaloisCorrespondence

variable {k K : Type*} [Field k] [Field K] [Algebra k K]

/-- The fundamental theorem of infinite Galois theory: for a Galois extension
`K/k`, the intermediate fields correspond, order-reversingly, to the closed
subgroups of `Gal(K/k)` for the Krull topology. -/
noncomputable def fundamental_theorem_infinite [IsGalois k K] :
    IntermediateField k K ≃o (ClosedSubgroup Gal(K/k))ᵒᵈ :=
  InfiniteGalois.IntermediateFieldEquivClosedSubgroup

/-- The top intermediate field (all of `K`) corresponds to the trivial subgroup. -/
example [IsGalois k K] : (⊤ : IntermediateField k K).fixingSubgroup = ⊥ := by simp

/-- The bottom intermediate field (`k`) corresponds to the whole Galois group. -/
example [IsGalois k K] : (⊥ : IntermediateField k K).fixingSubgroup = ⊤ := by simp

/-- An intermediate field is finite over `k` exactly when its fixing subgroup
is open in the Krull topology. -/
example [IsGalois k K] (L : IntermediateField k K) :
    IsOpen (L.fixingSubgroup : Set Gal(K/k)) ↔ FiniteDimensional k L :=
  InfiniteGalois.isOpen_iff_finite L

/-- An intermediate field is Galois over `k` exactly when its fixing subgroup
is normal in `Gal(K/k)`. -/
example [IsGalois k K] (L : IntermediateField k K) :
    L.fixingSubgroup.Normal ↔ IsGalois k L :=
  InfiniteGalois.normal_iff_isGalois L

end GaloisCorrespondence

end GaloisNotes
