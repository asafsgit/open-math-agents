import OMAStatements.S_mo_353659
import Mathlib.Tactic
import Mathlib.Algebra.MvPolynomial.Funext
-- Asaf Steier (asafsgit), assisted by OpenAI Codex.
open Finset MvPolynomial
open OMA.S_mo_353659
noncomputable section
private def term (r : ℚ) (i j : ℕ) : MvPolynomial (Fin 2) ℚ :=
  C r * X 0 ^ i * X 1 ^ j
set_option maxRecDepth 10000 in
set_option maxHeartbeats 1000000 in
lemma mo353659_poly : J 2 - Jsub 2 0 =
  term (59049 / 7840) 12 0 +
  term (-177147 / 1568) 11 1 +
  term (-373977 / 39200) 11 0 +
  term (3365793 / 4480) 10 2 +
  term (4389309 / 39200) 10 1 +
  term (6561 / 280) 10 0 +
  term (-9152595 / 3136) 9 3 +
  term (-17340723 / 31360) 9 2 +
  term (-702027 / 2800) 9 1 +
  term (-6561 / 200) 9 0 +
  term (184410027 / 25088) 8 4 +
  term (59049 / 40) 8 3 +
  term (12931731 / 11200) 8 2 +
  term (373977 / 1400) 8 1 +
  term (220887 / 5600) 8 0 +
  term (-45172485 / 3584) 7 5 +
  term (-281722779 / 125440) 7 4 +
  term (-8483373 / 2800) 7 3 +
  term (-1397493 / 1600) 7 2 +
  term (-194643 / 800) 7 1 +
  term (-180063 / 5600) 7 0 +
  term (1510532469 / 100352) 6 6 +
  term (221847093 / 125440) 6 5 +
  term (56942919 / 11200) 6 4 +
  term (16356573 / 11200) 6 3 +
  term (2652831 / 4480) 6 2 +
  term (720981 / 5600) 6 1 +
  term (2187 / 160) 6 0 +
  term (-45172485 / 3584) 5 7 +
  term (-108000621 / 501760) 5 6 +
  term (-260583237 / 44800) 5 5 +
  term (-28599399 / 22400) 5 4 +
  term (-8623341 / 11200) 5 3 +
  term (-4621131 / 22400) 5 2 +
  term (-2187 / 112) 5 1 +
  term (19683 / 1120) 5 0 +
  term (184410027 / 25088) 4 8 +
  term (-223854759 / 250880) 4 7 +
  term (836862111 / 179200) 4 6 +
  term (18285507 / 44800) 4 5 +
  term (14195817 / 22400) 4 4 +
  term (2426841 / 11200) 4 3 +
  term (37179 / 2240) 4 2 +
  term (-6561 / 280) 4 1 +
  term (1377 / 80) 4 0 +
  term (-9152595 / 3136) 3 9 +
  term (53793639 / 62720) 3 8 +
  term (-58123899 / 22400) 3 7 +
  term (9467523 / 35840) 3 6 +
  term (-4096251 / 11200) 3 5 +
  term (-3892131 / 22400) 3 4 +
  term (28431 / 1120) 3 3 +
  term (19683 / 448) 3 2 +
  term (-81 / 20) 3 1 +
  term (1377 / 80) 3 0 +
  term (3365793 / 4480) 2 10 +
  term (-11672019 / 31360) 2 9 +
  term (3011499 / 3200) 2 8 +
  term (-28323837 / 89600) 2 7 +
  term (7612947 / 44800) 2 6 +
  term (102789 / 800) 2 5 +
  term (-2187 / 40) 2 4 +
  term (-59049 / 1120) 2 3 +
  term (-243 / 16) 2 2 +
  term (-729 / 40) 2 1 +
  term (27 / 4) 2 0 +
  term (-177147 / 1568) 1 11 +
  term (12774267 / 156800) 1 10 +
  term (-1108809 / 5600) 1 9 +
  term (5334093 / 44800) 1 8 +
  term (-94041 / 1600) 1 7 +
  term (-2807379 / 44800) 1 6 +
  term (67797 / 1120) 1 5 +
  term (72171 / 1120) 1 4 +
  term (405 / 8) 1 3 +
  term (3159 / 80) 1 2 +
  term (27 / 2) 1 1 +
  term (27 / 4) 1 0 +
  term (59049 / 7840) 0 12 +
  term (-570807 / 78400) 0 11 +
  term (203391 / 11200) 0 10 +
  term (-72171 / 4480) 0 9 +
  term (15309 / 1600) 0 8 +
  term (38637 / 3200) 0 7 +
  term (-124659 / 4480) 0 6 +
  term (-19683 / 560) 0 5 +
  term (-2997 / 80) 0 4 +
  term (-1377 / 40) 0 3 +
  term (-189 / 8) 0 2 +
  term (-27 / 2) 0 1 +
  term (-9 / 2) 0 0 := by
  apply MvPolynomial.funext
  intro v
  norm_num [eval_add, eval_mul, eval_pow, map_sub, term, J, Jsub, factor, Fin.prod_univ_two, height, linearForm,
    Fin.sum_univ_two, sum_range_succ]
  ring

set_option maxRecDepth 10000 in
set_option maxHeartbeats 300000 in
lemma op2 (p : MvPolynomial (Fin 2) ℚ) :
 constantCoeff (operatorD 2 p) =
 48 * coeff (Finsupp.single 0 4 + Finsupp.single 1 2) p +
 72 * coeff (Finsupp.single 0 3 + Finsupp.single 1 3) p +
 48 * coeff (Finsupp.single 0 2 + Finsupp.single 1 4) p := by
 norm_num [operatorD, List.finRange_succ, directional, Fin.sum_univ_two,
   constantCoeff_eq, coeff_pderiv, coeff_add]
 have h0 : Finsupp.single (1 : Fin 2) (1 : ℕ) + Finsupp.single (1 : Fin 2) (1 : ℕ) + Finsupp.single (0 : Fin 2) (1 : ℕ) + Finsupp.single (0 : Fin 2) (1 : ℕ) + Finsupp.single (0 : Fin 2) (1 : ℕ) + Finsupp.single (0 : Fin 2) (1 : ℕ) = Finsupp.single 0 4 + Finsupp.single 1 2 := by
  ext i
  fin_cases i <;> norm_num
 have h1 : Finsupp.single (1 : Fin 2) (1 : ℕ) + Finsupp.single (1 : Fin 2) (1 : ℕ) + Finsupp.single (0 : Fin 2) (1 : ℕ) + Finsupp.single (1 : Fin 2) (1 : ℕ) + Finsupp.single (0 : Fin 2) (1 : ℕ) + Finsupp.single (0 : Fin 2) (1 : ℕ) = Finsupp.single 0 3 + Finsupp.single 1 3 := by
  ext i
  fin_cases i <;> norm_num
 have h2 : Finsupp.single (1 : Fin 2) (1 : ℕ) + Finsupp.single (1 : Fin 2) (1 : ℕ) + Finsupp.single (1 : Fin 2) (1 : ℕ) + Finsupp.single (0 : Fin 2) (1 : ℕ) + Finsupp.single (0 : Fin 2) (1 : ℕ) + Finsupp.single (0 : Fin 2) (1 : ℕ) = Finsupp.single 0 3 + Finsupp.single 1 3 := by
  ext i
  fin_cases i <;> norm_num
 have h3 : Finsupp.single (1 : Fin 2) (1 : ℕ) + Finsupp.single (1 : Fin 2) (1 : ℕ) + Finsupp.single (1 : Fin 2) (1 : ℕ) + Finsupp.single (1 : Fin 2) (1 : ℕ) + Finsupp.single (0 : Fin 2) (1 : ℕ) + Finsupp.single (0 : Fin 2) (1 : ℕ) = Finsupp.single 0 2 + Finsupp.single 1 4 := by
  ext i
  fin_cases i <;> norm_num
 rw [h0, h1, h2, h3]
 ring

private lemma term_eq (r : ℚ) (i j : ℕ) : term r i j =
    monomial (Finsupp.single 0 i + Finsupp.single 1 j) r := by
  rw [term, C_mul_X_pow_eq_monomial, X_pow_eq_monomial, monomial_mul, mul_one]

set_option maxRecDepth 10000 in
set_option maxHeartbeats 500000 in
lemma mo353659_zero : constantCoeff (operatorD 2 (J 2 - Jsub 2 0)) = 0 := by
  rw [op2, mo353659_poly]
  simp only [term_eq, coeff_add]
  norm_num [coeff_monomial, Finsupp.ext_iff, Fin.forall_fin_two]

theorem OMA.disproof : ¬ (type_of% @OMA.S_mo_353659.main) := by
  intro h
  have hz := h 2 (by decide) 0
  rw [mo353659_zero] at hz
  exact lt_irrefl 0 hz
