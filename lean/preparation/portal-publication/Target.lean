import Mathlib.Analysis.Real.Sqrt
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Order.Bounds.Basic

open scoped BigOperators

/-- The power sum of the reciprocal forward rates of the cycle. -/
noncomputable def PtaszynskiDifferenceLower.inverseRateSum {n : ℕ}
    (k : Fin n → ℝ) (j : ℕ) : ℝ :=
  ∑ i, (k i)⁻¹ ^ j

/-- The ratio of the third to the first scaled winding-current cumulant. -/
noncomputable def PtaszynskiDifferenceLower.skewness {n : ℕ} (k : Fin n → ℝ) : ℝ :=
  let R := PtaszynskiDifferenceLower.inverseRateSum k
  3 * R 2 ^ 2 / R 1 ^ 4 - 2 * R 3 / R 1 ^ 3

/-- The ratio of the fourth to the second scaled winding-current cumulant. -/
noncomputable def PtaszynskiDifferenceLower.kurtosis {n : ℕ} (k : Fin n → ℝ) : ℝ :=
  let R := PtaszynskiDifferenceLower.inverseRateSum k
  15 * R 2 ^ 2 / R 1 ^ 4 - 20 * R 3 / R 1 ^ 3 + 6 * R 4 / (R 1 ^ 2 * R 2)

/-- The lower endpoint from Eq. (78). -/
noncomputable def PtaszynskiDifferenceLower.bound : ℝ :=
  3 * (107 - 51 * Real.sqrt 17) / 2048

/-- The universal lower inequality and its sharpness over all finite cycle sizes. -/
def wishpool_target_prop : Prop :=
  let C := PtaszynskiDifferenceLower.bound
  (∀ n : ℕ, 2 ≤ n → ∀ k : Fin n → ℝ, (∀ i, 0 < k i) →
    C ≤ PtaszynskiDifferenceLower.skewness k - PtaszynskiDifferenceLower.kurtosis k) ∧
  IsGLB {s : ℝ | ∃ n : ℕ, 2 ≤ n ∧ ∃ k : Fin n → ℝ, (∀ i, 0 < k i) ∧
    s = PtaszynskiDifferenceLower.skewness k - PtaszynskiDifferenceLower.kurtosis k} C
