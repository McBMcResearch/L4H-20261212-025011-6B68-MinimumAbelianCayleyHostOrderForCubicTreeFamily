import Mathlib

abbrev TreeFamilyAttachment {p : ℕ} (T : SimpleGraph (Fin p)) : Type :=
  Σ x : Fin p, Fin (3 - Nat.card (T.neighborSet x))

abbrev TreeFamilyVertex {p : ℕ} (T : SimpleGraph (Fin p)) : Type :=
  Fin p ⊕ (TreeFamilyAttachment T × Fin 5)

-- The edge between 0 and 1 in the complete graph is subdivided at 4.
def TreeFamilyBlockAdj (a b : Fin 5) : Prop :=
  (a < 4 ∧ b < 4 ∧ a ≠ b ∧ ¬ ((a = 0 ∧ b = 1) ∨ (a = 1 ∧ b = 0))) ∨
    (a = 4 ∧ (b = 0 ∨ b = 1)) ∨
    (b = 4 ∧ (a = 0 ∨ a = 1))

def TreeFamilyAdj {p : ℕ} (T : SimpleGraph (Fin p)) :
    TreeFamilyVertex T → TreeFamilyVertex T → Prop
  | .inl x, .inl y => T.Adj x y
  | .inl x, .inr b => x = b.1.1 ∧ b.2 = 4
  | .inr a, .inl y => a.1.1 = y ∧ a.2 = 4
  | .inr a, .inr b => a.1 = b.1 ∧ TreeFamilyBlockAdj a.2 b.2

def TreeFamilyHasHostOrder {p : ℕ} (T : SimpleGraph (Fin p)) (N : ℕ) : Prop :=
  ∃ (Γ : Type) (groupLaw : AddCommGroup Γ),
    letI : AddCommGroup Γ := groupLaw
    Finite Γ ∧ Nat.card Γ = N ∧
      ∃ (S : Set Γ) (label : TreeFamilyVertex T ↪ Γ),
        (0 : Γ) ∉ S ∧ (∀ s : Γ, s ∈ S ↔ -s ∈ S) ∧
          ∀ u v : TreeFamilyVertex T, TreeFamilyAdj T u v ↔ label u - label v ∈ S

def wishpool_target_prop : Prop :=
  ∃ order : (p : ℕ) → SimpleGraph (Fin p) → ℕ,
    ∀ (p : ℕ) (T : SimpleGraph (Fin p)),
      0 < p → T.IsTree → (∀ x : Fin p, Nat.card (T.neighborSet x) ≤ 3) →
      TreeFamilyHasHostOrder T (order p T) ∧
        ∀ N : ℕ, TreeFamilyHasHostOrder T N → order p T ≤ N
