import Mathlib

/-!
# Erdős–Straus beyond Mordell: modulus 9240

A special case of Erdős Problem 242 (the Erdős–Straus conjecture), in the same form as qedmarket's
P308. Mordell's identities settle every `n` outside six classes mod 840. Lifting those six classes to
the modulus `9240 = 840 · 11` gives 66 classes; this statement asks for every `n > 2` outside the 41
of them listed below.

It is strictly stronger than the Mordell (mod 840) case, and still a statement about explicit
identities, not the open conjecture.
-/

namespace Subproblems.ErdosStraus9240

/-- The residues mod 9240 that are excluded. -/
def excluded : Finset ℕ := {1, 169, 289, 361, 529, 841, 961, 1201, 1369, 1681, 1849, 2041, 2209, 2521, 2641, 2689, 2809, 3361, 3481, 3529, 3721, 3889, 4321, 4369, 4489, 5041, 5161, 5209, 5329, 5569, 6001, 6169, 6241, 6889, 7009, 7561, 7681, 7849, 7921, 8089, 8761}

theorem claim (n : ℕ) (hn : 2 < n) (hmod : n % 9240 ∉ excluded) :
    ∃ x y z : ℕ, 1 ≤ x ∧ x < y ∧ y < z ∧
      (4 / n : ℚ) = 1 / x + 1 / y + 1 / z := by
  sorry

end Subproblems.ErdosStraus9240
