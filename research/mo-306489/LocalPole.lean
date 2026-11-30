import Clearing
import Mathlib.Algebra.Polynomial.Taylor
import Mathlib.RingTheory.PowerSeries.Inverse

namespace RecurrenceSeparation
open Polynomial
noncomputable section
variable {K : Type*} [Field K]

/-- Evaluating an integer Hasse derivative gives the coefficient after translation. -/
theorem jet_eval (p : Polynomial ℤ) (a : K) (j : ℕ) :
    (hasseDeriv j p).eval₂ (Int.castRingHom K) a =
      (taylor a (p.map (Int.castRingHom K))).coeff j := by
  rw [taylor_coeff, ← eval_map]
  congr 1
  ext i
  simp [hasseDeriv_coeff]

def tailSeries (p : Polynomial ℤ) (a : K) (m : ℕ) : PowerSeries K :=
  PowerSeries.mk fun j => (hasseDeriv (m+j) p).eval₂ (Int.castRingHom K) a

theorem tail_factor (p : Polynomial ℤ) (a : K) (m : ℕ)
    (vanish : ∀ j < m, (hasseDeriv j p).eval₂ (Int.castRingHom K) a = 0) :
    tailSeries p a m * (PowerSeries.X : PowerSeries K) ^ m =
      ((taylor a (p.map (Int.castRingHom K)) : Polynomial K) : PowerSeries K) := by
  ext j
  rw [PowerSeries.coeff_mul_X_pow', Polynomial.coeff_coe, ← jet_eval]
  by_cases hj : m ≤ j
  · simp [hj, tailSeries, Nat.add_sub_of_le hj]
  · simp [hj, vanish j (by omega)]

/-- The integer numerator recurrence with division delayed until evaluation. -/
def jetNum (f b : Polynomial ℤ) (m j : ℕ) : Polynomial ℤ :=
  (hasseDeriv m f)^j * hasseDeriv j b -
    ∑ i ∈ (Finset.range j).attach,
      hasseDeriv (m+(j-i.val)) f * (hasseDeriv m f)^(j-i.val-1) * jetNum f b m i.val
termination_by j
decreasing_by exact Finset.mem_range.mp i.property

def localQuotient (f b : Polynomial ℤ) (a : K) (m : ℕ) : PowerSeries K :=
  tailSeries b a 0 * (tailSeries f a m)⁻¹

theorem jetNum_at_root (f b : Polynomial ℤ) (a : K) (m j : ℕ)
    (unit : (hasseDeriv m f).eval₂ (Int.castRingHom K) a ≠ 0) :
    (jetNum f b m j).eval₂ (Int.castRingHom K) a =
      ((hasseDeriv m f).eval₂ (Int.castRingHom K) a)^(j+1) *
        PowerSeries.coeff j (localQuotient f b a m) := by
  let e := eval₂RingHom (Int.castRingHom K) a
  let H := tailSeries f a m
  let G := tailSeries b a 0
  let Q := localQuotient f b a m
  have hc : PowerSeries.constantCoeff H ≠ 0 := by
    simpa [H, ← PowerSeries.coeff_zero_eq_constantCoeff_apply, tailSeries] using unit
  have prod : Q * H = G := by
    change (G * H⁻¹) * H = G
    rw [mul_assoc, PowerSeries.inv_mul_cancel _ hc, mul_one]
  have eqn := quotient_equations H Q G prod
  apply clear_coeff (fun i => e (hasseDeriv (m+i) f)) (fun i => e (hasseDeriv i b))
    (fun i => PowerSeries.coeff i Q) (fun i => e (jetNum f b m i)) _ _ j
  · simpa [H, G, tailSeries, e] using eqn
  · intro k
    rw [jetNum]
    simp [map_sub, map_sum, map_mul, map_pow]
    exact Finset.sum_attach _ (fun i => e (hasseDeriv (m+(k-i)) f) * e (hasseDeriv m f)^(k-i-1) * e (jetNum f b m i))

#print axioms jet_eval
#print axioms tail_factor
#print axioms jetNum_at_root
end
end RecurrenceSeparation
