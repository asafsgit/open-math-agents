import Std

set_option autoImplicit false

namespace SquarefreeScan

private theorem mul_add_one_le_of_pos {a b : Nat} (ha : 0 < a) (hb : 0 < b) :
    a+b ≤ a*b+1 := by
  obtain ⟨u, rfl⟩ := Nat.exists_eq_succ_of_ne_zero (by omega : a ≠ 0)
  obtain ⟨v, rfl⟩ := Nat.exists_eq_succ_of_ne_zero (by omega : b ≠ 0)
  simp only [Nat.succ_eq_add_one, Nat.add_mul, Nat.mul_add, Nat.one_mul, Nat.mul_one]
  omega

theorem shifted_cofactor {n i s c : Nat} (hn : 10 ≤ n) (hi : i < 4)
    (split : n+i = s*s*c) (hc : 0 < c) :
    c < s*s ↔ c*c < n := by
  constructor
  · intro small
    have hs : 2 ≤ s := by
      apply Classical.byContradiction
      intro h
      have h01 : s=0 ∨ s=1 := by omega
      rcases h01 with h0 | h1
      · simp [h0] at small
      · simp [h1] at small
        omega
    by_cases two : s=2
    · subst s
      have casesC : c=1 ∨ c=2 ∨ c=3 := by omega
      rcases casesC with h | h | h <;> subst c <;> simp at split ⊢ <;> omega
    · let t := s*s-c
      have ht : 0 < t := by dsimp [t]; omega
      have add : c+t = s*s := by dsimp [t]; omega
      have bound := mul_add_one_le_of_pos hc ht
      have s9 := Nat.mul_le_mul (show 3 ≤ s by omega) (show 3 ≤ s by omega)
      have prod : s*s*c = c*c+c*t := by
        rw [← add, Nat.add_mul, Nat.mul_comm t c]
      omega
  · intro small
    have product : c*c < s*s*c := by omega
    exact Nat.lt_of_mul_lt_mul_right product

theorem OEIS_quadruple_square_witnesses (i : Nat) (hi : i < 4) :
    ∃ s c : Nat, 0 < c ∧ 160150258573+i = s*s*c ∧ c*c < 160150258573 := by
  have cases : i=0 ∨ i=1 ∨ i=2 ∨ i=3 := by omega
  rcases cases with h | h | h | h
  · subst i; exact ⟨1669, 57493, by decide⟩
  · subst i; exact ⟨7439, 2894, by decide⟩
  · subst i; exact ⟨915, 191287, by decide⟩
  · subst i; exact ⟨16324, 601, by decide⟩

#print axioms shifted_cofactor
#print axioms OEIS_quadruple_square_witnesses

end SquarefreeScan
