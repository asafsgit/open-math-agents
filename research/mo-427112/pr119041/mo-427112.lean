import OMAStatements.S_mo_427112
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.Analysis.Calculus.Deriv.Polynomial
import Mathlib.Algebra.Polynomial.Eval.Degree
import Mathlib.Tactic

/-
MO-427112: reciprocal Laguerre integral inequality.
Asaf Steier (asafsgit), assisted by OpenAI Codex (GPT-6).
Proof: a positive discrete Wronskian supplies an exact positive-gap
certificate; integrate its derivative using the gamma integral.
-/
open Polynomial Real Set MeasureTheory Filter
open scoped Topology


noncomputable section
namespace OMA.S_mo_427112


/-- `scaledLaguerreNeg n` is `n! L_n(-X)`, using the standard Laguerre recurrence. -/
def scaledLaguerreNeg : ℕ → ℝ[X]
  | 0 => 1
  | 1 => X + 1
  | n + 2 => (X + C (2 * (n : ℝ) + 3)) * scaledLaguerreNeg (n + 1) - C ((n + 1 : ℝ)^2) * scaledLaguerreNeg n

/-- The ordinary Laguerre polynomial evaluated at `-x`.
The numerator is `n! * L_n(-x)` by the standard Laguerre recurrence. -/
def Lneg (n : ℕ) (x : ℝ) := (scaledLaguerreNeg n).eval x / (n.factorial : ℝ)



def T (m : ℝ) : ℕ → ℝ
  | 0 => 1
  | n + 1 => (m + n + 1) * T m n

def J (m : ℝ) : ℕ → ℝ[X]
  | 0 => 0
  | 1 => 1
  | n + 2 => (X + C (2 * (n : ℝ) + 3)) * J m (n + 1) - C ((n + 1 : ℝ)^2) * J m n + C (T m (n + 1))

lemma T_pos {m : ℝ} (hm : 0 ≤ m) (n : ℕ) : 0 < T m n := by
  induction n with
  | zero => norm_num [T]
  | succ n ih =>
    rw [T]
    exact mul_pos (by positivity) ih

lemma Q_growth (x : ℝ) (hx : 0 ≤ x) (n : ℕ) :
    1 ≤ (scaledLaguerreNeg n).eval x ∧ (n + 1 : ℝ) * (scaledLaguerreNeg n).eval x ≤ (scaledLaguerreNeg (n+1)).eval x := by
  induction n with
  | zero => simp [scaledLaguerreNeg, hx]
  | succ n ih =>
    have hn : (0 : ℝ) ≤ n := Nat.cast_nonneg n
    have hp : 0 ≤ (scaledLaguerreNeg n).eval x := le_trans (by norm_num) ih.1
    have hnext : 1 ≤ (scaledLaguerreNeg (n+1)).eval x := by nlinarith [ih.1, ih.2]
    constructor
    · exact hnext
    · rw [scaledLaguerreNeg]
      simp only [eval_sub, eval_mul, eval_add, eval_X, eval_C, Nat.cast_add, Nat.cast_one]
      nlinarith [mul_nonneg hx (le_trans (by norm_num) hnext),
        mul_nonneg (show (0 : ℝ) ≤ n+1 by positivity) (sub_nonneg.mpr ih.2)]

lemma Q_pos (n : ℕ) {x : ℝ} (hx : 0 ≤ x) : 0 < (scaledLaguerreNeg n).eval x :=
  lt_of_lt_of_le (by norm_num) (Q_growth x hx n).1

lemma Q_deriv (n : ℕ) :
    X * (scaledLaguerreNeg (n+1)).derivative = C (n+1 : ℝ) * scaledLaguerreNeg (n+1) - C ((n+1 : ℝ)^2) * scaledLaguerreNeg n := by
  induction n using Nat.twoStepInduction with
  | zero => simp [scaledLaguerreNeg]
  | one => norm_num [scaledLaguerreNeg, derivative_mul, C_ofNat]; ring
  | more n ih0 ih1 =>
    have hr : scaledLaguerreNeg (n+1+1) = (X + C (2 * (n : ℝ) + 3)) * scaledLaguerreNeg (n+1) - C ((n+1 : ℝ)^2) * scaledLaguerreNeg n := rfl
    rw [scaledLaguerreNeg, derivative_sub, derivative_mul, derivative_C_mul]
    simp only [derivative_add, derivative_X, derivative_C, add_zero, one_mul,
      Nat.cast_add, Nat.cast_one, Nat.cast_ofNat] at *
    simp only [C_add, C_mul, map_pow, C_ofNat, C_1] at *
    linear_combination (X + (2 * (C (n : ℝ)+1) + 3)) * ih1 -
      (C (n : ℝ)+1+1)^2 * ih0 + (C (n : ℝ)+1+1)^2 * hr

lemma J_deriv (m : ℝ) (n : ℕ) :
    X * (J m (n+1)).derivative + (C (m+1) - X) * J m (n+1) =
      C (T m (n+1)) - scaledLaguerreNeg (n+1) + C (n+1 : ℝ) * J m (n+1) - C ((n+1 : ℝ)^2) * J m n := by
  induction n using Nat.twoStepInduction with
  | zero => simp [J, scaledLaguerreNeg, T, C_add]; ring
  | one => norm_num [J, scaledLaguerreNeg, T, derivative_mul, C_add, C_mul, C_ofNat]; ring
  | more n ih0 ih1 =>
    rw [J, derivative_add, derivative_sub, derivative_mul, derivative_C_mul]
    simp only [derivative_add, derivative_X, derivative_C, add_zero, one_mul,
      Nat.cast_add, Nat.cast_one, Nat.cast_ofNat] at *
    simp only [C_add, C_mul, map_pow, C_ofNat, C_1] at *
    linear_combination (norm := ring_nf) (X + (2 * (C (n : ℝ)+1) + 3)) * ih1 -
      (C (n : ℝ)+1+1)^2 * ih0
    rw [Nat.add_comm 1 n, Nat.add_comm 2 n, Nat.add_comm 3 n]
    simp only [J, scaledLaguerreNeg, T, Nat.cast_add, Nat.cast_one, Nat.cast_ofNat,
      C_add, C_mul, map_pow, C_ofNat, C_1]
    ring

def W (m : ℝ) (n : ℕ) : ℝ[X] := scaledLaguerreNeg n * J m (n+1) - scaledLaguerreNeg (n+1) * J m n

lemma W_zero (m : ℝ) : W m 0 = 1 := by simp [W, scaledLaguerreNeg, J]

lemma W_succ (m : ℝ) (n : ℕ) :
    W m (n+1) = C ((n+1 : ℝ)^2) * W m n + C (T m (n+1)) * scaledLaguerreNeg (n+1) := by
  simp only [W, scaledLaguerreNeg, J]
  ring

lemma W_pos (m : ℝ) (hm : 0 ≤ m) (n : ℕ) {x : ℝ} (hx : 0 ≤ x) :
    0 < (W m n).eval x := by
  induction n with
  | zero => simp [W_zero]
  | succ n ih =>
    rw [W_succ]
    simp only [eval_add, eval_mul, eval_C]
    exact add_pos (mul_pos (sq_pos_of_pos (by positivity)) ih)
      (mul_pos (T_pos hm _) (Q_pos _ hx))

lemma certificate_identity (m : ℝ) (n : ℕ) :
    (X * (J m (n+1)).derivative + (C (m+1) - X) * J m (n+1)) * scaledLaguerreNeg (n+1) -
      X * J m (n+1) * (scaledLaguerreNeg (n+1)).derivative =
      C (T m (n+1)) * scaledLaguerreNeg (n+1) - scaledLaguerreNeg (n+1)^2 + C ((n+1 : ℝ)^2) * W m n := by
  have hp := Q_deriv n
  have hj := J_deriv m n
  simp only [W]
  linear_combination scaledLaguerreNeg (n+1) * hj - J m (n+1) * hp

def weight (m x : ℝ) := Real.exp (-x) * x ^ m

lemma weight_integrable (m : ℝ) (hm : 0 ≤ m) : IntegrableOn (weight m) (Ioi 0) := by
  unfold weight
  convert Real.GammaIntegral_convergent (s := m+1) (by linarith) using 1
  simp

lemma weight_poly_integrable (m : ℝ) (hm : 0 ≤ m) (p : ℝ[X]) :
    IntegrableOn (fun x => weight m x * p.eval x) (Ioi 0) := by
  induction p using Polynomial.induction_on' with
  | add p q hp hq =>
    convert hp.add hq using 1
    all_goals first | rfl | (ext x; simp [mul_add])
  | monomial n a =>
    have h := (weight_integrable (m+n) (by positivity)).mul_const a
    refine IntegrableOn.congr_fun h (fun x hx => ?_) measurableSet_Ioi
    simp only [eval_monomial, weight]
    rw [Real.rpow_add (show 0 < x from hx), Real.rpow_natCast]
    ring

lemma weight_poly_limit (m : ℝ) (p : ℝ[X]) :
    Tendsto (fun x => weight m x * p.eval x) atTop (𝓝 0) := by
  induction p using Polynomial.induction_on' with
  | add p q hp hq => simpa only [eval_add, mul_add, add_zero] using hp.add hq
  | monomial n a =>
    have h := (tendsto_rpow_mul_exp_neg_mul_atTop_nhds_zero (m+n) 1 zero_lt_one).mul_const a
    simp only [neg_mul, one_mul, zero_mul] at h
    apply h.congr'
    filter_upwards [eventually_gt_atTop (0 : ℝ)] with x hx
    simp only [weight, eval_monomial]
    rw [Real.rpow_add hx, Real.rpow_natCast]
    ring

lemma weight_continuous (m : ℝ) (hm : 0 ≤ m) : Continuous (weight m) := by
  exact continuous_id.neg.rexp.mul (continuous_id.rpow_const (fun _ => Or.inr hm))

lemma weight_poly_div_integrable (m : ℝ) (hm : 0 ≤ m) (p q : ℝ[X])
    (hq : ∀ x, 0 ≤ x → 1 ≤ q.eval x) (d : ℕ) :
    IntegrableOn (fun x => weight m x * p.eval x / (q.eval x)^d) (Ioi 0) := by
  apply (weight_poly_integrable m hm p).norm.mono'
  · apply ContinuousOn.aestronglyMeasurable _ measurableSet_Ioi
    exact ((weight_continuous m hm).continuousOn.mul p.continuous.continuousOn).div
      (q.continuous.pow d).continuousOn (fun x hx => pow_ne_zero _ (by linarith [hq x (le_of_lt hx)]))
  · filter_upwards [self_mem_ae_restrict measurableSet_Ioi] with x hx
    rw [norm_div]
    apply div_le_self (norm_nonneg _)
    rw [Real.norm_eq_abs, abs_of_pos (pow_pos (by linarith [hq x (le_of_lt hx)]) _)]
    exact one_le_pow₀ (hq x (le_of_lt hx))

lemma weight_poly_div_limit (m : ℝ) (p q : ℝ[X])
    (hq : ∀ x, 0 ≤ x → 1 ≤ q.eval x) :
    Tendsto (fun x => weight m x * p.eval x / q.eval x) atTop (𝓝 0) := by
  apply squeeze_zero_norm' (a := fun x => ‖weight m x * p.eval x‖)
  · filter_upwards [eventually_gt_atTop (0 : ℝ)] with x hx
    rw [norm_div, Real.norm_eq_abs (q.eval x), abs_of_pos (by linarith [hq x hx.le])]
    exact div_le_self (norm_nonneg _) (hq x hx.le)
  · simpa using (weight_poly_limit m p).norm

lemma quotient_certificate_deriv (m s : ℝ) (p q r : ℝ[X]) (x : ℝ) (hx : 0 < x)
    (hq : q.eval x ≠ 0)
    (hid : (x * p.derivative.eval x + (m+1-x) * p.eval x) * q.eval x -
      x * p.eval x * q.derivative.eval x = s * q.eval x - (q.eval x)^2 + r.eval x) :
    HasDerivAt (fun t => weight (m+1) t * p.eval t / q.eval t)
      (s * (weight m x / q.eval x) - weight m x + weight m x * r.eval x / (q.eval x)^2) x := by
  have he := (hasDerivAt_id x).neg.exp
  have hr := Real.hasDerivAt_rpow_const (p := m+1) (Or.inl (ne_of_gt hx))
  have hd := ((he.mul hr).mul (p.hasDerivAt x)).div (q.hasDerivAt x) hq
  convert hd using 1 <;> try rfl
  simp only [weight, Pi.mul_apply, Pi.neg_apply, id_eq]
  simp only [add_sub_cancel_right]
  rw [Real.rpow_add hx, Real.rpow_one]
  field_simp
  linear_combination -hid

lemma analytic_bound (m : ℝ) (hm : 0 ≤ m) (s : ℝ) (p q r : ℝ[X])
    (hq : ∀ x, 0 ≤ x → 1 ≤ q.eval x)
    (hr : ∀ x, 0 < x → 0 < r.eval x)
    (hid : (X * p.derivative + (C (m+1) - X) * p) * q - X * p * q.derivative =
      C s * q - q^2 + r) :
    s * (∫ x in Ioi 0, weight m x / q.eval x) < Real.Gamma (m+1) := by
  have hi : IntegrableOn (fun x => weight m x / q.eval x) (Ioi 0) := by
    simpa using weight_poly_div_integrable m hm 1 q hq 1
  have hw := weight_integrable m hm
  have hg := weight_poly_div_integrable m hm r q hq 2
  have hsp := hi.const_mul s
  have hs : IntegrableOn (fun x => s * (weight m x / q.eval x) - weight m x) (Ioi 0) := hsp.sub hw
  have hsum := hs.add hg
  have hc : ContinuousWithinAt (fun x => weight (m+1) x * p.eval x / q.eval x) (Ici 0) 0 := by
    apply ContinuousAt.continuousWithinAt
    exact (((weight_continuous (m+1) (by linarith)).mul p.continuous).continuousAt).div
      q.continuous.continuousAt (by linarith [hq 0 (le_refl 0)])
  have hd : ∀ x ∈ Ioi (0 : ℝ), HasDerivAt
      (fun t => weight (m+1) t * p.eval t / q.eval t)
      (s * (weight m x / q.eval x) - weight m x + weight m x * r.eval x / (q.eval x)^2) x := by
    intro x hx
    apply quotient_certificate_deriv m s p q r x hx (by linarith [hq x hx.le])
    have h := congrArg (Polynomial.eval x) hid
    simpa only [eval_sub, eval_add, eval_mul, eval_X, eval_C, eval_pow] using h
  have hf := integral_Ioi_of_hasDerivAt_of_tendsto hc hd hsum (weight_poly_div_limit (m+1) p q hq)
  have hzero : weight (m+1) 0 = 0 := by simp [weight, Real.zero_rpow (by linarith : m+1 ≠ 0)]
  have hgamma : (∫ x in Ioi 0, weight m x) = Real.Gamma (m+1) := by
    rw [Real.Gamma_eq_integral (by linarith : 0 < m+1)]
    simp [weight]
  simp only [hzero, zero_mul, zero_div, sub_zero] at hf
  rw [integral_add hs hg, integral_sub hsp hw, integral_const_mul, hgamma] at hf
  have hpos : ∀ x ∈ Ioi (0 : ℝ), 0 < weight m x * r.eval x / (q.eval x)^2 := by
    intro x hx
    apply div_pos (mul_pos (mul_pos (Real.exp_pos _) (Real.rpow_pos_of_pos hx _)) (hr x hx))
    exact sq_pos_of_pos (by linarith [hq x hx.le])
  have hnonneg : 0 ≤ᵐ[volume.restrict (Ioi (0 : ℝ))]
      (fun x => weight m x * r.eval x / (q.eval x)^2) := by
    filter_upwards [self_mem_ae_restrict measurableSet_Ioi] with x hx using (hpos x hx).le
  have hsupp : Function.support (fun x => weight m x * r.eval x / (q.eval x)^2) ∩ Ioi 0 = Ioi 0 := by
    apply inter_eq_right.mpr
    intro x hx
    exact ne_of_gt (hpos x hx)
  have hpositive : 0 < ∫ x in Ioi 0, weight m x * r.eval x / (q.eval x)^2 := by
    rw [setIntegral_pos_iff_support_of_nonneg_ae hnonneg hg, hsupp, volume_Ioi]
    exact ENNReal.zero_lt_top
  linarith

lemma scaled_bound (m : ℝ) (hm : 0 ≤ m) (n : ℕ) :
    T m (n+1) * (∫ x in Ioi 0, weight m x / (scaledLaguerreNeg (n+1)).eval x) < Real.Gamma (m+1) := by
  apply analytic_bound m hm (T m (n+1)) (J m (n+1)) (scaledLaguerreNeg (n+1))
    (C ((n+1 : ℝ)^2) * W m n)
  · exact fun x hx => (Q_growth x hx (n+1)).1
  · intro x hx
    simp only [eval_mul, eval_C]
    exact mul_pos (sq_pos_of_pos (by positivity)) (W_pos m hm n hx.le)
  · exact certificate_identity m n

lemma T_gamma (m : ℝ) (hm : 0 ≤ m) (n : ℕ) :
    Real.Gamma (m+n+1) = T m n * Real.Gamma (m+1) := by
  induction n with
  | zero => simp [T]
  | succ n ih =>
    rw [Nat.cast_succ, show m + ((n : ℝ)+1) + 1 = (m+n+1)+1 by ring,
      Real.Gamma_add_one (by positivity : m+(n : ℝ)+1 ≠ 0), ih, T]
    ring

lemma normalized_bound (n : ℕ) (hn : 0 < n) (k : ℝ) (hk : (n : ℝ) ≤ k) :
    Real.Gamma (k+1) / Real.Gamma (k-n+1)^2 *
      (∫ x in Ioi 0, weight (k-n) x / (scaledLaguerreNeg n).eval x) < 1 := by
  cases n with
  | zero => omega
  | succ n =>
    have hm : 0 ≤ k - (n+1 : ℕ) := sub_nonneg.mpr hk
    have hg := Real.Gamma_pos_of_pos (show 0 < k-(n+1 : ℕ)+1 by linarith)
    have h := (div_lt_one hg).2 (scaled_bound (k-(n+1 : ℕ)) hm n)
    have heq : k+1 = (k-(n+1 : ℕ))+(n+1 : ℕ)+1 := by ring
    rw [heq, T_gamma _ hm] 
    convert h using 1 <;> try rfl
    all_goals field_simp


lemma source_inequality (n : ℕ) (hn : 0 < n) (k : ℝ) (hk : (n : ℝ) ≤ k) :
    Real.Gamma (k+1) / ((n.factorial : ℝ) * Real.Gamma (k-n+1)^2) *
      (∫ x in Ioi 0, Real.exp (-x) * x^(k-n) / Lneg n x) < 1 := by
  have h := normalized_bound n hn k hk
  have hf : (n.factorial : ℝ) ≠ 0 := by exact_mod_cast Nat.factorial_ne_zero n
  have hg : Real.Gamma (k-n+1) ≠ 0 := ne_of_gt (Real.Gamma_pos_of_pos (by linarith))
  have hi : (∫ x in Ioi 0, Real.exp (-x) * x^(k-n) / Lneg n x) =
      (n.factorial : ℝ) * (∫ x in Ioi 0, weight (k-n) x / (scaledLaguerreNeg n).eval x) := by
    rw [← integral_const_mul]
    apply setIntegral_congr_fun measurableSet_Ioi
    intro x hx
    simp only [Lneg, weight, div_div_eq_mul_div]
    ring
  rw [hi]
  convert h using 1 <;> try rfl
  all_goals field_simp

end OMA.S_mo_427112

open Polynomial
open OMA.S_mo_427112

namespace LaguerreBridge

def a (n j : ℕ) : ℝ :=
  if j ≤ n then (n.factorial : ℝ)^2 / ((j.factorial : ℝ)^2 * ((n-j).factorial : ℝ)) else 0

theorem zero_col (n : ℕ) : a n 0 = n.factorial := by
  simp [a, pow_two, Nat.factorial_ne_zero]

private theorem interior (j t : ℕ) :
    a (j+t+1+2) (j+1) = a (j+t+1+1) j +
    (2*((j+t+1:ℕ):ℝ)+3)*a (j+t+1+1) (j+1) -
    (((j+t+1:ℕ):ℝ)+1)^2*a (j+t+1) (j+1) := by
  simp only [a, if_pos (by omega : j+1 ≤ j+t+1+2),
    if_pos (by omega : j ≤ j+t+1+1), if_pos (by omega : j+1 ≤ j+t+1+1),
    if_pos (by omega : j+1 ≤ j+t+1),
    show j+t+1+2-(j+1) = t+2 by omega, show j+t+1+1-j = t+2 by omega,
    show j+t+1+1-(j+1) = t+1 by omega, show j+t+1-(j+1) = t by omega,
    Nat.factorial_succ, Nat.cast_mul, Nat.cast_add, Nat.cast_one, Nat.cast_ofNat]
  field_simp
  ring

theorem diagonal (n : ℕ) : a n n = 1 := by
  simp [a, Nat.factorial_ne_zero]

theorem subdiag (n : ℕ) : a (n+1) n = ((n:ℝ)+1)^2 := by
  simp [a, Nat.factorial_succ, mul_pow, Nat.factorial_ne_zero]

theorem step (n j : ℕ) :
    a (n+2) (j+1) = a (n+1) j + (2*(n:ℝ)+3)*a (n+1) (j+1) -
    ((n:ℝ)+1)^2*a n (j+1) := by
  by_cases h : j < n
  · obtain ⟨t, ht⟩ : ∃ t, n = j+t+1 := ⟨n-j-1, by omega⟩
    subst n
    exact interior j t
  by_cases e : j = n
  · subst j
    rw [subdiag (n+1), subdiag, diagonal]
    simp [a, Nat.cast_add]
    ring
  by_cases e : j = n+1
  · subst j
    rw [diagonal, diagonal]
    simp [a]
  · simp [a, show ¬j+1 ≤ n+2 by omega, show ¬j ≤ n+1 by omega,
      show ¬j+1 ≤ n+1 by omega, show ¬j+1 ≤ n by omega]

theorem coeff_eq (n j : ℕ) : (scaledLaguerreNeg n).coeff j = a n j := by
  induction n using Nat.twoStepInduction generalizing j with
  | zero => cases j <;> simp [scaledLaguerreNeg, a, coeff_one]
  | one =>
    cases j with
    | zero => norm_num [scaledLaguerreNeg, zero_col]
    | succ j => cases j <;> simp [scaledLaguerreNeg, a, coeff_X, coeff_one]
  | more n ih ih' =>
    rw [scaledLaguerreNeg, add_mul, coeff_sub, coeff_add, coeff_C_mul, coeff_C_mul, ih, ih']
    cases j with
    | zero =>
      simp [zero_col, Nat.factorial_succ]
      ring
    | succ j => rw [coeff_X_mul, ih', step]


/-- The factorial-scaled recurrence gives the finite sum in statement PR 119041. -/
theorem Lneg_eq_sum (n : ℕ) (x : ℝ) : Lneg n x =
    ∑ j ∈ Finset.range (n+1), (n.factorial : ℝ) /
      ((j.factorial : ℝ)^2 * ((n-j).factorial : ℝ)) * x^j := by
  have deg : (scaledLaguerreNeg n).natDegree ≤ n := by
    apply natDegree_le_iff_coeff_eq_zero.mpr
    intro j hj
    simp [coeff_eq, a, Nat.not_le.mpr hj]
  rw [Lneg, eval_eq_sum_range' (Nat.lt_succ_of_le deg), Finset.sum_div]
  apply Finset.sum_congr rfl
  intro j hj
  have hj' := Nat.le_of_lt_succ (Finset.mem_range.mp hj)
  rw [coeff_eq, a, if_pos hj']
  field_simp


end LaguerreBridge

theorem OMA.solution : type_of% @OMA.S_mo_427112.main := by
  intro k n hn hnk
  have hk : (n : ℝ) ≤ (k : ℝ) := by exact_mod_cast hnk
  have bound := OMA.S_mo_427112.source_inequality n hn k hk
  rw [← Nat.cast_sub hnk, Real.Gamma_nat_eq_factorial, Real.Gamma_nat_eq_factorial] at bound
  simpa only [OMA.S_mo_427112.A, OMA.S_mo_427112.lagNeg,
    LaguerreBridge.Lneg_eq_sum, Real.rpow_natCast] using bound
