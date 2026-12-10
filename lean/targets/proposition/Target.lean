import Mathlib

/-- The normalized rational series specified by the NAME field of OEIS A300595. -/
def hannaA300595IsSource (F : PowerSeries ℚ) : Prop :=
  PowerSeries.constantCoeff F = 0 ∧ ∀ n : ℕ, 1 ≤ n →
    let E := (PowerSeries.exp ℚ).subst (PowerSeries.C ((n : ℚ) ^ 3) * F)
    PowerSeries.coeff n E = (n : ℚ) ^ 3 * PowerSeries.coeff (n - 1) E

/-- The rational characterization and ordinary coefficient integrality in OEIS A300595. -/
def wishpool_target_prop : Prop :=
  (∃! F : PowerSeries ℚ, hannaA300595IsSource F) ∧
    ∀ F : PowerSeries ℚ, hannaA300595IsSource F →
      ∀ m : ℕ, 1 ≤ m → ∃ z : ℤ, PowerSeries.coeff m F = (z : ℚ)
