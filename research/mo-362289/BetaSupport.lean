import Mathlib.Probability.Distributions.Beta
import Mathlib.MeasureTheory.Integral.Lebesgue.Map
import Mathlib.MeasureTheory.Group.Arithmetic
import Mathlib.MeasureTheory.Integral.Bochner.Basic
import Mathlib.Tactic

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

#print axioms integral_center_odd
#print axioms integral_beta_reflection
#print axioms beta_reflection_preserving
#print axioms scaled_beta_kernel
#print axioms beta_support
#print axioms beta_density_symmetric
#print axioms scaled_argument_interior
#print axioms kernel_margin
#print axioms center_kernel_support
end MO362289
