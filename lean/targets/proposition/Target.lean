import Mathlib

def wishpool_target_prop : Prop :=
  ∀ ε : ℝ, 0 < ε →
    ∃ C X : ℝ, 0 < C ∧ 2 ≤ X ∧
      ∀ x : ℝ, X ≤ x →
        |Finset.sum (Finset.Icc (1 : ℕ) ⌊x⌋₊)
          (fun n => ((-1 : ℝ) ^ ArithmeticFunction.cardFactors n) / (n : ℝ))| ≤
          C * Real.rpow x (ε - (1 : ℝ) / 2)
