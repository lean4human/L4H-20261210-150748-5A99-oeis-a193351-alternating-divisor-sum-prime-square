import Mathlib

/-- The alternating sum of the positive divisors of n in decreasing order. -/
def a193351AlternatingDivisorSum (n : ℕ) : ℤ :=
  ((n.divisors.sort (· ≥ ·)).map fun d : ℕ ↦ (d : ℤ)).alternatingSum

def wishpool_target_prop : Prop :=
  ∀ n : ℕ, 3 < n → Nat.Prime (a193351AlternatingDivisorSum n).toNat →
    (∃ t : ℕ, n = t ^ 2) ∨ (∃ t : ℕ, n = 2 * t ^ 2)
