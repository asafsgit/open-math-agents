import OMAStatements.S_mo_362289
import Mathlib.Analysis.SpecialFunctions.Pow.Deriv
import Mathlib.MeasureTheory.Integral.Bochner.Basic
import Mathlib.Tactic
import Mathlib.Probability.Distributions.Beta
import Mathlib.MeasureTheory.Integral.Lebesgue.Map
import Mathlib.MeasureTheory.Group.Arithmetic
import Mathlib.Analysis.Calculus.ParametricIntegral
import Mathlib.MeasureTheory.Function.LocallyIntegrable
import Mathlib.Analysis.SpecialFunctions.Log.Deriv
import Mathlib.MeasureTheory.Measure.Lebesgue.Basic

/- Research lemma only. This file is NOT a proof of MO-362289. -/
namespace MO362289
noncomputable def g (x : ℝ) : ℝ := (1 / 9 - x ^ 2) ^ (-(1 / 2 : ℝ))
noncomputable def g1 (x : ℝ) : ℝ := x * (1 / 9 - x ^ 2) ^ (-(3 / 2 : ℝ))
noncomputable def g2 (x : ℝ) : ℝ :=
  (1 / 9 - x ^ 2) ^ (-(3 / 2 : ℝ)) +
    3 * x ^ 2 * (1 / 9 - x ^ 2) ^ (-(5 / 2 : ℝ))

theorem deriv_g {x : ℝ} (hx : x ^ 2 < 1 / 9) : HasDerivAt g (g1 x) x := by
  have hd : 1 / 9 - x ^ 2 ≠ 0 := ne_of_gt (sub_pos.mpr hx)
  have h := ((hasDerivAt_const x (1 / 9 : ℝ)).sub ((hasDerivAt_id x).pow 2)).rpow_const
    (p := -(1 / 2 : ℝ)) (Or.inl hd)
  convert h using 1 <;> norm_num [MO362289.g, MO362289.g1, Pi.sub_apply, Pi.pow_apply] <;> first | rfl | (simp_all; first | (left; ring) | ring) | ring

theorem deriv_g1 {x : ℝ} (hx : x ^ 2 < 1 / 9) : HasDerivAt g1 (g2 x) x := by
  have hd : 1 / 9 - x ^ 2 ≠ 0 := ne_of_gt (sub_pos.mpr hx)
  have h := (hasDerivAt_id x).mul
    (((hasDerivAt_const x (1 / 9 : ℝ)).sub ((hasDerivAt_id x).pow 2)).rpow_const
    (p := -(3 / 2 : ℝ)) (Or.inl hd))
  convert h using 1 <;> norm_num [MO362289.g1, MO362289.g2, Pi.sub_apply, Pi.pow_apply, Pi.mul_apply] <;> first | rfl | (simp_all; first | (left; ring) | ring) | ring

theorem curvature_bound {x : ℝ} (hx : x ^ 2 < 1 / 9) : 9 * g x ≤ g2 x := by
  have hd : 0 < (1 / 9 : ℝ) - x ^ 2 := sub_pos.mpr hx
  have h1 : ((1 / 9 : ℝ) - x ^ 2) ^ (-(3 / 2 : ℝ)) =
      (1 / 9 - x ^ 2) * (1 / 9 - x ^ 2) ^ (-(5 / 2 : ℝ)) := by
    have h := Real.rpow_add hd (1 : ℝ) (-(5 / 2 : ℝ))
    norm_num at h
    exact h
  have h2 : ((1 / 9 : ℝ) - x ^ 2) ^ (-(1 / 2 : ℝ)) =
      (1 / 9 - x ^ 2)^2 * (1 / 9 - x ^ 2) ^ (-(5 / 2 : ℝ)) := by
    have h := Real.rpow_add hd (2 : ℝ) (-(5 / 2 : ℝ))
    norm_num at h
    exact h
  have hp := Real.rpow_pos_of_pos hd (-(5 / 2 : ℝ))
  have hpoly : 0 ≤ x ^ 2 * (4 - 9 * x ^ 2) :=
    mul_nonneg (sq_nonneg x) (by linarith)
  have hh := mul_nonneg hpoly hp.le
  dsimp [g, g2]
  rw [h1, h2]
  nlinarith


open MeasureTheory

theorem integral_curvature_bound {α : Type*} [MeasurableSpace α]
    (μ : Measure α) (u : α → ℝ)
    (hu : ∀ᵐ y ∂μ, (u y)^2 < 1 / 9)
    (hg : Integrable (fun y => g (u y)) μ)
    (hg2 : Integrable (fun y => g2 (u y)) μ) :
    9 * (∫ y, g (u y) ∂μ) ≤ ∫ y, g2 (u y) ∂μ := by
  rw [← integral_const_mul]
  exact integral_mono_ae (hg.const_mul 9) hg2 (hu.mono fun y hy => curvature_bound hy)

end MO362289

/- Supporting results only; not a complete MO-362289 submission. -/
open MeasureTheory ProbabilityTheory Set
namespace MO362289

noncomputable def μ : Measure ℝ := betaMeasure (1/2) (1/2)

instance : IsProbabilityMeasure μ :=
  isProbabilityMeasureBeta (by norm_num) (by norm_num)

theorem beta_support : ∀ᵐ y ∂μ, 0 < y ∧ y < 1 := by
  unfold μ betaMeasure
  rw [ae_withDensity_iff (by unfold betaPDF; fun_prop)]
  filter_upwards [] with y
  intro hy
  by_contra hn
  exact hy (by simp [betaPDF, betaPDFReal, hn])

theorem beta_density_symmetric (y : ℝ) :
    betaPDFReal (1/2) (1/2) (1-y) = betaPDFReal (1/2) (1/2) y := by
  have hi : (0 < 1-y ∧ 1-y < 1) ↔ (0 < y ∧ y < 1) := by constructor <;> intro h <;> constructor <;> linarith
  simp only [betaPDFReal, hi]
  split_ifs <;> ring

/-- The first beta density stays away from its endpoints near the center. -/
theorem scaled_argument_interior {s y : ℝ}
    (hs : |s| < 1/12) (hy : y ∈ Icc (0 : ℝ) 1) :
    0 < (3/2 : ℝ) * (1/2+s-y/3) ∧
      (3/2 : ℝ) * (1/2+s-y/3) < 1 := by
  rcases abs_lt.mp hs with ⟨hsl, hsu⟩
  constructor <;> rcases hy with ⟨hyl, hyu⟩ <;> linarith

/-- A fixed positive denominator margin supports dominated differentiation. -/
theorem kernel_margin {s y : ℝ}
    (hs : |s| ≤ 1/12) (hy : y ∈ Icc (0 : ℝ) 1) :
    (7/144 : ℝ) ≤ 1/9 - (s+1/6-y/3)^2 := by
  rcases abs_le.mp hs with ⟨hsl, hsu⟩
  have hl : -(1/4 : ℝ) ≤ s+1/6-y/3 := by linarith [hy.2]
  have hu : s+1/6-y/3 ≤ (1/4 : ℝ) := by linarith [hy.1]
  nlinarith [mul_nonneg (sub_nonneg.mpr hu) (sub_nonneg.mpr hl)]

theorem center_kernel_support : ∀ᵐ y ∂μ, (1/6-y/3)^2 < (1/9 : ℝ) := by
  filter_upwards [beta_support] with y hy
  have h := kernel_margin (s := 0) (y := y) (by norm_num) ⟨hy.1.le, hy.2.le⟩
  norm_num at h
  linarith

theorem scaled_beta_kernel {s y : ℝ}
    (hs : |s| < 1/12) (hy : y ∈ Icc (0 : ℝ) 1) :
    (3/2 : ℝ) * betaPDFReal (1/2) (1/2) ((3/2)*(1/2+s-y/3)) =
    (1 / beta (1/2) (1/2)) * (1/9-(s+1/6-y/3)^2)^(-(1/2 : ℝ)) := by
  let z : ℝ := (3/2)*(1/2+s-y/3)
  have hz := scaled_argument_interior hs hy
  change 0 < z ∧ z < 1 at hz
  have hprod : z * (1-z) = (9/4 : ℝ) * (1/9-(s+1/6-y/3)^2) := by dsimp [z]; ring
  have hd : 0 < (1/9 : ℝ) - (s+1/6-y/3)^2 := by
    have hh := kernel_margin hs.le hy
    linarith
  have hc : (9/4 : ℝ)^(-(1/2 : ℝ)) = 2/3 := by
    rw [Real.rpow_neg (by norm_num : (0:ℝ) ≤ 9/4), ← Real.sqrt_eq_rpow]
    norm_num
  change (3/2 : ℝ) * betaPDFReal (1/2) (1/2) z = _
  rw [betaPDFReal, if_pos hz]
  have he : (1/2 : ℝ)-1 = -(1/2 : ℝ) := by norm_num
  rw [he]
  calc
    _ = (3/2 : ℝ) * (1 / beta (1/2) (1/2)) *
        (z * (1-z))^(-(1/2 : ℝ)) := by
      rw [Real.mul_rpow hz.1.le (by linarith [hz.2])]
      ring
    _ = _ := by
      rw [hprod, Real.mul_rpow (by norm_num : (0:ℝ) ≤ 9/4) hd.le, hc]
      ring

theorem beta_reflection_preserving : MeasurePreserving (fun y : ℝ => 1-y) μ μ := by
  refine ⟨by fun_prop, ?_⟩
  ext s hs
  rw [Measure.map_apply (by fun_prop) hs]
  change (volume.withDensity (betaPDF (1/2) (1/2))) ((fun y : ℝ => 1-y) ⁻¹' s) =
    (volume.withDensity (betaPDF (1/2) (1/2))) s
  rw [withDensity_apply _ (by measurability), withDensity_apply _ hs]
  have h := (volume.measurePreserving_sub_left (1 : ℝ)).setLIntegral_comp_preimage
    hs (show Measurable (betaPDF (1/2) (1/2)) by unfold betaPDF; fun_prop)
  simpa only [betaPDF, beta_density_symmetric] using h

theorem integral_beta_reflection (f : ℝ → ℝ) :
    (∫ y, f (1-y) ∂μ) = ∫ y, f y ∂μ := by
  exact beta_reflection_preserving.integral_comp
    (MeasurableEquiv.subLeft (1 : ℝ)).measurableEmbedding f

theorem integral_center_odd (f : ℝ → ℝ) (hf : ∀ x, f (-x) = -f x) :
    (∫ y, f (1/6-y/3) ∂μ) = 0 := by
  have h := integral_beta_reflection (fun y => f (1/6-y/3))
  have he (y : ℝ) : (1/6 : ℝ)-(1-y)/3 = -(1/6-y/3) := by ring
  simp_rw [he, hf, integral_neg] at h
  linarith

end MO362289

/- Supporting analysis for MO-362289, not a complete distribution-level disproof. -/
open MeasureTheory ProbabilityTheory Set Filter
open scoped Topology
namespace MO362289

theorem shifted_argument_mem {s y : ℝ} (hs : |s| ≤ 1/12)
    (hy : y ∈ Icc (0 : ℝ) 1) : s+1/6-y/3 ∈ Icc (-(1/4 : ℝ)) (1/4) := by
  rcases abs_le.mp hs with ⟨hsl, hsu⟩
  constructor <;> linarith [hy.1, hy.2]

theorem quarter_interior {x : ℝ} (hx : x ∈ Icc (-(1/4 : ℝ)) (1/4)) :
    x^2 < (1/9 : ℝ) := by
  nlinarith [mul_nonneg (sub_nonneg.mpr hx.2) (sub_nonneg.mpr hx.1)]

theorem integrable_shifted {f : ℝ → ℝ}
    (hf : ContinuousOn f (Icc (-(1/4 : ℝ)) (1/4))) {s : ℝ}
    (hs : |s| ≤ 1/12) : Integrable (fun y => f (s+1/6-y/3)) μ := by
  have hc : ContinuousOn (fun y : ℝ => f (s+1/6-y/3)) (Icc (0 : ℝ) 1) :=
    hf.comp (by fun_prop) (fun y hy => shifted_argument_mem hs hy)
  have hi := hc.integrableOn_Icc (μ := μ)
  have hm : μ.restrict (Icc (0 : ℝ) 1) = μ :=
    Measure.restrict_eq_self_of_ae_mem (beta_support.mono fun y hy => ⟨hy.1.le, hy.2.le⟩)
  simpa only [IntegrableOn, hm] using hi

theorem deriv_integral_shifted {f f' : ℝ → ℝ}
    (hf : ContinuousOn f (Icc (-(1/4 : ℝ)) (1/4)))
    (hf' : ContinuousOn f' (Icc (-(1/4 : ℝ)) (1/4)))
    (hd : ∀ x, x^2 < (1/9 : ℝ) → HasDerivAt f (f' x) x)
    {s : ℝ} (hs : |s| < 1/12) :
    HasDerivAt (fun t => ∫ y, f (t+1/6-y/3) ∂μ)
      (∫ y, f' (s+1/6-y/3) ∂μ) s := by
  obtain ⟨C, hC⟩ := (isCompact_Icc.image_of_continuousOn hf').isBounded.exists_norm_le
  have hn : Ioo (-(1/12 : ℝ)) (1/12) ∈ 𝓝 s := Ioo_mem_nhds (abs_lt.mp hs).1 (abs_lt.mp hs).2
  refine (hasDerivAt_integral_of_dominated_loc_of_deriv_le (μ := μ)
    (F := fun (t y : ℝ) => f (t+1/6-y/3))
    (bound := fun _ => C) (F' := fun t y => f' (t+1/6-y/3)) hn ?_
    (integrable_shifted hf hs.le) (integrable_shifted hf' hs.le).aestronglyMeasurable
    ?_ (integrable_const C) ?_).2
  · filter_upwards [hn] with t ht
    exact (integrable_shifted hf (abs_le.mpr ⟨ht.1.le, ht.2.le⟩)).aestronglyMeasurable
  · filter_upwards [beta_support] with y hy
    intro t ht
    exact hC _ (mem_image_of_mem f' (shifted_argument_mem
      (abs_le.mpr ⟨ht.1.le, ht.2.le⟩) ⟨hy.1.le, hy.2.le⟩))
  · filter_upwards [beta_support] with y hy
    intro t ht
    have hi := quarter_interior (shifted_argument_mem
      (abs_le.mpr ⟨ht.1.le, ht.2.le⟩) ⟨hy.1.le, hy.2.le⟩)
    simpa using! (hd _ hi).comp t (((hasDerivAt_id t).add_const (1/6)).sub_const (y/3))

theorem continuous_g : ContinuousOn g (Icc (-(1/4 : ℝ)) (1/4)) := by
  intro x hx
  exact (deriv_g (quarter_interior hx)).continuousAt.continuousWithinAt

theorem continuous_g1 : ContinuousOn g1 (Icc (-(1/4 : ℝ)) (1/4)) := by
  intro x hx
  exact (deriv_g1 (quarter_interior hx)).continuousAt.continuousWithinAt

theorem continuous_g2 : ContinuousOn g2 (Icc (-(1/4 : ℝ)) (1/4)) := by
  intro x hx
  have hd : (1/9 : ℝ)-x^2 ≠ 0 := ne_of_gt (sub_pos.mpr (quarter_interior hx))
  have hc : ContinuousAt (fun x : ℝ => (1/9 : ℝ)-x^2) x := by fun_prop
  exact ((hc.rpow_const (Or.inl hd)).add
    ((continuousAt_const.mul (continuousAt_id.pow 2)).mul
      (hc.rpow_const (Or.inl hd)))).continuousWithinAt

noncomputable def H (s : ℝ) : ℝ := ∫ y, g (s+1/6-y/3) ∂μ
noncomputable def H1 (s : ℝ) : ℝ := ∫ y, g1 (s+1/6-y/3) ∂μ
noncomputable def H2 (s : ℝ) : ℝ := ∫ y, g2 (s+1/6-y/3) ∂μ

theorem deriv_H {s : ℝ} (hs : |s| < 1/12) : HasDerivAt H (H1 s) s :=
  deriv_integral_shifted continuous_g continuous_g1 (fun _ hx => deriv_g hx) hs

theorem deriv_H1 {s : ℝ} (hs : |s| < 1/12) : HasDerivAt H1 (H2 s) s :=
  deriv_integral_shifted continuous_g1 continuous_g2 (fun _ hx => deriv_g1 hx) hs

theorem center_H1 : H1 0 = 0 := by
  simp only [H1, zero_add]
  apply integral_center_odd
  intro x
  simp [g1]

theorem center_curvature : 9 * H 0 ≤ H2 0 := by
  exact integral_curvature_bound μ (fun y => 0+1/6-y/3)
    (by simpa using center_kernel_support)
    (integrable_shifted continuous_g (by norm_num))
    (integrable_shifted continuous_g2 (by norm_num))

theorem H_pos {s : ℝ} (hs : |s| ≤ 1/12) : 0 < H s := by
  have hp : ∀ᵐ y ∂μ, 0 < g (s+1/6-y/3) := by
    filter_upwards [beta_support] with y hy
    exact Real.rpow_pos_of_pos
      (sub_pos.mpr (quarter_interior (shifted_argument_mem hs ⟨hy.1.le, hy.2.le⟩))) _
  have hn := integral_nonneg_of_ae (hp.mono fun _ h => h.le)
  by_contra h
  have hz : H s = 0 := le_antisymm (le_of_not_gt h) hn
  have he := (integral_eq_zero_iff_of_nonneg_ae
    (hp.mono fun _ h => h.le) (integrable_shifted continuous_g hs)).mp hz
  obtain ⟨y, hy, hzero⟩ := (hp.and he).exists
  exact (ne_of_gt hy) hzero

theorem center_log_second_derivative :
    HasDerivAt (deriv (fun s => Real.log (H s))) (H2 0 / H 0) 0 := by
  have hp := H_pos (s := 0) (by norm_num)
  have hd := (deriv_H1 (s := 0) (by norm_num)).div
    (deriv_H (s := 0) (by norm_num)) hp.ne'
  have he : (fun s => H1 s / H s) =ᶠ[𝓝 0] deriv (fun s => Real.log (H s)) := by
    filter_upwards [Ioo_mem_nhds (by norm_num : -(1/12 : ℝ) < 0)
      (by norm_num : (0 : ℝ) < 1/12)] with s hs
    have hs' : |s| < 1/12 := abs_lt.mpr hs
    exact ((deriv_H hs').log (H_pos hs'.le).ne').deriv.symm
  have hr : (H2 0 * H 0 - H1 0 * H1 0) / (H 0)^2 = H2 0 / H 0 := by
    rw [center_H1]
    field_simp
    ring
  rw [hr] at hd
  exact hd.congr_of_eventuallyEq he.symm

theorem center_log_curvature_ge_nine :
    9 ≤ deriv (deriv (fun s => Real.log (H s))) 0 := by
  rw [center_log_second_derivative.deriv]
  exact (le_div_iff₀ (H_pos (by norm_num))).mpr center_curvature

end MO362289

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

end MO362289

open MeasureTheory ProbabilityTheory Set Filter
open scoped ENNReal Topology
namespace MO362289

noncomputable def q (x : ℝ) : ℝ := (sumPDF x).toReal
noncomputable def c : ℝ := 1 / beta (1/2) (1/2)
theorem c_pos : 0 < c := one_div_pos.mpr (beta_pos (by norm_num) (by norm_num))

theorem q_local {x : ℝ} (hx : |x-1/2| < 1/12) : q x = c * H (x-1/2) := by
  have he : (1/2 : ℝ)+(x-1/2) = x := by ring
  have hh := sumPDF_center hx
  rw [he] at hh
  change (sumPDF x).toReal = _
  rw [hh]
  exact ENNReal.toReal_ofReal (mul_nonneg c_pos.le (H_pos hx.le).le)

theorem q_local_eventually {x : ℝ} (hx : |x-1/2| < 1/12) :
    q =ᶠ[𝓝 x] (fun t => c * H (t-1/2)) := by
  have hn : ∀ᶠ t in 𝓝 x, |t-1/2| < (1/12 : ℝ) :=
    (show Continuous (fun t : ℝ => |t-1/2|) by fun_prop).continuousAt.eventually_lt_const hx
  exact hn.mono fun _ ht => q_local ht

theorem deriv_q {x : ℝ} (hx : |x-1/2| < 1/12) :
    HasDerivAt q (c * H1 (x-1/2)) x := by
  have h := ((deriv_H hx).comp x ((hasDerivAt_id x).sub_const (1/2))).const_mul c
  simpa using h.congr_of_eventuallyEq (q_local_eventually hx)

theorem deriv_log_q {x : ℝ} (hx : |x-1/2| < 1/12) :
    HasDerivAt (fun t => Real.log (q t)) (H1 (x-1/2) / H (x-1/2)) x := by
  have hp : 0 < q x := by rw [q_local hx]; exact mul_pos c_pos (H_pos hx.le)
  have h := (deriv_q hx).log hp.ne'
  rw [q_local hx, mul_div_mul_left _ _ c_pos.ne'] at h
  exact h

theorem log_q_second :
    HasDerivAt (deriv (fun t => Real.log (q t))) (H2 0 / H 0) (1/2) := by
  have hp := H_pos (s := 0) (by norm_num)
  have hd := (deriv_H1 (s := 0) (by norm_num)).div (deriv_H (s := 0) (by norm_num)) hp.ne'
  have hr : (H2 0 * H 0 - H1 0 * H1 0) / (H 0)^2 = H2 0 / H 0 := by
    rw [center_H1]; field_simp; ring
  rw [hr] at hd
  have he : (fun x => H1 (x-1/2) / H (x-1/2)) =ᶠ[𝓝 (1/2)] deriv (fun t => Real.log (q t)) := by
    have hn : ∀ᶠ x in 𝓝 (1/2 : ℝ), |x-1/2| < (1/12 : ℝ) :=
      (show Continuous (fun x : ℝ => |x-1/2|) by fun_prop).continuousAt.eventually_lt_const (by norm_num)
    exact hn.mono fun x hx => (deriv_log_q hx).deriv.symm
  have hd' : HasDerivAt (H1 / H) (H2 0 / H 0) ((1/2 : ℝ)-1/2) := by simpa using hd
  have hc := hd'.comp (h := fun x : ℝ => x-1/2) (1/2 : ℝ) ((hasDerivAt_id (1/2 : ℝ)).sub_const (1/2))
  norm_num at hc
  exact hc.congr_of_eventuallyEq he.symm

theorem q_curvature_violation : 4 < deriv (deriv (fun x => Real.log (q x))) (1/2) := by
  rw [log_q_second.deriv]
  have h : 9 ≤ H2 0 / H 0 := (le_div_iff₀ (H_pos (by norm_num))).mpr center_curvature
  linarith

theorem sumPDF_integral : (∫⁻ x, sumPDF x) = 1 := by
  have h := weighted_sum_test (fun _ => 1) measurable_const
  simpa using h.symm

theorem q_is_density :
    Measure.map (fun p : ℝ × ℝ => (2/3)*p.1+p.2/3) (μ.prod μ) =
      volume.withDensity (fun x => ENNReal.ofReal (q x)) := by
  rw [map_weighted_sum]
  apply withDensity_congr_ae
  have hf := ae_lt_top (show Measurable sumPDF by unfold sumPDF scaledPDF betaPDF; fun_prop)
    (show (∫⁻ x, sumPDF x) ≠ ∞ by rw [sumPDF_integral]; simp)
  filter_upwards [hf] with x hx
  exact (ENNReal.ofReal_toReal hx.ne).symm

end MO362289

namespace MO362289
noncomputable def weights : Fin 2 → ℝ := ![2/3, 1/3]
theorem witness_law : OMA.S_mo_362289.averageLaw 2 weights =
    Measure.map (fun p : ℝ × ℝ => (2/3)*p.1+p.2/3) (μ.prod μ) := by
  have hm := (measurePreserving_piFinTwo (fun _ : Fin 2 => μ)).map_eq
  rw [← hm, Measure.map_map (by fun_prop) (by fun_prop)]
  unfold OMA.S_mo_362289.averageLaw
  congr 1
  funext x
  simp [weights, Fin.sum_univ_two, MeasurableEquiv.piFinTwo, μ]
  ring

theorem witness_regular : OMA.S_mo_362289.regularAtCenter q := by
  constructor
  · refine ⟨1/12, by norm_num, ?_⟩
    intro x hx
    constructor
    · rw [q_local hx]; exact mul_pos c_pos (H_pos hx.le)
    · exact (deriv_log_q hx).differentiableAt
  · exact log_q_second.differentiableAt
end MO362289

theorem OMA.disproof : ¬ (type_of% @OMA.S_mo_362289.main) := by
  intro h
  have hh := h 2 (by norm_num) MO362289.weights
    (by intro i; fin_cases i <;> norm_num [MO362289.weights])
    (by norm_num [MO362289.weights, Fin.sum_univ_two]) MO362289.q
    (by unfold MO362289.q MO362289.sumPDF MO362289.scaledPDF ProbabilityTheory.betaPDF; fun_prop)
    (fun _ => ENNReal.toReal_nonneg)
    (MO362289.witness_law.trans MO362289.q_is_density) MO362289.witness_regular
  linarith [MO362289.q_curvature_violation]

