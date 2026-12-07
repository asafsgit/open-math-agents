import RecordSurplus

set_option autoImplicit false

namespace MO481310

private def even (x : Nat) : Bool := x % 2 == 0

private def evenCount (values : List Nat) : Nat := (values.filter even).length

private theorem evenCount_cons (value : Nat) (rest : List Nat) :
    evenCount (value :: rest) = evenCount rest + (if even value then 1 else 0) := by
  cases h : even value <;> simp [evenCount, h]

/-- Once 2 appears, an odd current term cannot have an odd successor. -/
theorem next_even_of_current_odd {history : List Nat} {choice : Nat}
    (chosen : LeastEligible history choice) (two : 2 ∈ history)
    (oddCurrent : history.headD 1 % 2 = 1) :
    choice % 2 = 0 := by
  have coprime := chosen.1.2.2 2 two
  apply Nat.eq_zero_of_not_pos
  intro h
  have oddChoice : choice % 2 = 1 := by omega
  have divisible : 2 ∣ choice * history.headD 1 + 1 := by
    rw [Nat.dvd_iff_mod_eq_zero, Nat.add_mod, Nat.mul_mod, oddCurrent, oddChoice]
  have impossible : 2 ∣ 1 := coprime ▸ Nat.dvd_gcd divisible (Nat.dvd_refl 2)
  omega

private theorem continued_parity_budget {history choices : List Nat}
    (two : 2 ∈ history) (valid : ValidExtension history choices) :
    choices.length ≤ 2 * evenCount choices + (if even (history.headD 1) then 1 else 0) := by
  induction choices generalizing history with
  | nil => simp
  | cons choice rest ih =>
    obtain ⟨chosen, remaining⟩ := valid
    have tail := ih (List.mem_cons_of_mem choice two) remaining
    simp only [List.headD_cons] at tail
    rw [List.length_cons, evenCount_cons]
    cases choiceParity : even choice with
    | true =>
      simp [choiceParity] at tail
      simp only [if_true]
      omega
    | false =>
      simp [choiceParity] at tail
      have curr : even (history.headD 1) = true := by
        cases h : even (history.headD 1) with
        | true => rfl
        | false =>
          have odd : history.headD 1 % 2 = 1 := by
            simp only [even, beq_eq_false_iff_ne] at h
            omega
          simp [even, next_even_of_current_odd chosen two odd] at choiceParity
      change rest.length + 1 ≤ 2 * (evenCount rest + 0) +
        (if even (history.headD 1) then 1 else 0)
      simp only [curr, if_true]
      omega

/-- A prefix beginning with 1,2 uses at least half its slots on even values,
up to the unpaired initial odd term. -/
theorem prefix_parity_budget {choices : List Nat} (valid : ValidExtension [2, 1] choices) :
    (1 :: 2 :: choices).length ≤ 2 * evenCount (1 :: 2 :: choices) + 1 := by
  have h := continued_parity_budget (by simp : 2 ∈ [2, 1]) valid
  change choices.length ≤ 2 * evenCount choices + 1 at h
  rw [evenCount_cons, evenCount_cons]
  simp [even]
  omega

private theorem even_slot_budget {used forbidden : List Nat} {bound : Nat}
    (usedDistinct : used.Nodup) (forbiddenDistinct : forbidden.Nodup)
    (disjoint : ∀ a ∈ used, ∀ b ∈ forbidden, a ≠ b)
    (bounded : ∀ x ∈ used ++ forbidden, 0 < x ∧ x ≤ bound ∧ x % 2 = 0) :
    used.length + forbidden.length ≤ bound / 2 := by
  let halve := fun x : Nat => x / 2
  have distinct : (used ++ forbidden).Nodup :=
    List.nodup_append.mpr ⟨usedDistinct, forbiddenDistinct, disjoint⟩
  have halvedDistinct : ((used ++ forbidden).map halve).Nodup := by
    rw [List.nodup_iff_pairwise_ne, List.pairwise_map]
    apply distinct.imp_of_mem
    intro x y xMem yMem different same
    apply different
    have hx := (bounded x xMem).2.2
    have hy := (bounded y yMem).2.2
    dsimp [halve] at same
    omega
  have included : (used ++ forbidden).map halve ⊆ List.range' 1 (bound / 2) := by
    intro x member
    obtain ⟨original, originalMem, rfl⟩ := List.mem_map.mp member
    obtain ⟨positive, small, parity⟩ := bounded original originalMem
    change halve original ∈ List.range' 1 (bound / 2)
    dsimp [halve]
    exact List.mem_range'.mpr ⟨original / 2 - 1, by omega, by omega⟩
  simpa using halvedDistinct.length_le_of_subset included

/-- Each unused even value costs two slots in a valid greedy prefix,
up to one slot for the leading 1. -/
theorem double_even_witness_budget {choices forbidden : List Nat} {bound : Nat}
    (valid : ValidExtension [2, 1] choices)
    (distinct : (1 :: 2 :: choices).Nodup)
    (bounded : ∀ x ∈ 1 :: 2 :: choices, 0 < x ∧ x ≤ bound)
    (forbiddenDistinct : forbidden.Nodup)
    (forbiddenEven : ∀ x ∈ forbidden, 0 < x ∧ x ≤ bound ∧ x % 2 = 0)
    (forbiddenUnused : ∀ x ∈ forbidden, x ∉ 1 :: 2 :: choices) :
    (1 :: 2 :: choices).length + 2 * forbidden.length ≤ bound + 1 := by
  let usedPrefix : List Nat := 1 :: 2 :: choices
  let evens := usedPrefix.filter even
  have slots : evens.length + forbidden.length ≤ bound / 2 := by
    apply even_slot_budget (distinct.filter _) forbiddenDistinct
    · intro a used b forbiddenMem same
      subst b
      exact forbiddenUnused a forbiddenMem ((List.mem_filter.mp used).1)
    · intro x member
      rcases List.mem_append.mp member with used | forbiddenMem
      · obtain ⟨old, evenBit⟩ := List.mem_filter.mp used
        exact ⟨(bounded x old).1, (bounded x old).2, by simpa [even] using evenBit⟩
      · exact forbiddenEven x forbiddenMem
  have parity : usedPrefix.length ≤ 2 * evens.length + 1 := prefix_parity_budget valid
  change usedPrefix.length + 2 * forbidden.length ≤ bound + 1
  omega

/-- Outside the finite exceptional positions, large prime witnesses for
omitted multipliers cannot occur in the prefix. Even witnesses consume
twice their count in the full prefix budget. -/
theorem double_even_prime_witness_budget
    {choices witnesses omissions : List Nat} {bound cutoff : Nat}
    (valid : ValidExtension [2, 1] choices)
    (distinct : (1 :: 2 :: choices).Nodup)
    (bounded : ∀ x ∈ 1 :: 2 :: choices, 0 < x ∧ x ≤ bound)
    (witnessDistinct : witnesses.Nodup)
    (witnessEven : ∀ x ∈ witnesses, 0 < x ∧ x ≤ bound ∧ x % 2 = 0)
    (omissionRange : ∀ m ∈ omissions, 0 < m ∧ m ≤ cutoff)
    (witnessesOutsideExceptions : ∀ x ∈ witnesses, x ∈ 1 :: 2 :: choices →
      ∃ step : LateStep x bound cutoff, ∀ m ∈ omissions, m ∉ step.history)
    (primeWitnesses : ∀ x ∈ witnesses, ∃ m ∈ omissions,
      bound < m * x + 1 ∧ ∀ d, d ∣ m * x + 1 → d = 1 ∨ d = m * x + 1) :
    (1 :: 2 :: choices).length + 2 * witnesses.length ≤ bound + 1 := by
  apply double_even_witness_budget valid distinct bounded witnessDistinct witnessEven
  intro current witness appears
  obtain ⟨step, absent⟩ := witnessesOutsideExceptions current witness appears
  obtain ⟨missing, omission, large, primeDivisors⟩ := primeWitnesses current witness
  obtain ⟨positive, within⟩ := omissionRange missing omission
  exact no_large_prime_for_missing step positive within (absent missing omission) large primeDivisors

#print axioms next_even_of_current_odd
#print axioms prefix_parity_budget
#print axioms double_even_witness_budget
#print axioms double_even_prime_witness_budget

end MO481310
