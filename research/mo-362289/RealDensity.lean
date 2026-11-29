import Distribution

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

#print axioms sumPDF_integral
#print axioms q_is_density
#print axioms q_local
#print axioms deriv_q
#print axioms deriv_log_q
#print axioms log_q_second
#print axioms q_curvature_violation
end MO362289
