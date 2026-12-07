import GreedyPrefix

set_option autoImplicit false

namespace MO481310

/-- Used here only for numbers greater than one. -/
def PrimeDivisors (n : Nat) : Prop := ∀ d, d ∣ n → d = 1 ∨ d = n

private theorem prime_factor {n : Nat} (large : 1 < n) :
    ∃ p, 1 < p ∧ p ∣ n ∧ PrimeDivisors p := by
  classical
  induction n using Nat.strongRecOn with
  | ind n smaller =>
    by_cases prime : PrimeDivisors n
    · exact ⟨n, large, Nat.dvd_refl n, prime⟩
    · simp only [PrimeDivisors, Classical.not_forall, not_or] at prime
      obtain ⟨d, factor, notOne, notWhole⟩ := prime
      have notZero : d ≠ 0 := by
        intro equal
        subst d
        have zero := Nat.zero_dvd.mp factor
        omega
      have ds : 1 < d := by omega
      have dl : d < n := by
        have within := Nat.le_of_dvd (by omega : 0 < n) factor
        omega
      obtain ⟨p, ps, pd, pp⟩ := smaller d dl ds
      exact ⟨p, ps, Nat.dvd_trans pd factor, pp⟩

private theorem composite_small_prime_factor {n cutoff : Nat} (large : 1 < n)
    (below : n < cutoff * cutoff) (composite : ¬ PrimeDivisors n) :
    ∃ p, 1 < p ∧ p < cutoff ∧ p ∣ n ∧ PrimeDivisors p := by
  classical
  simp only [PrimeDivisors, Classical.not_forall, not_or] at composite
  obtain ⟨d, ⟨e, product⟩, notOne, notWhole⟩ := composite
  have dLarge : 1 < d := by
    cases d with
    | zero => simp at product; omega
    | succ d => omega
  have eLarge : 1 < e := by
    cases e with
    | zero => simp at product; omega
    | succ e =>
      cases e with
      | zero => simp at product; omega
      | succ e => omega
  have existsSmall : ∃ q, 1 < q ∧ q < cutoff ∧ q ∣ n := by
    by_cases small : d < cutoff
    · exact ⟨d, dLarge, small, e, product⟩
    · have eSmall : e < cutoff := by
        by_cases hs : e < cutoff
        · exact hs
        · have lower := Nat.mul_le_mul (show cutoff ≤ d by omega) (show cutoff ≤ e by omega)
          omega
      exact ⟨e, eLarge, eSmall, d, by rw [Nat.mul_comm]; exact product⟩
  obtain ⟨q, qLarge, qSmall, qDivides⟩ := existsSmall
  obtain ⟨p, pLarge, pDivides, prime⟩ := prime_factor qLarge
  have bound := Nat.le_of_dvd (by omega : 0 < q) pDivides
  exact ⟨p, pLarge, by omega, Nat.dvd_trans pDivides qDivides, prime⟩

/-- Below the square of a lower bound on the first unseen prime, a composite
    has a prime divisor already represented in the history. -/
theorem gcd_filter_iff_prime_and_unseen {history : List Nat} {n cutoff : Nat}
    (large : 1 < n) (below : n < cutoff * cutoff)
    (covered : ∀ p, 1 < p → p < cutoff → PrimeDivisors p →
      ∃ earlier ∈ history, p ∣ earlier) :
    (∀ earlier ∈ history, Nat.gcd n earlier = 1) ↔
      PrimeDivisors n ∧ ∀ earlier ∈ history, ¬ n ∣ earlier := by
  classical
  constructor
  · intro allowed
    refine ⟨?_, ?_⟩
    · apply Classical.byContradiction
      intro composite
      obtain ⟨p, pLarge, pSmall, pDivides, prime⟩ :=
        composite_small_prime_factor large below composite
      obtain ⟨earlier, member, divides⟩ := covered p pLarge pSmall prime
      have one := Nat.dvd_gcd pDivides divides
      rw [allowed earlier member, Nat.dvd_one] at one
      omega
    · intro earlier member divides
      have one := Nat.dvd_gcd (Nat.dvd_refl n) divides
      rw [allowed earlier member, Nat.dvd_one] at one
      omega
  · intro ⟨prime, unseen⟩ earlier member
    rcases prime _ (Nat.gcd_dvd_left n earlier) with one | whole
    · exact one
    · have divides := Nat.gcd_dvd_right n earlier
      rw [whole] at divides
      exact False.elim (unseen earlier member divides)

#print axioms gcd_filter_iff_prime_and_unseen

end MO481310
