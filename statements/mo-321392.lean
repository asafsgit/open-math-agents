import Mathlib.Algebra.Polynomial.Degree.Units
import Mathlib.Algebra.Polynomial.Eval.Defs
import Mathlib.Data.Nat.Prime.Basic
import Mathlib.Data.Finset.Card
/-
Source: https://mathoverflow.net/questions/321392
Asaf Steier (asafsgit), assisted by OpenAI Codex (GPT-6).
Coprime coefficients use the common-divisor property. The greatest fixed divisor
is positive and divisible by every common divisor of the integer values.
More than degree-many prime-producing integral arguments is expressed by a
finite set, without assuming all prime-producing inputs form a finite set.
Positive prime values are required for f/d or -f/d separately.
-/
namespace OMA.S_mo_321392
def Primitive (f : Polynomial ℤ) : Prop :=
  ∀ c : ℤ, (∀ i : ℕ, c ∣ f.coeff i) → c ∣ 1
def FixedDivisor (f : Polynomial ℤ) (d : ℤ) : Prop :=
  0 < d ∧ (∀ x : ℤ, d ∣ f.eval x) ∧
    ∀ c : ℤ, (∀ x : ℤ, c ∣ f.eval x) → c ∣ d
def ManyPrimes (f : Polynomial ℤ) (d : ℤ) : Prop :=
  ∃ s : Finset ℤ, f.natDegree < s.card ∧
    ∀ x ∈ s, ∃ p : ℕ, p.Prime ∧ f.eval x = d * (p : ℤ)
theorem main : ∀ f : Polynomial ℤ, 0 < f.natDegree → Primitive f →
    ∀ d : ℤ, FixedDivisor f d →
    (Irreducible f ↔ ManyPrimes f d ∨ ManyPrimes (-f) d) := by
  sorry
end OMA.S_mo_321392
