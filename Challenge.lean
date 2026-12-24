module

public import Mathlib.Algebra.Order.Group.Abs
public import Mathlib.Basic.Real.Basic
public import Mathlib.Data.Fin.Basic

@[expose] public section

/-!
# Equality of Real and Integer Optimal Golomb Ruler Lengths Up to Seven Marks (`k ≤ 6`)

Standalone statement surface formalizing the agreement of real-mark and integer-mark optimal
Golomb ruler lengths for up to seven marks (`k ≤ 6`, lengths `0, 1, 3, 6, 11, 17, 25`; OEIS `A003022`),
matching `IsRuler` and the small-order range of `real_and_integer_optima_agree` in
`FormalConjectures/Arxiv/2611.22656/RealGolombRulers.lean` (E. Notik, `arXiv:2611.22656v3`).
-/

namespace RealGolombRulers

/-- A normalized ruler with `k + 1` marks in an ordered ring `R` and unit pairwise
distance separation (Notik, `arXiv:2611.22656`, Definition 1;
`FormalConjectures/Arxiv/2611.22656/RealGolombRulers.lean`). -/
def IsRuler {R : Type*} [Ring R] [LinearOrder R] {k : ℕ} (x : Fin (k + 1) → R) : Prop :=
  x 0 = 0 ∧
  (∀ i j, i < j → 1 ≤ x j - x i) ∧
  ∀ i j u v, i < j → u < v → (i, j) ≠ (u, v) →
    1 ≤ |(x j - x i) - (x v - x u)|

/-- For every `k ≤ 6` (rulers with up to seven marks) and every real Golomb ruler
`x : Fin (k + 1) → ℝ`, there exists an integer Golomb ruler `y : Fin (k + 1) → ℤ`
whose length `y (Fin.last k)` does not exceed `x (Fin.last k)`. -/
theorem real_and_integer_optima_agree_le_six (k : ℕ) (hk : k ≤ 6)
    (x : Fin (k + 1) → ℝ) (hx : IsRuler x) :
    ∃ y : Fin (k + 1) → ℤ, IsRuler y ∧ (y (Fin.last k) : ℝ) ≤ x (Fin.last k) := by
  sorry

/-- Sharp seven-mark (`k = 6`) real Golomb ruler length lower bound `25 ≤ x (Fin.last 6)`. -/
theorem seven_mark_real_golomb_lower_bound
    (x : Fin 7 → ℝ) (hx : IsRuler x) :
    (25 : ℝ) ≤ x (Fin.last 6) := by
  sorry

end RealGolombRulers
