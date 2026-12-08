import Mathlib

/-!
# Erdős 287 with gap 2

Erdős Problem 287 (qedmarket P644) asks: if `1 = ∑ 1/nᵢ` with `1 < n₁ < ⋯ < n_k`, `k ≥ 2`, must some
consecutive gap `n_{i+1} - nᵢ` be at least 3? This is the weaker gap-2 version: the denominators
can never be a run of consecutive integers. Equivalently, no sum of reciprocals of two or more
consecutive integers, each at least 2, equals 1. Same hypotheses as P644; only the conclusion's
constant changes from 3 to 2.
-/

namespace Subproblems.Erdos287GapTwo

theorem claim (k : ℕ) (hk : 2 ≤ k) (f : ℕ → ℕ)
    (hf1 : ∀ i, i < k → 1 < f i)
    (hmono : ∀ i j, i < j → j < k → f i < f j)
    (hsum : ∑ i ∈ Finset.range k, (1 : ℚ) / f i = 1) :
    ∃ i, i + 1 < k ∧ 2 ≤ f (i + 1) - f i := by
  sorry

end Subproblems.Erdos287GapTwo
