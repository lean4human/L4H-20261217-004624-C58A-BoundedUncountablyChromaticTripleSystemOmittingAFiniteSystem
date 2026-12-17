import Mathlib

universe u v

/-- A simple 3-uniform hypergraph on the entire vertex type. -/
structure E1177TripleSystem (V : Type u) where
  edges : Set (Set V)
  edge_size : ∀ e ∈ edges, e.ncard = 3

/-- Containment by an injective vertex map that sends edges to edges. -/
def E1177Contains {W : Type v} {V : Type u}
    (S : E1177TripleSystem W) (H : E1177TripleSystem V) : Prop :=
  ∃ f : W ↪ V, ∀ e ∈ S.edges, Set.image (fun w => f w) e ∈ H.edges

/-- Weak vertex coloring, forbidding monochromatic edges. -/
def E1177Colorable {V : Type u} (H : E1177TripleSystem V) (C : Type v) : Prop :=
  ∃ color : V → C, ∀ e ∈ H.edges, ¬ ∃ c : C, ∀ x ∈ e, color x = c

/-- Va99, item 7.94(a), printed page 14. -/
def wishpool_target_prop : Prop :=
  ∀ (W : Type) [Finite W] (S : E1177TripleSystem W),
    (∃ (V : Type u) (H : E1177TripleSystem V),
      ¬ E1177Colorable H ℕ ∧ ¬ E1177Contains S H) →
    ∃ (V : Type u) (H : E1177TripleSystem V),
      ¬ E1177Colorable H ℕ ∧ ¬ E1177Contains S H ∧
        Cardinal.mk V ≤ (2 : Cardinal.{u}) ^ ((2 : Cardinal.{u}) ^ Cardinal.aleph0)
