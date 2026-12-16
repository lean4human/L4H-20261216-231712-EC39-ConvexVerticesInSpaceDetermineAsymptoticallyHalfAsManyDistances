import Mathlib

def wishpool_target_prop : Prop :=
  ∀ ε : ℝ, 0 < ε →
    ∃ N : ℕ, ∀ P : Finset (EuclideanSpace ℝ (Fin 3)), N ≤ P.card →
      (P : Set (EuclideanSpace ℝ (Fin 3))) ⊆
        Set.extremePoints ℝ (convexHull ℝ (P : Set (EuclideanSpace ℝ (Fin 3)))) →
      (1 - ε) * ((P.card : ℝ) / 2) ≤
        (({d : ℝ | ∃ x ∈ P, ∃ y ∈ P, x ≠ y ∧ dist x y = d}).ncard : ℝ)
