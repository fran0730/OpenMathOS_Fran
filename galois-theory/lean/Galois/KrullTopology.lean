import Mathlib.FieldTheory.Galois.Infinite
import Mathlib.FieldTheory.Galois.Profinite

/-!
# §5 The Krull topology

On `Gal(K/k)` the Krull topology has as basic open neighbourhoods of `1`
the subgroups `Gal(K/L)` with `L/k` a finite Galois subextension.  With it
`Gal(K/k)` is a profinite group: compact, Hausdorff, totally disconnected.
-/

namespace GaloisNotes.S5

open IntermediateField

variable {k K : Type*} [Field k] [Field K] [Algebra k K]

/-- The Krull topology is Hausdorff as soon as the extension is algebraic. -/
theorem krull_t2 [Algebra.IsIntegral k K] : T2Space Gal(K/k) :=
  krullTopology_t2

/-- ... and totally separated: any two points are separated by a clopen
set. -/
theorem krull_totallySeparated [Algebra.IsIntegral k K] :
    IsTotallySeparated (Set.univ : Set Gal(K/k)) :=
  krullTopology_isTotallySeparated

/-- The fixing subgroup of a finite intermediate field is open. -/
theorem fixingSubgroup_isOpen (L : IntermediateField k K)
    [FiniteDimensional k L] :
    IsOpen (L.fixingSubgroup : Set Gal(K/k)) :=
  L.fixingSubgroup_isOpen

/-- ... and closed. -/
theorem fixingSubgroup_isClosed (L : IntermediateField k K)
    [FiniteDimensional k L] :
    IsClosed (L.fixingSubgroup : Set Gal(K/k)) :=
  L.fixingSubgroup_isClosed

/-- For a Galois extension `Gal(K/k)` is compact in the Krull topology. -/
theorem compactSpace_gal [IsGalois k K] : CompactSpace Gal(K/k) :=
  inferInstance

/-- `Gal(K/k)` is profinite: it is isomorphic, as a topological group, to the
inverse limit of the finite Galois groups `Gal(L/k)`. -/
noncomputable def galEquivLimit [IsGalois k K] :
    Gal(K/k) ≃ₜ*
      ↑(ProfiniteGrp.limit
        (InfiniteGalois.asProfiniteGaloisGroupFunctor k K)).toProfinite.toTop :=
  InfiniteGalois.continuousMulEquivToLimit k K

end GaloisNotes.S5
