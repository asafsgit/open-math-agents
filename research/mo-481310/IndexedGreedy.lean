import GreedyPrefix

set_option autoImplicit false

namespace MO481310.Indexed

/-- The eligibility predicate of the upstream statement, with indices starting at 1. -/
def IndexedEligible (a : Nat → Nat) (n m : Nat) : Prop :=
  0 < m ∧ ∀ i : Nat, 1 ≤ i → i ≤ n → m ≠ a i ∧ Nat.gcd (m * a n + 1) (a i) = 1

def IndexedStep (a : Nat → Nat) (n : Nat) : Prop :=
  IndexedEligible a n (a (n + 1)) ∧ ∀ m, IndexedEligible a n m → a (n + 1) ≤ m

def history (a : Nat → Nat) (n : Nat) : List Nat :=
  ((List.range' 1 n).reverse).map a

theorem history_succ (a : Nat → Nat) (n : Nat) :
    history a (n + 1) = a (n + 1) :: history a n := by
  have split := @List.range'_append 1 n 1 1
  simp only [Nat.one_mul] at split
  rw [show List.range' (1 + n) 1 = [1 + n] by rfl] at split
  unfold history
  rw [← split]
  simp [Nat.add_comm]

theorem mem_history {a : Nat → Nat} {n x : Nat} :
    x ∈ history a n ↔ ∃ i, 1 ≤ i ∧ i ≤ n ∧ a i = x := by
  simp only [history, List.mem_map, List.mem_reverse, List.mem_range', Nat.one_mul]
  constructor
  · rintro ⟨_, ⟨j, h, rfl⟩, rfl⟩
    exact ⟨1+j, by omega, by omega, rfl⟩
  · rintro ⟨i, lo, hi, rfl⟩
    exact ⟨i, ⟨i-1, by omega, by omega⟩, rfl⟩

theorem history_head (a : Nat → Nat) {n : Nat} (positive : 1 ≤ n) :
    (history a n).headD 1 = a n := by
  cases n with
  | zero => omega
  | succ n => rw [history_succ]; rfl

theorem eligible_iff (a : Nat → Nat) {n : Nat} (positive : 1 ≤ n) (m : Nat) :
    Eligible (history a n) m ↔ IndexedEligible a n m := by
  simp only [Eligible, IndexedEligible, history_head a positive, mem_history]
  constructor
  · rintro ⟨pos, absent, coprime⟩
    exact ⟨pos, fun i lo hi => ⟨fun eq => absent ⟨i, lo, hi, eq.symm⟩,
      coprime _ ⟨i, lo, hi, rfl⟩⟩⟩
  · rintro ⟨pos, good⟩
    constructor
    · exact pos
    constructor
    · rintro ⟨i, lo, hi, eq⟩
      exact (good i lo hi).1 eq.symm
    · rintro _ ⟨i, lo, hi, rfl⟩
      exact (good i lo hi).2

theorem least_eligible (a : Nat → Nat) {n : Nat} (positive : 1 ≤ n) (step : IndexedStep a n) :
    LeastEligible (history a n) (a (n + 1)) := by
  refine ⟨(eligible_iff a positive _).mpr step.1, ?_⟩
  intro m below allowed
  exact (Nat.not_le_of_gt below) (step.2 _ ((eligible_iff a positive _).mp allowed))

theorem least_unique {h : List Nat} {x y : Nat}
    (first : LeastEligible h x) (second : LeastEligible h y) : x = y := by
  exact Nat.le_antisymm (Nat.le_of_not_gt (fun gt => first.2 y gt second.1))
    (Nat.le_of_not_gt (fun gt => second.2 x gt first.1))

/-- A finite kernel-checked list agrees with every sequence satisfying the indexed rule. -/
theorem indexed_prefix {a : Nat → Nat} (steps : ∀ n, 1 ≤ n → IndexedStep a n)
    {n : Nat} (positive : 1 ≤ n) {choices : List Nat}
    (valid : ValidExtension (history a n) choices) :
    (List.range' (n + 1) choices.length).map a = choices := by
  induction choices generalizing n with
  | nil => rfl
  | cons head tail ih =>
    obtain ⟨chosen, remaining⟩ := valid
    have eq := least_unique (least_eligible a positive (steps n positive)) chosen
    rw [← eq, ← history_succ] at remaining
    have tailEq := ih (by omega : 1 ≤ n+1) remaining
    simp only [List.length_cons, List.range'_succ, List.map_cons, tailEq, eq]

theorem indexed_coverage91 {a : Nat → Nat} (initial : a 1 = 1)
    (steps : ∀ n, 1 ≤ n → IndexedStep a n) {m : Nat} (positive : 0 < m) (small : m ≤ 91) :
    ∃ i, 1 ≤ i ∧ i ≤ 100 ∧ a i = m := by
  have start : history a 1 = [1] := by simp [history, initial]
  have valid : ValidExtension (history a 1) choices100 := by rw [start]; exact checkedFirst100
  have replay := indexed_prefix steps (by decide : 1 ≤ 1) valid
  have member := coverage91 m positive small
  rw [List.mem_cons] at member
  rcases member with equal | inside
  · exact ⟨1, by decide, by decide, initial.trans equal.symm⟩
  · rw [← replay, List.mem_map] at inside
    obtain ⟨i, whereIn, equal⟩ := inside
    obtain ⟨j, below, loc⟩ := List.mem_range'.mp whereIn
    have count : choices100.length = 99 := rfl
    rw [count] at below
    exact ⟨i, by omega, by omega, equal⟩

private theorem prod_pos {xs : List Nat} (positive : ∀ x ∈ xs, 0 < x) : 0 < xs.prod := by
  induction xs with
  | nil => decide
  | cons x xs ih =>
    exact Nat.mul_pos (positive x (.head _)) (ih (fun y hy => positive y (.tail _ hy)))

private theorem dvd_prod {xs : List Nat} {x : Nat} (member : x ∈ xs) : x ∣ xs.prod := by
  induction xs with
  | nil => simp at member
  | cons y ys ih =>
    rcases List.mem_cons.mp member with eq | member
    · subst y
      exact ⟨ys.prod, rfl⟩
    · obtain ⟨k, eq⟩ := ih member
      exact ⟨y*k, by simp [eq, Nat.mul_left_comm]⟩

private theorem le_sum {xs : List Nat} {x : Nat} (member : x ∈ xs) : x ≤ xs.sum := by
  induction xs with
  | nil => simp at member
  | cons y ys ih =>
    rcases List.mem_cons.mp member with eq | member
    · simp [eq]
    · have bound := ih member
      simp only [List.sum_cons]
      omega

/-- Any positive history has an explicit admissible successor. -/
theorem eligible_above_sum (xs : List Nat) (positive : ∀ x ∈ xs, 0 < x) :
    Eligible xs ((xs.sum+1)*xs.prod) := by
  have prodPositive := prod_pos positive
  have large : xs.sum < (xs.sum+1)*xs.prod := by
    have lower := Nat.mul_le_mul_left (xs.sum+1) (show 1 ≤ xs.prod by omega)
    simp only [Nat.mul_one] at lower
    omega
  refine ⟨by omega, fun member => (Nat.not_le_of_gt large) (le_sum member), ?_⟩
  intro earlier member
  obtain ⟨k, factor⟩ := dvd_prod member
  rw [factor]
  rw [show (xs.sum+1)*(earlier*k)*xs.headD 1 + 1 = 1+earlier*((xs.sum+1)*k*xs.headD 1) by ac_rfl]
  rw [Nat.gcd_add_mul_left_left, Nat.gcd_one_left]

#print axioms eligible_iff
#print axioms indexed_prefix
#print axioms indexed_coverage91
#print axioms eligible_above_sum

end MO481310.Indexed
