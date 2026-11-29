import Mathlib.Analysis.SpecialFunctions.Pow.Deriv
import Mathlib.MeasureTheory.Integral.Bochner.Basic
import Mathlib.Tactic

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

#print axioms deriv_g
#print axioms deriv_g1
#print axioms curvature_bound

open MeasureTheory

theorem integral_curvature_bound {α : Type*} [MeasurableSpace α]
    (μ : Measure α) (u : α → ℝ)
    (hu : ∀ᵐ y ∂μ, (u y)^2 < 1 / 9)
    (hg : Integrable (fun y => g (u y)) μ)
    (hg2 : Integrable (fun y => g2 (u y)) μ) :
    9 * (∫ y, g (u y) ∂μ) ≤ ∫ y, g2 (u y) ∂μ := by
  rw [← integral_const_mul]
  exact integral_mono_ae (hg.const_mul 9) hg2 (hu.mono fun y hy => curvature_bound hy)

#print axioms integral_curvature_bound
end MO362289
