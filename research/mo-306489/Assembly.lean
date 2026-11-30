import Isolation
import Mathlib.Algebra.Polynomial.PartialFractions
import Mathlib.Algebra.Polynomial.RingDivision
namespace RecurrenceSeparation
open Polynomial
noncomputable section
variable {K : Type*} [Field K] [DecidableEq K]

/-- Proper partial fractions with no residual polynomial term. -/
theorem proper_decomposition (s : Finset K) (m : K → ℕ) (B : Polynomial K)
    (proper : B.degree < (∏ a ∈ s, (X-C a)^m a).degree) :
    ∃ r : K → Polynomial K, (∀ a ∈ s, (r a).degree < ((X-C a)^m a).degree) ∧
      B = ∑ a ∈ s, r a * ∏ z ∈ s.erase a, (X-C z)^m z := by
  let g (a : K) := (X-C a)^m a
  have mon (a : K) : (g a).Monic := (monic_X_sub_C a).pow _
  have cop : Set.Pairwise (s : Set K) (fun a z => IsCoprime (g a) (g z)) := by
    intro a _ z _ haz
    exact (isCoprime_X_sub_C_of_isUnit_sub (sub_ne_zero.mpr haz).isUnit).pow
  obtain ⟨q,r,hr,eq⟩ := eq_quo_mul_prod_add_sum_rem_mul_prod B (fun a _ => mon a) cop
  refine ⟨r,hr,?_⟩
  let F := ∏ a ∈ s, g a
  let S := ∑ a ∈ s, r a * ∏ z ∈ s.erase a, g z
  change B = S
  have less : S.degree < F.degree := by
    refine (degree_sum_le _ _).trans_lt ((Finset.sup_lt_iff ?_).2 ?_)
    · exact bot_lt_iff_ne_bot.mpr (degree_ne_bot.mpr (monic_prod_of_monic _ _ (fun a _ => mon a)).ne_zero)
    · intro i hi
      change _ < (∏ a ∈ s, g a).degree
      rw [← Finset.mul_prod_erase s g hi, degree_mul, degree_mul]
      exact (WithBot.add_lt_add_iff_right (degree_ne_bot.mpr
        (monic_prod_of_monic _ _ (fun a _ => mon a)).ne_zero)).mpr (hr i hi)
  apply sub_eq_zero.mp
  apply eq_zero_of_dvd_of_degree_lt (p := F)
  · use q
    change B = q*F+S at eq
    rw [eq]
    ring
  · exact (degree_sub_le _ _).trans_lt (max_lt proper less)

/-- Every numerator in the proper decomposition recovers the local quotient
at its root, to the full multiplicity of that root. -/
theorem all_local_jets (s : Finset K) (m : K → ℕ) (f b : Polynomial ℤ)
    (fac : f.map (Int.castRingHom K) = ∏ z ∈ s, (X-C z)^m z)
    (proper : (b.map (Int.castRingHom K)).degree < (f.map (Int.castRingHom K)).degree) :
    ∃ r : K → Polynomial K,
      b.map (Int.castRingHom K) = ∑ a ∈ s, r a * ∏ z ∈ s.erase a, (X-C z)^m z ∧
      (∀ a ∈ s, (r a).degree < ((X-C a)^m a).degree) ∧
      ∀ a ∈ s, ∀ j < m a,
        PowerSeries.coeff j (localQuotient f b a (m a)) = (taylor a (r a)).coeff j := by
  rw [fac] at proper
  obtain ⟨r,hr,eq⟩ := proper_decomposition s m _ proper
  refine ⟨r,eq,hr,?_⟩
  intro a ha j hj
  let g (z : K) := (X-C z)^m z
  let h (z : K) := ∏ u ∈ s.erase z, g u
  have dv : g a ∣ ∑ z ∈ s.erase a, r z*h z := by
    apply Finset.dvd_sum
    intro z hz
    apply dvd_mul_of_dvd_right
    exact Finset.dvd_prod_of_mem g (Finset.mem_erase.mpr ⟨(Finset.ne_of_mem_erase hz).symm,ha⟩)
  obtain ⟨v,hv⟩ := dv
  apply isolate_jet f b a (m a) j hj (h a) (r a) v
  · exact fac.trans (Finset.mul_prod_erase s g ha).symm
  · simp only [h,g,eval_prod,eval_pow,eval_sub,eval_X,eval_C]
    apply Finset.prod_ne_zero_iff.mpr
    intro z hz
    exact pow_ne_zero _ (sub_ne_zero.mpr (Finset.ne_of_mem_erase hz).symm)
  · change b.map _ = ∑ z ∈ s, r z*h z at eq
    rw [← Finset.sum_erase_add _ _ ha, hv] at eq
    exact eq.trans (by ring)

/-- Reassemble the original numerator using precisely the computed local
coefficients. No partial-fraction representation is assumed as an input. -/
theorem reconstruct_numerator (s : Finset K) (m : K → ℕ) (f b : Polynomial ℤ)
    (fac : f.map (Int.castRingHom K) = ∏ z ∈ s, (X-C z)^m z)
    (proper : (b.map (Int.castRingHom K)).degree < (f.map (Int.castRingHom K)).degree) :
    b.map (Int.castRingHom K) = ∑ a ∈ s,
      (∑ j ∈ Finset.range (m a),
        C (PowerSeries.coeff j (localQuotient f b a (m a))) * (X-C a)^j) *
        ∏ z ∈ s.erase a, (X-C z)^m z := by
  obtain ⟨r, eq, hr, localEq⟩ := all_local_jets s m f b fac proper
  rw [eq]
  apply Finset.sum_congr rfl
  intro a ha
  congr 1
  have lt : (taylor a (r a)).degree < (m a : WithBot ℕ) := by
    simpa [degree_taylor, degree_pow] using hr a ha
  calc
    r a = _ := (sum_taylor_eq (r a) a).symm
    _ = ∑ j : Fin (m a), C ((taylor a (r a)).coeff j.val) * (X-C a)^j.val :=
      (Polynomial.sum_fin (fun j c => C c * (X-C a)^j) (by simp) lt).symm
    _ = _ := by
      rw [Fin.sum_univ_eq_sum_range (fun j => C ((taylor a (r a)).coeff j) * (X-C a)^j)]
      apply Finset.sum_congr rfl
      intro j hj
      rw [localEq a ha j (Finset.mem_range.mp hj)]

#print axioms reconstruct_numerator
#print axioms proper_decomposition
#print axioms all_local_jets
end
end RecurrenceSeparation
