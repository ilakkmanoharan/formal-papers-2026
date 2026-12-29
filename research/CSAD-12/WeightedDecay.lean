import Mathlib

/-! CSAD-12: proposed real-series statement, owner-side candidate only.
Source: https://sci-layer.vercel.app/articles/csad-12-weighted-collatz-descent
Not compiled in Mathlib here; not a theorem. -/

namespace CSAD12

def T (n : ℕ) : ℕ := if n % 2 = 0 then n / 2 else (3*n+1)/2

def iter (n : ℕ) : ℕ → ℕ
  | 0 => n
  | k+1 => T (iter n k)

def Survive (n k : ℕ) : Prop :=
  2 ≤ n ∧ ∀ j, 1 ≤ j → j ≤ k → n ≤ iter n j

noncomputable def mass (k : ℕ) : ℝ := by
  classical
  exact ∑' n : ℕ, if Survive n k then ((n : ℝ)^2)⁻¹ else 0

/-- The open quantitative weighted descent conjecture, not a verified proof. -/
def WeightedDecay : Prop :=
  ∃ C η : ℝ, 0 < C ∧ 0 < η ∧ ∀ k : ℕ, 1 ≤ k → mass k ≤ C / Real.rpow (k : ℝ) η

end CSAD12
