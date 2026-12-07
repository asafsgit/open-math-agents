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

/-- Below the cube of a covered-prime cutoff, an accepted product is prime
    or the product of two primes at or above the cutoff. -/
theorem prime_or_semiprime_below_cube {history : List Nat} {n cutoff : Nat}
    (large : 1 < n) (below : n < cutoff * cutoff * cutoff)
    (covered : ∀ p, 1 < p → p < cutoff → PrimeDivisors p →
      ∃ earlier ∈ history, p ∣ earlier)
    (allowed : ∀ earlier ∈ history, Nat.gcd n earlier = 1) :
    PrimeDivisors n ∨ ∃ p q, 1 < p ∧ 1 < q ∧ cutoff ≤ p ∧ cutoff ≤ q ∧
      PrimeDivisors p ∧ PrimeDivisors q ∧ n = p*q := by
  classical
  have cutoff_of_factor {d : Nat} (ds : 1 < d) (divides : d ∣ n) : cutoff ≤ d := by
    obtain ⟨p, ps, pd, prime⟩ := prime_factor ds
    suffices cutoff ≤ p from Nat.le_trans this (Nat.le_of_dvd (by omega : 0 < d) pd)
    apply Nat.le_of_not_gt
    intro small
    obtain ⟨earlier, member, pe⟩ := covered p ps small prime
    have one := Nat.dvd_gcd (Nat.dvd_trans pd divides) pe
    rw [allowed earlier member, Nat.dvd_one] at one
    omega
  have split {d : Nat} (ds : 1 < d) (composite : ¬ PrimeDivisors d) :
      ∃ p q, 1 < p ∧ 1 < q ∧ d = p*q := by
    simp only [PrimeDivisors, Classical.not_forall, not_or] at composite
    obtain ⟨p, ⟨q, eq⟩, notOne, notWhole⟩ := composite
    have ps : 1 < p := by
      cases p with
      | zero => simp at eq; omega
      | succ p => omega
    have qs : 1 < q := by
      cases q with
      | zero => simp at eq; omega
      | succ q => cases q with
        | zero => simp at eq; omega
        | succ q => omega
    exact ⟨p, q, ps, qs, eq⟩
  by_cases prime : PrimeDivisors n
  · exact .inl prime
  · obtain ⟨p, q, ps, qs, eq⟩ := split large prime
    have pd : p ∣ n := ⟨q, eq⟩
    have qd : q ∣ n := ⟨p, eq.trans (Nat.mul_comm p q)⟩
    have pc := cutoff_of_factor ps pd
    have qc := cutoff_of_factor qs qd
    have eachPrime {d e : Nat} (ds : 1 < d) (ec : cutoff ≤ e) (product : n = d*e) :
        PrimeDivisors d := by
      apply Classical.byContradiction
      intro composite
      obtain ⟨f, g, fs, gs, factors⟩ := split ds composite
      have dn : d ∣ n := ⟨e, product⟩
      have fc := cutoff_of_factor fs (Nat.dvd_trans (show f ∣ d from ⟨g, factors⟩) dn)
      have gc := cutoff_of_factor gs (Nat.dvd_trans
        (show g ∣ d from ⟨f, factors.trans (Nat.mul_comm f g)⟩) dn)
      have lower := Nat.mul_le_mul (Nat.mul_le_mul fc gc) ec
      rw [← factors, ← product] at lower
      exact (Nat.not_le_of_gt below) lower
    exact .inr ⟨p, q, ps, qs, pc, qc, eachPrime ps qc eq,
      eachPrime qs pc (eq.trans (Nat.mul_comm p q)), eq⟩

#print axioms prime_or_semiprime_below_cube

end MO481310
