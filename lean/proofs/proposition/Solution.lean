-- trureturing-ref: 1161e97e2525bf5f234321685d4420c8c52f30a4
import Target
import D5.S1.Recurrence.Bilateral.ScaledBilateralProductModNine

open PowerSeries
open D5.S1.Recurrence.Bilateral.ScaledBilateralProductModNine

theorem wishpool_solution : wishpool_target_prop := by
  unfold wishpool_target_prop
  constructor
  · refine ⟨generatingSeries 2, ?_⟩
    unfold HannaA381365.IsGF
    exact generating_equation 2 (by norm_num)
  · intro A hA n hn
    unfold HannaA381365.IsGF at hA
    obtain ⟨h0, hEq⟩ := hA
    have hgen : A = generatingSeries 2 :=
      generating_unique 2 (by norm_num) A h0 hEq
    rw [hgen]
    simpa only [generatingSeries, coeff_mk] using hanna_conjecture_a381365 n hn
