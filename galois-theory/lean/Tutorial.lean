import Mathlib.FieldTheory.Galois.Infinite

/-!
# Lean 4 in one file

A guided tour, written for this repository and using the statements of the
Galois notes as examples.  Check it with

    lean lean/Tutorial.lean

No output means every proof in the file was accepted.

## 0. What Lean is

Lean 4 is two things at once.

* A *programming language*: you define data types (`Nat`, `List`, `Field`,
  `IntermediateField`, ...) and functions on them, and you can evaluate them.
* A *proof assistant*: a proposition `P : Prop` is a type, and a term
  `h : P` is a proof of `P`.  "Checking a proof" means type-checking the
  term, so there is no way to slip a wrong argument past the kernel.

The rest of this file is a sequence of small examples, each with a comment.
Everything is at the level of a first course: no tactic magic, just
`intro`, `exact`, `apply`, `rw`, `simp`, `constructor`.
-/

namespace Tour

-- =====================================================================
-- §1. Propositions are types, proofs are terms
-- =====================================================================

-- Equality is checked by reduction: `3 + 4` and `7` compute to the same
-- numeral, so `rfl` (reflexivity) proves it.
example : (3 : ℕ) + 4 = 7 := rfl

-- A proof of an implication `P → Q` is a function from proofs of `P` to
-- proofs of `Q`.
example (P Q : Prop) (h : P → Q) (hP : P) : Q := h hP

-- A proof of `P ∧ Q` is a pair of proofs, written `⟨hP, hQ⟩`.
example (P Q : Prop) (hP : P) (hQ : Q) : P ∧ Q := ⟨hP, hQ⟩

-- A proof of `P ∨ Q` is a proof of one of the two sides, tagged.
example (P Q : Prop) (hP : P) : P ∨ Q := Or.inl hP
example (P Q : Prop) (hQ : Q) : P ∨ Q := Or.inr hQ

-- `True` has one proof; from `False` anything follows (ex falso).
example : True := trivial
example (P : Prop) (h : False) : P := h.elim

-- So a theorem is a definition of a certain type, and `#check` prints its
-- type.  Here is the tower law of §1 of the notes (in the repository's
-- own file it is `GaloisNotes.S1.tower_law`).
#check @Module.finrank_mul_finrank

-- =====================================================================
-- §2. Tactic mode: proving step by step
-- =====================================================================

-- `by` switches to tactic mode: the goal is displayed, tactics change it,
-- and the proof is finished when no goals remain.

-- `constructor` splits `P ∧ Q` into its two halves; `·` focuses on one.
example (P Q : Prop) (hP : P) (hQ : Q) : P ∧ Q := by
  constructor
  · exact hP
  · exact hQ

-- `intro h` assumes the hypothesis `h : P` of a goal `P → Q`.
example (P Q : Prop) (hPQ : P → Q) : P → Q := by
  intro hP
  exact hPQ hP

-- `apply h` replaces the goal `Q` by the hypotheses of `h : P → Q`.
example (P Q : Prop) (h : P → Q) (hP : P) : Q := by
  apply h
  exact hP

-- `rw [h]` rewrites with an equality `h : a = b` (left to right).
example (a b : ℕ) (h : a = b) : a * 2 = b * 2 := by
  rw [h]

-- `simp` simplifies using a built-in list of lemmas (and the ones you name).
example (n : ℕ) : n + 0 = n := by
  simp

-- `norm_num` does arithmetic, `omega` linear arithmetic on ℕ and ℤ,
-- `ring` equalities in commutative rings.
example : (10 : ℕ) = 2 * 5 := by
  norm_num

example (a b c : ℕ) (h₁ : a ≤ b) (h₂ : b ≤ c) : a ≤ c := by
  omega

example (x y : ℚ) : (x + y) ^ 2 = x ^ 2 + 2 * x * y + y ^ 2 := by
  ring

-- `use` provides a witness for an existential goal `∃ x, ...`.
example : ∃ n : ℕ, n * n = 9 := by
  exact ⟨3, by norm_num⟩

-- =====================================================================
-- §3. Definitions, structures, inductive types, induction
-- =====================================================================

-- `def` introduces a function by giving its value.
def double (n : ℕ) : ℕ := 2 * n

-- Unfolding a definition is what `simp [double]` / `rw [double]` do.
theorem double_eq_add (n : ℕ) : double n = n + n := by
  rw [double, two_mul]

-- A `structure` is a record: a new type bundling named fields.
structure Point where
  x : ℤ
  y : ℤ

def Point.translate (p : Point) (dx : ℤ) : Point := ⟨p.x + dx, p.y⟩

example : (Point.mk 1 2).translate 3 = ⟨4, 2⟩ := rfl

-- An `inductive` type is given by its constructors.  Functions on it are
-- defined by pattern matching.
inductive Sign where
  | plus  : Sign
  | minus : Sign

def Sign.flip : Sign → Sign
  | .plus  => .minus
  | .minus => .plus

example : Sign.flip (.flip .plus) = .plus := rfl

-- Proof by induction: one goal per constructor, `ih` is the hypothesis.
theorem zero_add' (n : ℕ) : 0 + n = n := by
  induction n with
  | zero => rfl
  | succ n ih => rw [Nat.add_succ, ih]

-- =====================================================================
-- §4. Typeclasses: how `IsGalois F E` is found without being written
-- =====================================================================

-- A `class` is a structure whose fields are found automatically by
-- *instance search*: when Lean needs a term of that type and it is a
-- typeclass parameter (in square brackets), it looks for an `instance`.

class HasDouble (α : Type) where
  double : α → α

instance : HasDouble ℕ where
  double n := 2 * n

example : HasDouble.double 5 = 10 := rfl

-- The same mechanism drives all of Mathlib: `[Field k]`, `[Algebra k K]`,
-- `[FiniteDimensional k K]`, `[IsGalois k K]` are typeclass assumptions,
-- and a theorem is stated for the weakest list of them that suffices.
-- Printing one shows the whole context, every bracket an assumption:
#check @IsGalois.card_aut_eq_finrank

-- =====================================================================
-- §5. Reading the files of this repository
-- =====================================================================

open IntermediateField

-- (a) A proof can be a single term: this is `GaloisNotes.S1.tower_law`,
--     which is Mathlib's `Module.finrank_mul_finrank` with the sides
--     swapped (`.symm`).
example {k L K : Type*} [Field k] [Field L] [Field K]
    [Algebra k L] [Algebra L K] [Algebra k K] [IsScalarTower k L K]
    [FiniteDimensional k L] [FiniteDimensional L K] :
    Module.finrank k K = Module.finrank k L * Module.finrank L K :=
  (Module.finrank_mul_finrank k L K).symm

-- (b) A proof by tactics: the Galois correspondence reverses inclusions,
--     which is `GaloisNotes.S4.fixingSubgroup_le_iff`, direction
--     `K ≤ L → Gal(K/L) ≤ Gal(K/L')`.  Read it line by line:
variable {F E : Type*} [Field F] [Field E] [Algebra F E]

example (K L : IntermediateField F E) (h : K ≤ L) :
    L.fixingSubgroup ≤ K.fixingSubgroup := by
  -- goal: L.fixingSubgroup ≤ K.fixingSubgroup, i.e. every element of the
  -- left subgroup lies in the right one.
  intro σ hσ x
  -- now σ fixes L (hσ), x is an element of K, and we must show σ x = x.
  -- The same element, viewed as an element of L, is `⟨x, h x⟩`.
  exact hσ ⟨x.1, h x.2⟩

-- (c) The infinite Galois correspondence is a definition in Mathlib; the
--     notes state it as `GaloisNotes.S6.infiniteGaloisCorrespondence`.
example {k K : Type*} [Field k] [Field K] [Algebra k K] [IsGalois k K] :
    IntermediateField k K ≃o (ClosedSubgroup Gal(K/k))ᵒᵈ :=
  InfiniteGalois.IntermediateFieldEquivClosedSubgroup

-- =====================================================================
-- §6. How to find your way in Mathlib
-- =====================================================================

-- In a Lean file (or in the infoview of an editor) these commands ask
-- Lean itself:
--
--   #check @name     the type of a declaration
--   #print name      its definition / proof term
--   exact?           find a lemma that closes the goal
--   apply?           find a lemma that applies to the goal
--   simp?            show which simp lemmas were used
--   rw?              find a rewrite that makes progress
--
-- They are also available as tactics inside a proof: write `exact?` on a
-- line by itself.  Searching by name or statement: the Mathlib docs, and
-- the search engines at leansearch.net and loogle.lean-fro.org.

-- =====================================================================
-- §7. Exercises (answers in comments)
-- =====================================================================

-- 1. Symmetry of equality.
-- example (a b : ℕ) (h : a = b) : b = a := by exact h.symm

-- 2. A proposition is equal to itself: `rfl` proves it.
-- example (P : Prop) : P = P := rfl

-- 3. The whole finite Galois group has the base field as fixed field.
-- example {F E : Type*} [Field F] [Field E] [Algebra F E]
--     [FiniteDimensional F E] [IsGalois F E] :
--     IntermediateField.fixedField (⊤ : Subgroup Gal(E/F)) = ⊥ := by simp

-- 4. Compose two rewrites.
-- example (a b c : ℕ) (h₁ : a = b) (h₂ : b = c) : a = c := by
--   rw [h₁, h₂]

end Tour
