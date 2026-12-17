import Mathlib

universe u v

/-- A simple three-uniform hypergraph with a specified vertex type. -/
structure E593TripleSystem (V : Type u) where
  edges : Set (Set V)
  edge_size : ∀ e ∈ edges, e.ncard = 3

/-- A proper coloring has no monochromatic triple. -/
def E593Colorable {V : Type u} (H : E593TripleSystem V) (C : Type v) : Prop :=
  ∃ color : V → C, ∀ e ∈ H.edges, ¬ ∃ c : C, ∀ x ∈ e, color x = c

/-- The given list of triples occurs on distinct labeled vertices. -/
def E593ContainsTriples {V : Type u} {n : ℕ}
    (H : E593TripleSystem V) (triples : Set (Set (Fin n))) : Prop :=
  ∃ f : Fin n ↪ V, ∀ e ∈ triples, Set.image (fun i => f i) e ∈ H.edges

def wishpool_target_prop : Prop :=
  ∀ (V : Type u) (H : E593TripleSystem V), ¬ E593Colorable H ℕ →
    E593ContainsTriples H ({{0, 1, 2}, {0, 1, 3}} : Set (Set (Fin 4))) ∨
      E593ContainsTriples H ({{0, 1, 5}, {1, 2, 6}, {2, 3, 7}, {3, 4, 8}, {4, 0, 9}} : Set (Set (Fin 10)))
