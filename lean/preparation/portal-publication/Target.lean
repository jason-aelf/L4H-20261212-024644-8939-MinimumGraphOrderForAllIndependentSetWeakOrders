import Mathlib

def wishpool_target_prop : Prop :=
  let countIndependentSets (n : ℕ) (G : SimpleGraph (Fin n)) (k : ℕ) : ℕ := by
    classical
    exact
      (((Finset.univ : Finset (Fin n)).powersetCard k).filter
        (fun vertices => ∀ u ∈ vertices, ∀ v ∈ vertices, ¬ G.Adj u v)).card
  let realizes (m blocks n : ℕ) (rank : Fin m → Fin blocks)
      (G : SimpleGraph (Fin n)) : Prop :=
    0 < countIndependentSets n G m ∧
      (∀ k : ℕ, m < k → countIndependentSets n G k = 0) ∧
      (∀ i j : Fin m,
        countIndependentSets n G ((i : ℕ) + 1) ≤ countIndependentSets n G ((j : ℕ) + 1) ↔
          rank i ≤ rank j)
  ∃ minimumOrder : ℕ → ℕ,
    ∀ m : ℕ, 0 < m →
      (∀ (blocks : ℕ) (rank : Fin m → Fin blocks),
        Function.Surjective rank →
          ∃ (n : ℕ) (G : SimpleGraph (Fin n)),
            n ≤ minimumOrder m ∧ realizes m blocks n rank G) ∧
      (∃ (blocks : ℕ) (rank : Fin m → Fin blocks),
        Function.Surjective rank ∧
          ∀ (n : ℕ) (G : SimpleGraph (Fin n)),
            realizes m blocks n rank G → minimumOrder m ≤ n)
