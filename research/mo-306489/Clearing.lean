import Mathlib.RingTheory.PowerSeries.Basic
import Mathlib.Tactic

namespace RecurrenceSeparation

/-- Multiplication of formal series gives the triangular coefficient system. -/
theorem quotient_equations {K : Type*} [Field K] (H Q G : PowerSeries K)
    (prod : Q * H = G) (j : ℕ) :
    PowerSeries.coeff 0 H * PowerSeries.coeff j Q = PowerSeries.coeff j G -
      ∑ i ∈ Finset.range j, PowerSeries.coeff (j-i) H * PowerSeries.coeff i Q := by
  rw [← prod, PowerSeries.coeff_mul, Finset.Nat.sum_antidiagonal_eq_sum_range_succ_mk,
    Finset.sum_range_succ]
  simp [mul_comm]

#print axioms quotient_equations

/-- Coefficient clearing for a quotient of two Taylor series, with the
positive-index convolution written in reverse order. -/
theorem clear_coeff {K : Type*} [Field K] (h g q z : ℕ → K)
    (quotient : ∀ j, h 0 * q j =
      g j - ∑ i ∈ Finset.range j, h (j-i) * q i)
    (cleared : ∀ j, z j = h 0 ^ j * g j -
      ∑ i ∈ Finset.range j, h (j-i) * h 0 ^ (j-i-1) * z i) (j : ℕ) :
    z j = h 0 ^ (j+1) * q j := by
  induction j using Nat.strong_induction_on with
  | h j ih =>
    rw [cleared, pow_succ, mul_assoc, quotient, mul_sub, Finset.mul_sum]
    congr 1
    apply Finset.sum_congr rfl
    intro i hi
    have hij := Finset.mem_range.mp hi
    rw [ih i hij]
    calc
      _ = h (j-i) * (h 0 ^ (j-i-1) * h 0 ^ (i+1)) * q i := by ring
      _ = _ := by rw [← pow_add, show j-i-1+(i+1) = j by omega]; ring

#print axioms clear_coeff
/-- Uniform bound on the cleared coefficients through the prescribed order. -/
theorem bound_coeff (r : ℕ) (T : ℝ) (hT : 1 ≤ T) (h g z : ℕ → ℂ)
    (hh : ∀ i, ‖h i‖ ≤ T) (hg : ∀ i, ‖g i‖ ≤ T)
    (cleared : ∀ j, z j = h 0 ^ j * g j -
      ∑ i ∈ Finset.range j, h (j-i) * h 0 ^ (j-i-1) * z i)
    (j : ℕ) (hj : j ≤ r) : ‖z j‖ ≤ (((r:ℝ)+1)*T)^(j+1) := by
  let S := ((r:ℝ)+1)*T
  have hT0 : 0 ≤ T := by linarith
  have hTS : T ≤ S := by dsimp [S]; nlinarith [mul_nonneg (Nat.cast_nonneg (α := ℝ) r) hT0]
  change ‖z j‖ ≤ S^(j+1)
  induction j using Nat.strong_induction_on with
  | h j ih =>
    rw [cleared]
    have first : ‖h 0 ^ j * g j‖ ≤ T*S^j := by
      rw [norm_mul, norm_pow, mul_comm T]
      gcongr
      · exact (hh 0).trans hTS
      · exact hg j
    have term (i : ℕ) (hi : i ∈ Finset.range j) :
        ‖h (j-i) * h 0 ^ (j-i-1) * z i‖ ≤ T*S^j := by
      have hij := Finset.mem_range.mp hi
      rw [norm_mul, norm_mul, norm_pow]
      calc
        _ ≤ T*S^(j-i-1)*S^(i+1) := by
          gcongr
          · exact hh _
          · exact (hh 0).trans hTS
          · exact ih i hij (by omega)
        _ = _ := by rw [mul_assoc, ← pow_add, show j-i-1+(i+1)=j by omega]
    calc
      _ ≤ _ := norm_sub_le _ _
      _ ≤ T*S^j + ∑ _i ∈ Finset.range j, T*S^j :=
        add_le_add first ((norm_sum_le _ _).trans (Finset.sum_le_sum term))
      _ = ((j:ℝ)+1)*(T*S^j) := by simp; ring
      _ ≤ ((r:ℝ)+1)*(T*S^j) := by gcongr
      _ = S^(j+1) := by rw [pow_succ]; dsimp [S]; ring

#print axioms bound_coeff
end RecurrenceSeparation
