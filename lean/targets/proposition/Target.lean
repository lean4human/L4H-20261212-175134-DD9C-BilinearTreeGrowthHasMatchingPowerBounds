import Mathlib

open Filter Set Topology
open scoped BigOperators

private noncomputable def evaluate {d : ℕ} (c : Fin d → Fin d → Fin d → ℝ) (s : Fin d → ℝ) :
    BinaryTree Unit → Fin d → ℝ
  | .nil => s
  | .node _ left right => fun k =>
    ∑ i : Fin d, ∑ j : Fin d, c k i j * evaluate c s left i * evaluate c s right j

/-- All coordinates obtained on all bracketings of exactly `n` copies of the seed. -/
private def coordinatesAt {d : ℕ} (c : Fin d → Fin d → Fin d → ℝ)
    (s : Fin d → ℝ) (n : ℕ) : Set ℝ :=
  {v | ∃ t : BinaryTree Unit, t.numLeaves = n ∧ ∃ k : Fin d, evaluate c s t k = v}

private def AttainsMaxima {d : ℕ} (c : Fin d → Fin d → Fin d → ℝ) (s : Fin d → ℝ)
    (g : ℕ → ℝ) : Prop :=
  ∀ n, 0 < n → IsGreatest (coordinatesAt c s n) (g n)

/-- The universal comparison in Bui's Question 1, on positive leaf counts. -/
def wishpool_target_prop : Prop :=
  ∀ (d : ℕ) (c : Fin d → Fin d → Fin d → ℝ) (s : Fin d → ℝ),
    0 < d → (∀ k, 0 < s k) → (∀ k i j, 0 ≤ c k i j) →
    ∃ (g : ℕ → ℝ) (rate : ℝ), AttainsMaxima c s g ∧
      Tendsto (fun n : ℕ => g n ^ (1 / (n : ℝ))) atTop (𝓝 rate) ∧
      ∃ r a b : ℝ, 0 < a ∧ 0 < b ∧ ∀ n : ℕ, 0 < n →
        a * (n : ℝ) ^ r * rate ^ n ≤ g n ∧ g n ≤ b * (n : ℝ) ^ r * rate ^ n
