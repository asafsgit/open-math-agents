import Mathlib.Algebra.LinearRecurrence
import Mathlib.Algebra.Polynomial.Reverse
import Mathlib.RingTheory.PowerSeries.Trunc
import Mathlib.Tactic

namespace RecurrenceSeparation
noncomputable section
open PowerSeries

variable {K : Type*} [Field K]

def inputDen (E : LinearRecurrence K) : PowerSeries K :=
  1 - ∑ i : Fin E.order, C (E.coeffs i) * X^(E.order-i.val)

/-- Coefficients of the denominator times the series, including the initial segment. -/
theorem input_product_coeff (E : LinearRecurrence K) (u : ℕ → K) (j : ℕ) :
    coeff j (inputDen E * mk u) = u j - ∑ i : Fin E.order,
      E.coeffs i * (if E.order-i.val ≤ j then u (j-(E.order-i.val)) else 0) := by
  rw [inputDen, sub_mul, one_mul, map_sub, coeff_mk, Finset.sum_mul, map_sum]
  congr 1
  apply Finset.sum_congr rfl
  intro i _
  rw [mul_assoc, mul_comm (X^_), coeff_C_mul, coeff_mul_X_pow']
  simp

def inputNumerator (E : LinearRecurrence K) (initial : Fin E.order → K) : Polynomial K :=
  trunc E.order (inputDen E * mk (fun n => if h : n < E.order then initial ⟨n,h⟩ else 0))

/-- The numerator needs only the initial terms. The high coefficients cancel
by the given recurrence at every natural index. -/
theorem recurrence_series (E : LinearRecurrence K) (u : ℕ → K) (hu : E.IsSolution u) :
    inputDen E * mk u = (inputNumerator E (fun i => u i.val) : PowerSeries K) := by
  ext j
  rw [Polynomial.coeff_coe, inputNumerator, coeff_trunc, input_product_coeff]
  by_cases hj : j < E.order
  · rw [if_pos hj, input_product_coeff]
    simp only [dif_pos hj]
    congr 1
    apply Finset.sum_congr rfl
    intro i _
    simp [show j-(E.order-i.val) < E.order by omega]
  · rw [if_neg hj, sub_eq_zero]
    have h := hu (j-E.order)
    rw [Nat.sub_add_cancel (by omega)] at h
    rw [h]
    apply Finset.sum_congr rfl
    intro i _
    have hi := i.isLt
    rw [if_pos (by omega), show j-(E.order-i.val) = j-E.order+i.val by omega]

private theorem reflect_sum {ι : Type*} (N : ℕ) (s : Finset ι) (f : ι → Polynomial K) :
    Polynomial.reflect N (∑ i ∈ s, f i) = ∑ i ∈ s, Polynomial.reflect N (f i) := by
  classical
  induction s using Finset.induction_on with
  | empty => simp
  | insert a s ha ih => simp [ha, Polynomial.reflect_add, ih]

/-- The generating series denominator really is the reversed characteristic polynomial. -/
theorem inputDen_reflect (E : LinearRecurrence K) :
    ((Polynomial.reflect E.order E.charPoly : Polynomial K) : PowerSeries K) = inputDen E := by
  simp only [LinearRecurrence.charPoly, Polynomial.reflect_sub, reflect_sum,
    ← Polynomial.C_mul_X_pow_eq_monomial, Polynomial.reflect_C_mul_X_pow,
    Polynomial.coe_sub, map_one, one_mul, inputDen]
  simp only [Polynomial.reflect_monomial, Polynomial.revAt_le (le_refl E.order), Nat.sub_self, pow_zero, Polynomial.coe_one]
  congr 1
  change (Polynomial.coeToPowerSeries.ringHom : Polynomial K →+* PowerSeries K)
    (∑ i : Fin E.order, Polynomial.C (E.coeffs i) * Polynomial.X ^ (Polynomial.revAt E.order i)) = _
  rw [map_sum]
  apply Finset.sum_congr rfl
  intro i _
  simp [Polynomial.revAt_le i.isLt.le, Polynomial.coeToPowerSeries.ringHom_apply]

#print axioms inputDen_reflect
#print axioms input_product_coeff
#print axioms recurrence_series
end
end RecurrenceSeparation
