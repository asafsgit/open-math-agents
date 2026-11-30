import Mathlib.Data.Int.Basic
import Mathlib.Data.Nat.Prime.Basic
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.NormNum.Prime
import Mathlib.Tactic.Linarith
import Lean.Elab.Tactic.Omega
namespace MO321392

def f (x : ℤ) : ℤ := x * (3*x+7)

theorem fixed_two (x : ℤ) : 2 ∣ f x := by
  apply Int.dvd_of_emod_eq_zero
  have h := Int.emod_two_eq_zero_or_one x
  rcases h with h | h <;> simp [f, Int.mul_emod, Int.add_emod, h]

theorem greatest_fixed (d : ℤ) (h : ∀ x : ℤ, d ∣ f x) : d ∣ 2 := by
  have h1 := h 1
  have h2 := h 2
  norm_num [f] at h1 h2
  obtain ⟨a, ha⟩ := h1
  obtain ⟨b, hb⟩ := h2
  refine ⟨2*b-5*a, ?_⟩
  nlinarith

theorem values : f (-3) / 2 = 3 ∧ f 1 / 2 = 5 ∧ f 2 / 2 = 13 := by norm_num [f]
theorem primes : Nat.Prime 3 ∧ Nat.Prime 5 ∧ Nat.Prime 13 := by norm_num
#print axioms fixed_two
#print axioms greatest_fixed
#print axioms values
#print axioms primes
end MO321392
