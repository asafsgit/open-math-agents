import Std

set_option autoImplicit false
set_option maxRecDepth 20000
set_option maxHeartbeats 8000000

namespace MO481310

/-- History is stored in reverse order, so its first value is the latest term. -/
def Eligible (history : List Nat) (candidate : Nat) : Prop :=
  0 < candidate ∧ candidate ∉ history ∧
    ∀ earlier ∈ history, Nat.gcd (candidate * history.headD 1 + 1) earlier = 1

def accepts (history : List Nat) (candidate : Nat) : Bool :=
  decide (0 < candidate) && !history.contains candidate &&
    history.all (fun earlier => Nat.gcd (candidate * history.headD 1 + 1) earlier == 1)

theorem accepts_iff (history : List Nat) (candidate : Nat) :
    accepts history candidate = true ↔ Eligible history candidate := by
  simp [accepts, Eligible, List.all_eq_true, and_assoc]

def LeastEligible (history : List Nat) (choice : Nat) : Prop :=
  Eligible history choice ∧ ∀ candidate < choice, ¬ Eligible history candidate

def checkStep (history : List Nat) (choice : Nat) : Bool :=
  accepts history choice && (List.range choice).all (fun candidate => !accepts history candidate)

theorem checkStep_sound {history : List Nat} {choice : Nat}
    (checked : checkStep history choice = true) : LeastEligible history choice := by
  obtain ⟨chosen, smaller⟩ := Bool.and_eq_true_iff.mp checked
  refine ⟨(accepts_iff history choice).mp chosen, ?_⟩
  intro candidate below proposed
  have rejected := List.all_eq_true.mp smaller candidate (List.mem_range.mpr below)
  simp [(accepts_iff history candidate).mpr proposed] at rejected

def Checks (history : List Nat) : List Nat → Bool
  | [] => true
  | choice :: rest => checkStep history choice && Checks (choice :: history) rest

def ValidExtension (history : List Nat) : List Nat → Prop
  | [] => True
  | choice :: rest => LeastEligible history choice ∧ ValidExtension (choice :: history) rest

theorem checks_sound (history choices : List Nat) (checked : Checks history choices = true) :
    ValidExtension history choices := by
  induction choices generalizing history with
  | nil => trivial
  | cons choice rest ih =>
      obtain ⟨step, remaining⟩ := Bool.and_eq_true_iff.mp checked
      exact ⟨checkStep_sound step, ih (choice :: history) remaining⟩

end MO481310

namespace MO481310

def choices100 : List Nat :=
  [2, 3, 4, 6, 5, 8, 9, 10, 7, 16, 12, 13, 24, 14, 15, 18, 11, 30, 19, 22, 21, 20, 23, 26,
  17, 36, 28, 25, 42, 31, 46, 43, 40, 33, 34, 27, 44, 29, 32, 38, 39, 48, 35, 56, 41, 62,
  45, 50, 47, 54, 37, 60, 51, 68, 57, 58, 49, 52, 55, 66, 53, 74, 63, 76, 61, 70, 64, 67,
  78, 59, 80, 69, 72, 71, 98, 75, 82, 73, 84, 77, 96, 65, 86, 81, 88, 85, 100, 79, 102,
  83, 104, 87, 94, 90, 89, 108, 91, 112, 111]

theorem checkedFirst100 : ValidExtension [1] choices100 :=
  checks_sound [1] choices100 rfl

theorem coverage91 (m : Nat) (positive : 0 < m) (within : m ≤ 91) :
    m ∈ 1 :: choices100 := by
  have audit : (List.range 91).all (fun candidate => (1 :: choices100).contains (candidate+1)) = true := rfl
  have under : m-1 < 91 := by omega
  have evidence := List.all_eq_true.mp audit (m-1) (List.mem_range.mpr under)
  have restore : m-1+1 = m := by omega
  rw [restore] at evidence
  exact List.contains_iff_mem.mp evidence


/-- A prime larger than every positive entry of the history is coprime to it. -/
theorem eligible_of_prime_product_above_history
    (history : List Nat) (missing bound : Nat)
    (positive : 0 < missing) (unused : missing ∉ history)
    (bounded : ∀ earlier ∈ history, 0 < earlier ∧ earlier ≤ bound)
    (large : bound < missing * history.headD 1 + 1)
    (primeDivisors : ∀ d, d ∣ missing * history.headD 1 + 1 →
        d = 1 ∨ d = missing * history.headD 1 + 1) :
    Eligible history missing := by
  refine ⟨positive, unused, ?_⟩
  intro earlier member
  rcases bounded earlier member with ⟨earlierPositive, earlierSmall⟩
  let product := missing * history.headD 1 + 1
  rcases primeDivisors (Nat.gcd product earlier) (Nat.gcd_dvd_left product earlier) with one | whole
  · exact one
  · have atMost := Nat.le_of_dvd earlierPositive (Nat.gcd_dvd_right product earlier)
    rw [whole] at atMost
    exact False.elim (Nat.not_le_of_lt large (Nat.le_trans atMost earlierSmall))

/-- When the least missing value is eligible, it is the next greedy choice. -/
theorem choice_eq_least_missing {history : List Nat} {choice missing : Nat}
    (chosen : LeastEligible history choice) (admissible : Eligible history missing)
    (leastMissing : ∀ candidate, 0 < candidate → candidate < missing → candidate ∈ history) :
    choice = missing := by
  apply Nat.le_antisymm
  · apply Nat.le_of_not_gt
    intro below
    exact chosen.2 missing below admissible
  · apply Nat.le_of_not_gt
    intro below
    exact chosen.1.2.1 (leastMissing choice chosen.1.1 below)


/-- Distinct used values and disjoint forbidden witnesses consume different slots. -/
theorem disjoint_count_le {used forbidden : List Nat} {bound : Nat}
    (usedDistinct : used.Nodup) (forbiddenDistinct : forbidden.Nodup)
    (disjoint : ∀ a ∈ used, ∀ b ∈ forbidden, a ≠ b)
    (bounded : ∀ x ∈ used ++ forbidden, 0 < x ∧ x ≤ bound) :
    used.length + forbidden.length ≤ bound := by
  have distinct : (used ++ forbidden).Nodup :=
    List.nodup_append.mpr ⟨usedDistinct, forbiddenDistinct, disjoint⟩
  have included : used ++ forbidden ⊆ List.range' 1 bound := by
    intro x member
    obtain ⟨positive, within⟩ := bounded x member
    exact List.mem_range'.mpr ⟨x-1, by omega, by omega⟩
  simpa using distinct.length_le_of_subset included


/-- A finite version of the record-surplus obstruction. Each late value has
a successor while the same least missing value is still unused. -/
theorem prime_witness_budget
    (missing bound : Nat) (late witnesses : List Nat) (positive : 0 < missing)
    (lateDistinct : late.Nodup) (witnessesDistinct : witnesses.Nodup)
    (bounded : ∀ x ∈ late ++ witnesses, 0 < x ∧ x ≤ bound)
    (lateSteps : ∀ a ∈ late, ∃ history successor,
      history.headD 1 = a ∧
      (∀ earlier ∈ history, 0 < earlier ∧ earlier ≤ bound) ∧
      missing ∉ history ∧
      (∀ candidate, 0 < candidate → candidate < missing → candidate ∈ history) ∧
      LeastEligible history successor ∧ successor ≠ missing)
    (primeWitnesses : ∀ a ∈ witnesses, bound < missing * a + 1 ∧
      ∀ d, d ∣ missing * a + 1 → d = 1 ∨ d = missing * a + 1) :
    late.length + witnesses.length ≤ bound := by
  apply disjoint_count_le lateDistinct witnessesDistinct ?_ bounded
  intro a lateMem b witnessMem equal
  subst b
  obtain ⟨history, successor, last, prior, absent, least, chosen, different⟩ :=
    lateSteps a lateMem
  have largePrime := primeWitnesses a witnessMem
  rw [← last] at largePrime
  have admissible := eligible_of_prime_product_above_history history missing bound
    positive absent prior largePrime.1 largePrime.2
  exact different (choice_eq_least_missing chosen admissible least)

#print axioms checks_sound
#print axioms checkedFirst100
#print axioms coverage91
#print axioms eligible_of_prime_product_above_history
#print axioms choice_eq_least_missing
#print axioms disjoint_count_le
#print axioms prime_witness_budget

end MO481310
