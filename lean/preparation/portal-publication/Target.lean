import Mathlib

/-- Squares have natural roots, including zero. -/
def oeisA400520Square (x : ℕ) : Prop := ∃ s : ℕ, x = s ^ 2

/-- Triangular numbers have natural indices, including zero. -/
def oeisA400520Triangular (x : ℕ) : Prop := ∃ t : ℕ, 2 * x = t * (t + 1)

/-- The choice of product or successor is independent in the two tests. -/
def oeisA400520Admissible (n k : ℕ) : Prop :=
  (oeisA400520Square (n * k) ∨ oeisA400520Square (n * k + 1)) ∧
    (oeisA400520Triangular (n * k) ∨ oeisA400520Triangular (n * k + 1))

/-- The least positive admissible multiplier, with failure value −1. -/
noncomputable def oeisA400520 (n : ℕ) : ℤ := by
  classical
  exact if h : ∃ k : ℕ, 1 ≤ k ∧ oeisA400520Admissible n k then (Nat.find h : ℤ) else -1

/-- The positivity conjecture in OEIS A400520. -/
def wishpool_target_prop : Prop :=
  ∀ n : ℕ, 0 < oeisA400520 n
