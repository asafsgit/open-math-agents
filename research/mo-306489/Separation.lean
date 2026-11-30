import Mathlib.NumberTheory.NumberField.House
import Mathlib.NumberTheory.NumberField.Norm
import Mathlib.Algebra.Polynomial.Eval.Degree
import Mathlib.Tactic

open NumberField
namespace RecurrenceSeparation

variable {K : Type*} [Field K] [NumberField K]

/-- A cleared nonzero coefficient cannot be small in every embedding. -/
theorem one_le_embedding_mul_house (a : 𝓞 K) (ha : (a : K) ≠ 0) (σ : K →+* ℂ) :
    1 ≤ ‖σ (a : K)‖ * house (a : K) ^ (Module.finrank ℚ K - 1) := by
  apply le_trans _ (norm_norm_le_norm_mul_house_pow (a : K) σ)
  have hq : Algebra.norm ℚ (a : K) ≠ 0 := by simpa using ha
  rw [← Algebra.coe_norm_int] at hq ⊢
  have hz : Algebra.norm ℤ a ≠ 0 := by exact_mod_cast hq
  have hi : (1 : ℤ) ≤ |Algebra.norm ℤ a| := by
    have := abs_pos.mpr hz
    omega
  simpa [← Rat.norm_cast_real, Real.norm_eq_abs] using (show (1 : ℝ) ≤ |((Algebra.norm ℤ a : ℤ) : ℝ)| by exact_mod_cast hi)

/-- If a denominator clears the coefficient, house bounds give an explicit lower bound. -/
theorem separated (a : 𝓞 K) (b : K) (σ : K →+* ℂ) (ha : (a : K) ≠ 0)
    (hb : b ≠ 0) (U V : ℝ) (hu : house (a : K) ≤ U) (hv : ‖σ b‖ ≤ V) :
    1 ≤ ‖σ ((a : K) / b)‖ * (V * U ^ (Module.finrank ℚ K - 1)) := by
  have bs : σ b ≠ 0 := fun h => hb (σ.injective (by simpa using h))
  have hn := norm_pos_iff.mpr bs
  rw [map_div₀, norm_div]
  calc
    1 ≤ ‖σ (a : K)‖ * house (a : K) ^ (Module.finrank ℚ K - 1) :=
      one_le_embedding_mul_house a ha σ
    _ = (‖σ (a : K)‖ / ‖σ b‖) * (‖σ b‖ * house (a : K) ^ _) := by field_simp
    _ ≤ _ := by
      have ha0 := norm_embedding_le_house (a : K) σ
      have h0 : 0 ≤ house (a : K) := (norm_nonneg _).trans ha0
      have hV : 0 ≤ V := hn.le.trans hv
      gcongr

#print axioms one_le_embedding_mul_house
#print axioms separated
/-- A bound for evaluation obtained directly from integer coefficients. -/
noncomputable def weight (p : Polynomial ℤ) (R : ℝ) : ℝ :=
  ∑ i ∈ Finset.range (p.natDegree+1), |(p.coeff i : ℝ)| * R^i

theorem eval_house (p : Polynomial ℤ) (a : K) (R : ℝ) (hR : house a ≤ R) :
    house (p.eval₂ (Int.castRingHom K) a) ≤ weight p R := by
  rw [Polynomial.eval₂_eq_sum_range]
  apply (house_sum_le_sum_house _ _).trans
  apply Finset.sum_le_sum
  intro i _
  apply (house_mul_le _ _).trans
  simp only [Int.coe_castRingHom, house_intCast, Int.cast_abs]
  apply mul_le_mul_of_nonneg_left _ (abs_nonneg _)
  exact (house_pow_le _ _).trans (pow_le_pow_left₀ (house_nonneg a) hR _)

/-- Applies to the simple-pole residue B(a)/F'(a), as well as other quotients. -/
theorem eval_quotient_bound (p q : Polynomial ℤ) (a : 𝓞 K) (σ : K →+* ℂ)
    (R : ℝ) (hR : house (a : K) ≤ R)
    (hp : p.eval₂ (Int.castRingHom K) (a : K) ≠ 0)
    (hq : q.eval₂ (Int.castRingHom K) (a : K) ≠ 0) :
    1 ≤ ‖σ (p.eval₂ (Int.castRingHom K) (a : K) / q.eval₂ (Int.castRingHom K) (a : K))‖ *
      (weight q R * weight p R ^ (Module.finrank ℚ K - 1)) := by
  let b := p.eval₂ (Int.castRingHom (𝓞 K)) a
  have hb : (b : K) = p.eval₂ (Int.castRingHom K) (a : K) := by
    change (algebraMap (𝓞 K) K) _ = _
    rw [Polynomial.hom_eval₂]
    rfl
  have hc := separated b (q.eval₂ (Int.castRingHom K) (a : K)) σ
    (by rwa [hb]) hq (weight p R) (weight q R) (by rw [hb]; exact eval_house _ _ _ hR)
    ((norm_embedding_le_house _ _).trans (eval_house _ _ _ hR))
  rwa [hb] at hc

#print axioms eval_house
#print axioms eval_quotient_bound
end RecurrenceSeparation
