import IntegralAnalysis
import Mathlib.MeasureTheory.Measure.Lebesgue.Basic
import Mathlib.MeasureTheory.Integral.Lebesgue.Map

open MeasureTheory ProbabilityTheory
open scoped ENNReal
namespace MO362289

noncomputable def scaledPDF (z : ℝ) : ℝ≥0∞ :=
  ENNReal.ofReal (3/2 : ℝ) * betaPDF (1/2) (1/2) ((3/2)*z)

theorem scaled_beta_test (φ : ℝ → ℝ≥0∞) (hφ : Measurable φ) :
    (∫⁻ x, φ ((2/3 : ℝ)*x) ∂μ) = ∫⁻ z, scaledPDF z * φ z := by
  have hc := lintegral_map (μ := (volume : Measure ℝ))
    (f := fun z => betaPDF (1/2) (1/2) ((3/2)*z) * φ z)
    (g := fun x : ℝ => (2/3)*x)
    (by unfold betaPDF; fun_prop) (by fun_prop)
  rw [Real.map_volume_mul_left (by norm_num : (2/3 : ℝ) ≠ 0), lintegral_smul_measure] at hc
  norm_num only [inv_div, abs_of_pos (by norm_num : (0 : ℝ) < 3/2), smul_eq_mul] at hc
  have he (x : ℝ) : (3/2 : ℝ)*((2/3)*x) = x := by ring
  simp_rw [he] at hc
  unfold μ betaMeasure
  rw [lintegral_withDensity_eq_lintegral_mul _ (by unfold betaPDF; fun_prop) (by fun_prop)]
  simp only [Pi.mul_apply]
  rw [← hc]
  simp_rw [scaledPDF, mul_assoc]
  rw [lintegral_const_mul _ (by unfold betaPDF; fun_prop)]

theorem map_scaled_beta :
    Measure.map (fun x : ℝ => (2/3)*x) μ = volume.withDensity scaledPDF := by
  refine Measure.ext_of_lintegral _ (fun φ hφ => ?_)
  rw [lintegral_map hφ (by fun_prop),
    lintegral_withDensity_eq_lintegral_mul _ (by unfold scaledPDF betaPDF; fun_prop) hφ]
  exact scaled_beta_test φ hφ

noncomputable def sumPDF (z : ℝ) : ℝ≥0∞ := ∫⁻ y, scaledPDF (z-y/3) ∂μ

theorem weighted_sum_test (φ : ℝ → ℝ≥0∞) (hφ : Measurable φ) :
    (∫⁻ p : ℝ × ℝ, φ ((2/3)*p.1+p.2/3) ∂μ.prod μ) =
      ∫⁻ z, sumPDF z * φ z := by
  rw [lintegral_prod_symm' _ (by fun_prop)]
  calc
    _ = ∫⁻ y, ∫⁻ z, scaledPDF z * φ (z+y/3) ∂volume ∂μ := by
      apply lintegral_congr
      intro y
      exact scaled_beta_test (fun z => φ (z+y/3)) (by fun_prop)
    _ = ∫⁻ y, ∫⁻ z, scaledPDF (z-y/3) * φ z ∂volume ∂μ := by
      apply lintegral_congr
      intro y
      have h := lintegral_add_right_eq_self (μ := (volume : Measure ℝ))
        (fun z => scaledPDF (z-y/3) * φ z) (y/3)
      simpa only [add_sub_cancel_right] using h
    _ = ∫⁻ z, ∫⁻ y, scaledPDF (z-y/3) * φ z ∂μ ∂volume := by
      apply lintegral_lintegral_swap
      exact (show Measurable _ by unfold scaledPDF betaPDF; fun_prop).aemeasurable
    _ = _ := by
      apply lintegral_congr
      intro z
      exact lintegral_mul_const _ (by unfold scaledPDF betaPDF; fun_prop)

theorem map_weighted_sum :
    Measure.map (fun p : ℝ × ℝ => (2/3)*p.1+p.2/3) (μ.prod μ) =
      volume.withDensity sumPDF := by
  refine Measure.ext_of_lintegral _ (fun φ hφ => ?_)
  rw [lintegral_map hφ (by fun_prop),
    lintegral_withDensity_eq_lintegral_mul _
      (by unfold sumPDF scaledPDF betaPDF; fun_prop) hφ]
  exact weighted_sum_test φ hφ

theorem sumPDF_center {s : ℝ} (hs : |s| < 1/12) :
    sumPDF (1/2+s) = ENNReal.ofReal ((1 / beta (1/2) (1/2)) * H s) := by
  have hb : 0 < (1 / beta (1/2) (1/2) : ℝ) :=
    one_div_pos.mpr (beta_pos (by norm_num) (by norm_num))
  have hi := (integrable_shifted continuous_g hs.le).const_mul (1 / beta (1/2) (1/2))
  have hn : ∀ᵐ y ∂μ, 0 ≤ (1 / beta (1/2) (1/2)) * g (s+1/6-y/3) := by
    filter_upwards [beta_support] with y hy
    exact mul_nonneg hb.le (Real.rpow_pos_of_pos
      (sub_pos.mpr (quarter_interior (shifted_argument_mem hs.le ⟨hy.1.le, hy.2.le⟩))) _).le
  unfold sumPDF
  calc
    _ = ∫⁻ y, ENNReal.ofReal ((1 / beta (1/2) (1/2)) * g (s+1/6-y/3)) ∂μ := by
      apply lintegral_congr_ae
      filter_upwards [beta_support] with y hy
      rw [scaledPDF, betaPDF, ← ENNReal.ofReal_mul (by norm_num : (0 : ℝ) ≤ 3/2)]
      exact congrArg ENNReal.ofReal (scaled_beta_kernel hs ⟨hy.1.le, hy.2.le⟩)
    _ = _ := by
      rw [← ofReal_integral_eq_lintegral_ofReal hi hn, integral_const_mul]
      rfl

#print axioms sumPDF_center
#print axioms weighted_sum_test
#print axioms map_weighted_sum
#print axioms scaled_beta_test
#print axioms map_scaled_beta
end MO362289
