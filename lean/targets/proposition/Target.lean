import Mathlib.Combinatorics.SimpleGraph.Paths
import Mathlib.Combinatorics.SimpleGraph.Finite

def CycleEdges {V : Type} (G : SimpleGraph V) (E : Set (Sym2 V)) : Prop :=
  ∃ (v : V) (w : G.Walk v v), w.IsCycle ∧ w.edgeSet = E

def wishpool_target_prop : Prop :=
  ∀ (k m : ℕ) (E : Fin m → Set (Sym2 (Fin (2 * k + 1)))),
    (∀ i, CycleEdges (⊤ : SimpleGraph (Fin (2 * k + 1))) (E i)) →
    (⋃ i, E i) = (⊤ : SimpleGraph (Fin (2 * k + 1))).edgeSet →
    k ≤ m
