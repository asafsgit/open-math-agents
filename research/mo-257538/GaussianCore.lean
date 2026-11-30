import Mathlib.Analysis.SpecialFunctions.Exp
import Mathlib.Tactic

/- Research support for MO-257538. This is not a complete source-statement proof. -/
namespace MO257538
noncomputable section
open Real

def monomial (p q : ℕ) (x y : ℝ) : ℝ :=
  exp (-((p : ℝ)^2 / q)) * (2*x)^p * (2*y)^q

def curve (t : ℝ) : ℝ × ℝ := (exp (2*t)/2, exp (-(t^2))/2)

def bump (q r t : ℝ) : ℝ := exp (-q*(t-r)^2)

theorem monomial_on_curve (p q : ℕ) (t : ℝ) :
    monomial p q (curve t).1 (curve t).2 =
      exp (-((p : ℝ)^2 / q) + 2*p*t - q*t^2) := by
  unfold monomial curve
  dsimp
  simp only [mul_div_cancel₀ _ (by norm_num : (2:ℝ) ≠ 0)]
  rw [← exp_nat_mul, ← exp_nat_mul, ← exp_add, ← exp_add]
  congr 1
  ring

theorem monomial_eq_bump (p q : ℕ) (hq : q ≠ 0) (t : ℝ) :
    monomial p q (curve t).1 (curve t).2 = bump q ((p:ℝ)/q) t := by
  rw [monomial_on_curve]
  unfold bump
  congr 1
  have hq' : (q : ℝ) ≠ 0 := by exact_mod_cast hq
  field_simp
  ring

theorem bump_peak (q r : ℝ) : bump q r r = 1 := by simp [bump]

theorem bump_pos (q r t : ℝ) : 0 < bump q r t := exp_pos _

theorem bump_le_one (q r t : ℝ) (hq : 0 ≤ q) : bump q r t ≤ 1 := by
  apply exp_le_one_iff.mpr
  nlinarith [sq_nonneg (t-r)]

theorem bump_tail (q r t d : ℝ) (hq : 0 ≤ q) (hd : 0 ≤ d)
    (h : d ≤ |t-r|) : bump q r t ≤ exp (-q*d^2) := by
  apply exp_le_exp.mpr
  have hs : d^2 ≤ (t-r)^2 := by
    nlinarith [sq_abs (t-r), abs_nonneg (t-r)]
  nlinarith

theorem center_identity (n : ℕ) :
    (((8:ℕ)^n : ℕ) : ℝ) / (((16:ℕ)^n : ℕ) : ℝ) = (1/2:ℝ)^n := by
  push_cast
  rw [← div_pow]
  norm_num

theorem normalization_identity (n : ℕ) :
    ((((8:ℕ)^n : ℕ) : ℝ)^2) / (((16:ℕ)^n : ℕ) : ℝ) = (4:ℝ)^n := by
  push_cast
  rw [← pow_mul, Nat.mul_comm n 2, pow_mul, ← div_pow]
  norm_num

theorem sparse_monomial_identity (n : ℕ) (t : ℝ) :
    exp (-(4:ℝ)^n) * (2*(curve t).1)^(8^n) * (2*(curve t).2)^(16^n) =
      exp (-(16:ℝ)^n * (t-(1/2:ℝ)^n)^2) := by
  have h := monomial_eq_bump (8^n) (16^n) (by positivity) t
  dsimp only [monomial, bump] at h
  rw [normalization_identity, center_identity] at h
  simpa only [Nat.cast_pow, Nat.cast_ofNat] using h

def peakTerm (n : ℕ) (t : ℝ) : ℝ := bump ((16:ℝ)^n) ((1/2:ℝ)^n) t

theorem nat_le_power (a : ℝ) (ha : 2 ≤ a) (n : ℕ) : (n:ℝ) ≤ a^n := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [pow_succ, Nat.cast_add, Nat.cast_one]
    have hp : 1 ≤ a^n := one_le_pow₀ (by linarith)
    nlinarith

theorem peakTerm_zero (n : ℕ) : peakTerm n 0 = exp (-(4:ℝ)^n) := by
  unfold peakTerm bump
  congr 1
  have h : (16:ℝ)^n * ((1/2:ℝ)^n)^2 = (4:ℝ)^n := by
    rw [← pow_mul, Nat.mul_comm n 2, pow_mul, ← mul_pow]
    norm_num
  nlinarith

theorem summable_peakTerm_zero : Summable (fun n => peakTerm n 0) := by
  simp_rw [peakTerm_zero]
  simpa using summable_exp_nat_mul_of_ge (c := -1) (by norm_num)
    (nat_le_power 4 (by norm_num))

theorem centers_tendsto : Filter.Tendsto (fun n : ℕ => (1/2:ℝ)^n)
    Filter.atTop (nhds 0) :=
  tendsto_pow_atTop_nhds_zero_of_lt_one (by norm_num) (by norm_num)

theorem summable_peakTerm (t : ℝ) : Summable (fun n => peakTerm n t) := by
  by_cases ht : t = 0
  · subst t; exact summable_peakTerm_zero
  have hp : 0 < |t| / 2 := by positivity
  have he : ∀ᶠ n : ℕ in Filter.atTop, (1/2:ℝ)^n < |t|/2 :=
    centers_tendsto.eventually (gt_mem_nhds hp)
  have hs := summable_exp_nat_mul_of_ge (c := -(|t|/2)^2)
    (by nlinarith) (nat_le_power 16 (by norm_num))
  apply hs.of_norm_bounded_eventually_nat
  filter_upwards [he] with n hn
  rw [Real.norm_eq_abs, abs_of_pos (show 0 < peakTerm n t from bump_pos _ _ _)]
  have hd : |t|/2 ≤ |t-(1/2:ℝ)^n| := by
    have h := abs_sub_abs_le_abs_sub t ((1/2:ℝ)^n)
    rw [abs_of_nonneg (by positivity : 0 ≤ (1/2:ℝ)^n)] at h
    linarith
  simpa [peakTerm, bump, mul_comm] using
    bump_tail ((16:ℝ)^n) ((1/2:ℝ)^n) t (|t|/2) (by positivity) hp.le hd

def series (t : ℝ) : ℝ := ∑' n : ℕ, peakTerm (n+2) t

theorem summable_shifted (t : ℝ) : Summable (fun n => peakTerm (n+2) t) :=
  (summable_nat_add_iff 2).mpr (summable_peakTerm t)

theorem zero_term_bound (n : ℕ) : peakTerm n 0 ≤ (1/2:ℝ)^n := by
  rw [peakTerm_zero]
  have he : exp (-1:ℝ) ≤ 1/2 := by
    rw [exp_neg, inv_eq_one_div]
    apply (div_le_div_iff₀ (exp_pos _) (by norm_num : (0:ℝ) < 2)).mpr
    have h := add_one_le_exp (1:ℝ)
    norm_num at h ⊢
    linarith
  calc
    exp (-(4:ℝ)^n) ≤ exp (-(n:ℝ)) := exp_le_exp.mpr (by
      have := nat_le_power 4 (by norm_num) n; linarith)
    _ = exp (-1:ℝ)^n := by rw [← exp_nat_mul]; congr 1; ring
    _ ≤ _ := pow_le_pow_left₀ (exp_pos _).le he n

theorem series_zero_le : series 0 ≤ 1/2 := by
  have hg : Summable (fun n : ℕ => (1/2:ℝ)^(n+2)) :=
    (summable_nat_add_iff 2).mpr (summable_geometric_of_lt_one (by norm_num) (by norm_num))
  have h := Summable.tsum_le_tsum (fun n => zero_term_bound (n+2)) (summable_shifted 0) hg
  have he : (∑' n : ℕ, (1/2:ℝ)^(n+2)) = 1/2 := by
    simp_rw [pow_add]
    rw [tsum_mul_right, tsum_geometric_two]
    norm_num
  exact he ▸ h

theorem series_peak_ge (n : ℕ) : 1 ≤ series ((1/2:ℝ)^(n+2)) := by
  have h := (summable_shifted ((1/2:ℝ)^(n+2))).le_tsum n
    (fun i _ => (bump_pos _ _ _).le)
  simpa [peakTerm, bump, series] using h

theorem series_not_continuous : ¬ ContinuousAt series 0 := by
  intro hc
  have ht : Filter.Tendsto (fun n : ℕ => (1/2:ℝ)^(n+2)) Filter.atTop (nhds 0) := by
    simpa only [Function.comp_def] using centers_tendsto.comp (Filter.tendsto_add_atTop_nat 2)
  have hlim := hc.tendsto.comp ht
  have hh : 1 ≤ series 0 := ge_of_tendsto hlim (Filter.Eventually.of_forall series_peak_ge)
  have := series_zero_le
  linarith

def nearPeak (n : ℕ) (t : ℝ) : Prop :=
  |t - (1/2:ℝ)^(n+2)| < (1/2:ℝ)^(n+2)/4

theorem nearPeak_unique {n m : ℕ} {t : ℝ}
    (hn : nearPeak n t) (hm : nearPeak m t) : n = m := by
  suffices h : ∀ n m : ℕ, n < m → nearPeak n t → nearPeak m t → False by
    rcases lt_trichotomy n m with hnm | hnm | hnm
    · exact False.elim (h n m hnm hn hm)
    · exact hnm
    · exact False.elim (h m n hnm hm hn)
  intro n m hnm hn hm
  have hpow : (1/2:ℝ)^(m+2) ≤ (1/2:ℝ)^(n+2) / 2 := by
    have h := pow_le_pow_of_le_one (by norm_num : (0:ℝ) ≤ 1/2)
      (by norm_num : (1/2:ℝ) ≤ 1) (show n+2+1 ≤ m+2 by omega)
    simpa [pow_succ, div_eq_mul_inv] using h
  have hp : 0 < (1/2:ℝ)^(n+2) := by positivity
  obtain ⟨hn1,hn2⟩ := abs_lt.mp hn
  obtain ⟨hm1,hm2⟩ := abs_lt.mp hm
  linarith

#print axioms nearPeak_unique
#print axioms summable_shifted
#print axioms zero_term_bound
#print axioms series_zero_le
#print axioms series_peak_ge
#print axioms series_not_continuous
#print axioms nat_le_power
#print axioms peakTerm_zero
#print axioms summable_peakTerm_zero
#print axioms centers_tendsto
#print axioms summable_peakTerm
#print axioms center_identity
#print axioms normalization_identity
#print axioms sparse_monomial_identity
#print axioms monomial_on_curve
#print axioms monomial_eq_bump
#print axioms bump_peak
#print axioms bump_pos
#print axioms bump_le_one
#print axioms bump_tail
end
end MO257538
