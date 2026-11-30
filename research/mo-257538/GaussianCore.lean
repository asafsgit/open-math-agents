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
