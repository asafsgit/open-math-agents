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
end MO321392Full
