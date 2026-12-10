import Mathlib

/-- The sequence in OEIS A104863, with zero at index zero. -/
def oeisA104863 : ℕ → ℕ
  | 0 => 0
  | 1 => 10
  | 2 => 30
  | n + 3 => Nat.sqrt (oeisA104863 (n + 2) ^ 2 + oeisA104863 (n + 1) ^ 2)

def wishpool_target_prop : Prop :=
  ∀ n : ℕ, 17 ≤ n → oeisA104863 n = oeisA104863 (n - 2) + oeisA104863 (n - 4) + 1
