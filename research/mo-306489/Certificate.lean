import LocalPole
import Mathlib.RingTheory.Polynomial.Pochhammer
namespace RecurrenceSeparation
open Polynomial
noncomputable section

/-- Here the root multiplicity is d+1. -/
def certificateDen (f : Polynomial ℤ) (d : ℕ) : Polynomial ℤ :=
  C (d.factorial : ℤ) * X^d * (hasseDeriv (d+1) f)^(d+1)

def certificateNum (f b : Polynomial ℤ) (d v : ℕ) : Polynomial ℤ :=
  ∑ j ∈ Finset.range (d+1),
    let k := d-j
    C (((k+1).ascFactorial j : ℤ) * (descPochhammer ℤ k).coeff v) *
      X^j * (hasseDeriv (d+1) f)^k * jetNum f b (d+1) j

variable {K : Type*} [Field K] [CharZero K]

private theorem cancel_term (a h c q : K) (ha : a ≠ 0) (hh : h ≠ 0) (k j : ℕ) :
    ((k+j).factorial : K) * a^(k+j) * h^(k+j+1) *
      (c * q / ((k.factorial : K) * a^k)) =
    (((k+1).ascFactorial j : K)*c) * a^j * h^k * (h^(j+1)*q) := by
  rw [← Nat.factorial_mul_ascFactorial, Nat.cast_mul, pow_add a, Nat.add_assoc k j 1,
    pow_add h]
  have hf : (k.factorial : K) ≠ 0 := by exact_mod_cast Nat.factorial_ne_zero k
  field_simp [hf]


/-- Coefficient of the binomial-polynomial contribution from one pole. -/
def poleCoefficient (f b : Polynomial ℤ) (a : K) (d v : ℕ) : K :=
  ∑ j ∈ Finset.range (d+1),
    let k := d-j
    (((descPochhammer ℤ k).coeff v : ℤ) : K) * PowerSeries.coeff j (localQuotient f b a (d+1)) /
      ((k.factorial : K) * a^k)

theorem certificate_spec (f b : Polynomial ℤ) (a : K) (d v : ℕ)
    (ha : a ≠ 0) (hh : (hasseDeriv (d+1) f).eval₂ (Int.castRingHom K) a ≠ 0) :
    (certificateDen f d).eval₂ (Int.castRingHom K) a * poleCoefficient f b a d v =
    (certificateNum f b d v).eval₂ (Int.castRingHom K) a := by
  let e := eval₂RingHom (Int.castRingHom K) a
  change e (certificateDen f d) * _ = e (certificateNum f b d v)
  simp only [certificateDen, certificateNum, poleCoefficient, map_sum, map_mul, map_pow,
    Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro j hj
  have hjd := Nat.le_of_lt_succ (Finset.mem_range.mp hj)
  have hk : d-j+j=d := Nat.sub_add_cancel hjd
  have he := cancel_term a (e (hasseDeriv (d+1) f))
    (((descPochhammer ℤ (d-j)).coeff v : ℤ) : K)
    (PowerSeries.coeff j (localQuotient f b a (d+1))) ha hh (d-j) j
  rw [hk] at he
  dsimp [e] at he ⊢
  rw [← jetNum_at_root f b a (d+1) j hh] at he
  simp only [eval₂_C, eval₂_X, Int.coe_castRingHom, Int.cast_natCast]
  exact he

def polePolynomial (f b : Polynomial ℤ) (a : K) (d : ℕ) : Polynomial K :=
  ∑ j ∈ Finset.range (d+1),
    let k := d-j
    C (PowerSeries.coeff j (localQuotient f b a (d+1)) / ((k.factorial : K) * a^k)) *
      (descPochhammer ℤ k).map (Int.castRingHom K)

theorem polePolynomial_coeff (f b : Polynomial ℤ) (a : K) (d v : ℕ) :
    (polePolynomial f b a d).coeff v = poleCoefficient f b a d v := by
  simp only [polePolynomial, poleCoefficient, finsetSum_coeff, coeff_C_mul, coeff_map,
    Int.coe_castRingHom]
  apply Finset.sum_congr rfl
  intro j _
  ring

theorem polePolynomial_eval (f b : Polynomial ℤ) (a : K) (d n : ℕ) :
    (polePolynomial f b a d).eval (n : K) =
    ∑ j ∈ Finset.range (d+1), PowerSeries.coeff j (localQuotient f b a (d+1)) *
      (n.choose (d-j) : K) / a^(d-j) := by
  simp only [polePolynomial, eval_finsetSum, eval_mul, eval_C, descPochhammer_map,
    descPochhammer_eval_eq_descFactorial, Nat.descFactorial_eq_factorial_mul_choose, Nat.cast_mul]
  apply Finset.sum_congr rfl
  intro j _
  have hf : ((d-j).factorial : K) ≠ 0 := by exact_mod_cast Nat.factorial_ne_zero _
  by_cases ha : a^(d-j) = 0
  · simp [ha]
  · field_simp

#print axioms certificate_spec
#print axioms polePolynomial_coeff
#print axioms polePolynomial_eval
end
end RecurrenceSeparation
