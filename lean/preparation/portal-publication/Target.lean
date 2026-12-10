import Mathlib

open PowerSeries
open scoped BigOperators

noncomputable def HannaA381365.embed : PowerSeries ℤ →+* LaurentSeries ℚ :=
  (HahnSeries.ofPowerSeries ℤ ℚ).comp (PowerSeries.map (Int.castRingHom ℚ))

/-- The bilateral Laurent summand in OEIS A381365, FORMULA (1). -/
noncomputable def HannaA381365.laurentTerm (A : PowerSeries ℤ) (j : ℤ) :
    LaurentSeries ℚ :=
  let x := HannaA381365.embed X
  let B := HannaA381365.embed A
  x ^ j * B ^ j * (B ^ j + 2 * x) ^ ((2 : ℤ) * j - 1) *
    (x ^ j + 2 * B) ^ ((2 : ℤ) * j - 1)

/-- Normalization and the coefficientwise bilateral identity. -/
def HannaA381365.IsGF (A : PowerSeries ℤ) : Prop :=
  constantCoeff A = 1 ∧
    ∀ N K : ℕ, N ≤ K →
      (∑ j ∈ Finset.Icc (-(K : ℤ)) K,
        (HannaA381365.laurentTerm A j).coeff (N : ℤ)) =
      if N = 0 then (1 / 3 : ℚ) else 0

def wishpool_target_prop : Prop :=
  (∃ A : PowerSeries ℤ, HannaA381365.IsGF A) ∧
    ∀ A : PowerSeries ℤ, HannaA381365.IsGF A →
      ∀ n : ℕ, 0 < n → coeff n A % 9 = 6
