import Kernel
import BetaSupport
import Mathlib.Analysis.Calculus.ParametricIntegral
import Mathlib.MeasureTheory.Function.LocallyIntegrable
import Mathlib.Analysis.SpecialFunctions.Log.Deriv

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

#print axioms integrable_shifted
#print axioms deriv_integral_shifted
#print axioms deriv_H
#print axioms deriv_H1
#print axioms center_H1
#print axioms center_curvature
#print axioms H_pos
#print axioms center_log_second_derivative
#print axioms center_log_curvature_ge_nine
end MO362289
