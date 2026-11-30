import OMAStatements.S_mo_427112
import Mathlib.Algebra.Polynomial.Eval.Degree
import Mathlib.Tactic
open Polynomial
open OMA.S_mo_427112
noncomputable section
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

#print axioms coeff_eq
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

#print axioms Lneg_eq_sum
end LaguerreBridge
