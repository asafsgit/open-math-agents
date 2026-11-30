import Certificate
import Separation
import Mathlib.RingTheory.PowerSeries.WellKnown

namespace RecurrenceSeparation
noncomputable section
open NumberField Polynomial

theorem pole_bound {K : Type*} [Field K] [NumberField K] (f b : Polynomial ℤ)
    (a : 𝓞 K) (σ : K →+* ℂ) (d v : ℕ) (R : ℝ) (hR : house (a : K) ≤ R)
    (ha : (a : K) ≠ 0) (hh : (hasseDeriv (d+1) f).eval₂ (Int.castRingHom K) (a : K) ≠ 0)
    (hc : (polePolynomial f b (a : K) d).coeff v ≠ 0) :
    1 ≤ ‖σ ((polePolynomial f b (a : K) d).coeff v)‖ *
      (weight (certificateDen f d) R * weight (certificateNum f b d v) R ^ (Module.finrank ℚ K - 1)) := by
  rw [polePolynomial_coeff] at hc ⊢
  have hd : (certificateDen f d).eval₂ (Int.castRingHom K) (a : K) ≠ 0 := by
    simp [certificateDen, eval₂_pow, ha, hh, Nat.factorial_ne_zero]
  have he := certificate_spec f b (a : K) d v ha hh
  have hn := he ▸ mul_ne_zero hd hc
  have h := eval_quotient_bound (certificateNum f b d v) (certificateDen f d) a σ R hR hn hd
  rwa [← he, mul_div_cancel_left₀ _ hd] at h

open PowerSeries
variable {K : Type*} [Field K] [CharZero K]

/-- The contribution of 1/(x-a)^(k+1) to the ordinary generating series. -/
def poleSeries (a : K) (k : ℕ) : PowerSeries K :=
  rescale a (invOneSubPow K (k+1)).val * PowerSeries.X^k

theorem poleSeries_coeff (a : K) (ha : a ≠ 0) (k n : ℕ) :
    coeff n (poleSeries a k) = a^n * (n.choose k : K) / a^k := by
  rw [poleSeries, PowerSeries.coeff_mul_X_pow']
  by_cases h : k ≤ n
  · simp only [if_pos h, coeff_rescale, invOneSubPow_val_succ_eq_mk_add_choose, coeff_mk,
      Nat.add_sub_of_le h]
    rw [show a^n = a^(n-k)*a^k by rw [← pow_add, Nat.sub_add_cancel h]]
    field_simp
  · simp [h, Nat.choose_eq_zero_of_lt (by omega : n<k)]

omit [CharZero K] in
theorem poleSeries_den (a : K) (k : ℕ) :
    poleSeries a k * (1 - PowerSeries.C a * PowerSeries.X)^(k+1) = PowerSeries.X^k := by
  have h := congrArg (rescale a) (invOneSubPow K (k+1)).val_inv
  change rescale a ((invOneSubPow K (k+1)).val * (1 - PowerSeries.X)^(k+1)) = _ at h
  simp only [map_mul, map_pow, map_sub, map_one, rescale_X] at h
  rw [poleSeries, mul_right_comm, h, one_mul]

theorem poleSeries_polynomial (f b : Polynomial ℤ) (a : K) (ha : a ≠ 0) (d n : ℕ) :
    coeff n (∑ j ∈ Finset.range (d+1), PowerSeries.C (coeff j (localQuotient f b a (d+1))) *
        poleSeries a (d-j)) = a^n * (polePolynomial f b a d).eval (n : K) := by
  rw [polePolynomial_eval, Finset.mul_sum, map_sum]
  apply Finset.sum_congr rfl
  intro i _
  rw [PowerSeries.coeff_C_mul, poleSeries_coeff _ ha]
  ring

#print axioms pole_bound
#print axioms poleSeries_coeff
#print axioms poleSeries_den
#print axioms poleSeries_polynomial
end
end RecurrenceSeparation
