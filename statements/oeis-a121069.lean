import Mathlib

/-!
# The jumping champion conjecture (OEIS A121069)

Source: https://oeis.org/A121069
Original conjecture: Odlyzko, Rubinstein, and Wolf, Jumping Champions.
https://doi.org/10.1080/10586458.1999.10504393
Credit: @cz0211wyx

A cutoff includes both endpoints of each counted consecutive-prime gap.
Natural cutoffs suffice because a real cutoff includes the same primes as its floor.
A gap is a champion whenever it occurs and is tied for the largest count.
-/

namespace OMA.S_oeis_a121069

def gapCount (x d : ℕ) : ℕ :=
  ((Finset.range (x + 1)).filter fun p =>
    p.Prime ∧ p < p + d ∧ (p + d).Prime ∧ p + d ≤ x ∧
      ∀ q ∈ Finset.Ioo p (p + d), ¬ q.Prime).card

theorem main : ∀ d : ℕ, 1 < d →
    (∃ x : ℕ, 0 < gapCount x d ∧ ∀ e : ℕ, gapCount x e ≤ gapCount x d) ↔
      (d = 4 ∨ ∃ p : ℕ, p.Prime ∧ d = primorial p) := by
  sorry

end OMA.S_oeis_a121069
