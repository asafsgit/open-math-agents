import LocalPole
namespace RecurrenceSeparation
open Polynomial
noncomputable section
variable {K : Type*} [Field K]

private theorem translate_linear (a : K) :
    taylor a (X - C a) = X := by simp [taylor_X, taylor_C]

theorem tail_from_factor (f : Polynomial ℤ) (a : K) (m : ℕ) (h : Polynomial K)
    (fac : f.map (Int.castRingHom K) = (X-C a)^m*h) :
    tailSeries f a m = (taylor a h : Polynomial K) := by
  ext j
  simp only [tailSeries, PowerSeries.coeff_mk, Polynomial.coeff_coe, jet_eval, fac,
    taylor_mul, taylor_pow, translate_linear]
  rw [Nat.add_comm, coeff_X_pow_mul]

/-- A representative of the local partial-fraction numerator determines all
coefficients of the principal part. Terms divisible by (X-a)^m drop out. -/
theorem isolate_jet (f b : Polynomial ℤ) (a : K) (m j : ℕ) (hj : j < m)
    (h p s : Polynomial K)
    (fac : f.map (Int.castRingHom K) = (X-C a)^m*h)
    (unit : h.eval a ≠ 0)
    (num : b.map (Int.castRingHom K) = h*p + (X-C a)^m*s) :
    PowerSeries.coeff j (localQuotient f b a m) = (taylor a p).coeff j := by
  let H : PowerSeries K := taylor a h
  let P : PowerSeries K := taylor a p
  let S : PowerSeries K := taylor a s
  have hu : PowerSeries.constantCoeff H ≠ 0 := by
    simpa [H, ← PowerSeries.coeff_zero_eq_constantCoeff_apply, taylor_coeff_zero] using unit
  have hg : tailSeries b a 0 = H*P + PowerSeries.X^m*S := by
    have e := tail_from_factor b a 0 (b.map (Int.castRingHom K)) (by simp)
    rw [e, num]
    simp [H, P, S, taylor_mul, taylor_pow, translate_linear]
  have eq : localQuotient f b a m = P + (S*H⁻¹)*PowerSeries.X^m := by
    rw [localQuotient, hg, tail_from_factor _ _ _ _ fac]
    change (H*P + PowerSeries.X^m*S)*H⁻¹ = _
    rw [add_mul, mul_right_comm H P, PowerSeries.mul_inv_cancel _ hu, one_mul]
    ring
  rw [eq, map_add, PowerSeries.coeff_mul_X_pow', if_neg (by omega), add_zero]
  exact Polynomial.coeff_coe _ _

#print axioms tail_from_factor
#print axioms isolate_jet
end
end RecurrenceSeparation
