import Std

set_option autoImplicit false

namespace PellDegree

/-- The derivative budget forces exact saturation in a one-quadratic construction. -/
theorem degree_budget {degree a b c d : Nat}
    (positive : 0 < degree)
    (total : a + b + c + d < degree)
    (first : degree ≤ 4 * (a + 1))
    (second : degree ≤ 4 * b)
    (third : degree ≤ 4 * c)
    (fourth : degree ≤ 4 * d) :
    ∃ t, 0 < t ∧ degree = 4*t ∧ a+1 = t ∧ b=t ∧ c=t ∧ d=t := by
  refine ⟨degree/4, ?_⟩
  omega

private theorem numerator_divides {a b n d : Nat}
    (coprime : a.Coprime b)
    (eq : d * (a^4 + 2*a^3*b) = n * (b^4 + 2*a*b^3)) : a ∣ n := by
  have lhs : a ∣ d * (a^4 + 2*a^3*b) := by
    refine ⟨d * (a^3+2*a^2*b), ?_⟩
    simp only [Nat.pow_succ, Nat.pow_zero, Nat.one_mul, Nat.mul_add]
    ac_rfl
  have tail : a ∣ n * (2*a*b^3) := by
    refine ⟨n * (2*b^3), ?_⟩
    ac_rfl
  rw [eq, Nat.mul_add] at lhs
  exact (coprime.pow_right 4).dvd_of_dvd_mul_right ((Nat.dvd_add_iff_left tail).mpr lhs)

private theorem denominator_divides {a b n d : Nat}
    (coprime : a.Coprime b)
    (eq : d * (a^4 + 2*a^3*b) = n * (b^4 + 2*a*b^3)) : b ∣ d := by
  have rhs : b ∣ n * (b^4 + 2*a*b^3) := by
    refine ⟨n * (b^3+2*a*b^2), ?_⟩
    simp only [Nat.pow_succ, Nat.pow_zero, Nat.one_mul, Nat.mul_add]
    ac_rfl
  have tail : b ∣ d * (2*a^3*b) := by
    refine ⟨d * (2*a^3), ?_⟩
    ac_rfl
  rw [← eq, Nat.mul_add] at rhs
  exact (coprime.symm.pow_right 4).dvd_of_dvd_mul_right ((Nat.dvd_add_iff_left tail).mpr rhs)

theorem no_quartic_ratio
    {a b n d : Nat} (pa : 0<a) (pb : 0<b) (coprime : a.Coprime b)
    (ratio : (n=1 ∧ d=2) ∨ (n=1 ∧ d=3) ∨ (n=2 ∧ d=3)) :
    d * (a^4 + 2*a^3*b) ≠ n * (b^4 + 2*a*b^3) := by
  intro eq
  have aa := Nat.le_of_dvd (show 0 < n by omega) (numerator_divides coprime eq)
  have bb := Nat.le_of_dvd (show 0 < d by omega) (denominator_divides coprime eq)
  have finite : ∀ (a : Fin 3) (b : Fin 4) (n : Fin 3) (d : Fin 4),
      0<a.val → 0<b.val → a.val ∣ n.val → b.val ∣ d.val →
      ((n.val=1 ∧ d.val=2) ∨ (n.val=1 ∧ d.val=3) ∨ (n.val=2 ∧ d.val=3)) →
      d.val * (a.val^4 + 2*a.val^3*b.val) ≠ n.val * (b.val^4 + 2*a.val*b.val^3) := by decide
  exact finite ⟨a, by omega⟩ ⟨b, by omega⟩ ⟨n, by omega⟩ ⟨d, by omega⟩
    pa pb (numerator_divides coprime eq) (denominator_divides coprime eq) ratio eq

theorem indecomposable_eight_arithmetic {inner outer : Nat}
    (inner_nontrivial : 1 < inner)
    (degrees : outer * inner = 8)
    (count : inner ≤ 2)
    (exclude_quartic : outer ≠ 4) : False := by
  have eq : inner = 2 := by omega
  rw [eq] at degrees
  exact exclude_quartic (by omega)

#print axioms degree_budget
#print axioms indecomposable_eight_arithmetic
#print axioms no_quartic_ratio

end PellDegree
