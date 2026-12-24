module

public import Mathlib.Algebra.Order.Group.Abs
public import Mathlib.Basic.Real.Basic
public import Mathlib.Data.Fin.Basic

@[expose] public section

namespace RealGolombRulers

/-- A normalized ruler with `k + 1` marks in an ordered ring `R` and unit pairwise
distance separation (Notik, `arXiv:2611.22656`, Definition 1;
`FormalConjectures/Arxiv/2611.22656/RealGolombRulers.lean`). -/
def IsRuler {R : Type*} [Ring R] [LinearOrder R] {k : ℕ} (x : Fin (k + 1) → R) : Prop :=
  x 0 = 0 ∧
  (∀ i j, i < j → 1 ≤ x j - x i) ∧
  ∀ i j u v, i < j → u < v → (i, j) ≠ (u, v) →
    1 ≤ |(x j - x i) - (x v - x u)|

end RealGolombRulers
