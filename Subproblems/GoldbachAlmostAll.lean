import Mathlib

/-!
# Goldbach for almost all even numbers

A subproblem of Goldbach's conjecture (qedmarket P175): the even numbers that are **not** a sum of
two primes have density zero (Chudakov, van der Corput, Estermann, 1937–38). The proportion of
exceptions up to `N` tends to `0`.
-/

open Filter Topology

namespace Subproblems.GoldbachAlmostAll

/-- `n` is an even number greater than 2 that is not a sum of two primes. -/
def IsGoldbachException (n : ℕ) : Prop :=
  Even n ∧ 2 < n ∧ ¬ ∃ p q : ℕ, p.Prime ∧ q.Prime ∧ p + q = n

theorem claim :
    Tendsto (fun N : ℕ =>
      (({n : ℕ | n ≤ N ∧ IsGoldbachException n}.ncard : ℕ) : ℝ) / N)
      atTop (𝓝 0) := by
  sorry

end Subproblems.GoldbachAlmostAll
