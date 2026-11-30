import OMAStatements.S_mo_321392
import Mathlib.Algebra.Polynomial.Degree.Units
import Mathlib.Data.Nat.Prime.Basic
import Mathlib.Data.Finset.Card
import Mathlib.Tactic.NormNum.Prime
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Algebra.Polynomial.Eval.Defs
import Mathlib.Tactic.ComputeDegree

noncomputable section
open Polynomial
namespace MO321392Full

def f : Polynomial ℤ := X * (C 3 * X + C 7)
lemma eval_f (x : ℤ) : f.eval x = x*(3*x+7) := by simp [f]
lemma deg_linear : (C (3:ℤ)*X+C 7).natDegree = 1 := by
  compute_degree <;> norm_num
lemma deg_f : f.natDegree = 2 := by
  unfold f
  compute_degree <;> norm_num
lemma primitive : ∀ c : ℤ, (∀ i : ℕ, c ∣ f.coeff i) → c ∣ 1 := by
  intro c h
  have h1 := h 1
  have h2 := h 2
  norm_num [f, coeff_mul_X, mul_add, coeff_X] at h1 h2
  obtain ⟨a, ha⟩ := h1
  obtain ⟨b, hb⟩ := h2
  refine ⟨a-2*b, ?_⟩
  nlinarith
lemma reducible : ¬ Irreducible f := by
  intro h
  rcases h.isUnit_or_isUnit rfl with h | h
  · have := natDegree_eq_zero_of_isUnit h
    simp at this
  · have := natDegree_eq_zero_of_isUnit h
    rw [deg_linear] at this
    contradiction


lemma fixed_two (x : ℤ) : 2 ∣ f.eval x := by
  rw [eval_f]
  apply Int.dvd_of_emod_eq_zero
  rcases Int.emod_two_eq_zero_or_one x with h | h <;>
    simp [Int.mul_emod, Int.add_emod, h]
lemma greatest_fixed (d : ℤ) (h : ∀ x : ℤ, d ∣ f.eval x) : d ∣ 2 := by
  have h1 := h 1
  have h2 := h 2
  norm_num [eval_f] at h1 h2
  obtain ⟨a, ha⟩ := h1
  obtain ⟨b, hb⟩ := h2
  refine ⟨2*b-5*a, ?_⟩
  nlinarith
lemma many : OMA.S_mo_321392.ManyPrimes f 2 := by
  refine ⟨{-3,1,2}, ?_, ?_⟩
  · norm_num [deg_f]
  · intro x hx
    simp only [Finset.mem_insert, Finset.mem_singleton] at hx
    rcases hx with rfl | rfl | rfl
    · exact ⟨3, by norm_num, by norm_num [eval_f]⟩
    · exact ⟨5, by norm_num, by norm_num [eval_f]⟩
    · exact ⟨13, by norm_num, by norm_num [eval_f]⟩
end MO321392Full

theorem OMA.disproof : ¬ (type_of% @OMA.S_mo_321392.main) := by
  intro h
  have hi := h MO321392Full.f (by rw [MO321392Full.deg_f]; norm_num)
    MO321392Full.primitive 2
    ⟨by norm_num, MO321392Full.fixed_two, MO321392Full.greatest_fixed⟩
  exact MO321392Full.reducible (hi.mpr (Or.inl MO321392Full.many))
