import GreedyPrefix

set_option autoImplicit false

namespace MO481310

/-- The step includes the full history in newest-first order. -/
structure LateStep (current bound cutoff : Nat) where
  history : List Nat
  successor : Nat
  last : history.headD 1 = current
  bounded : ∀ earlier ∈ history, 0 < earlier ∧ earlier ≤ bound
  chosen : LeastEligible history successor
  pastCutoff : cutoff < successor

/-- A large prime can block the appearance of this current value if the multiplier
is missing and every subsequent greedy choice exceeds the given cutoff. -/
theorem no_large_prime_for_missing
    {current bound cutoff missing : Nat} (step : LateStep current bound cutoff)
    (positive : 0 < missing) (within : missing ≤ cutoff)
    (absent : missing ∉ step.history) (large : bound < missing * current + 1)
    (primeDivisors : ∀ d, d ∣ missing * current + 1 → d = 1 ∨ d = missing * current + 1) :
    False := by
  have admissible := eligible_of_prime_product_above_history step.history missing bound
    positive absent step.bounded (by simpa only [step.last] using large)
    (by simpa only [step.last] using primeDivisors)
  exact step.chosen.2 missing (Nat.lt_of_le_of_lt within step.pastCutoff) admissible

/-- Each witness may use a different omitted multiplier. Only distinct current
values consume slots, even when multiple multipliers witness a single value. -/
theorem union_prime_witness_budget
    {bound cutoff : Nat} {late witnesses : List Nat}
    (omissions : List Nat)
    (omissionRange : ∀ m ∈ omissions, 0 < m ∧ m ≤ cutoff)
    (lateDistinct : late.Nodup) (witnessesDistinct : witnesses.Nodup)
    (bounded : ∀ x ∈ late ++ witnesses, 0 < x ∧ x ≤ bound)
    (lateSteps : ∀ current ∈ late, ∃ step : LateStep current bound cutoff,
      ∀ m ∈ omissions, m ∉ step.history)
    (primeWitnesses : ∀ current ∈ witnesses, ∃ m ∈ omissions,
      bound < m * current + 1 ∧
      ∀ d, d ∣ m * current + 1 → d = 1 ∨ d = m * current + 1) :
    late.length + witnesses.length ≤ bound := by
  apply disjoint_count_le lateDistinct witnessesDistinct ?_ bounded
  intro a lateMember b witnessMember equal
  subst b
  obtain ⟨step, absent⟩ := lateSteps a lateMember
  obtain ⟨missing, omission, large, primeDivisors⟩ := primeWitnesses a witnessMember
  obtain ⟨positive, within⟩ := omissionRange missing omission
  exact no_large_prime_for_missing step positive within (absent missing omission) large primeDivisors

#print axioms no_large_prime_for_missing
#print axioms union_prime_witness_budget

end MO481310
