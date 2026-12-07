import Std

set_option autoImplicit false

namespace MO182477

/-- A circle split into gaps, with one entry for each lattice starting site.
Each entry records the positive distance to the next point. -/
def distances (gaps : List Nat) : List Nat :=
  gaps.flatMap fun g => (List.range g).map fun j => g - j

private theorem count_before (n bound : Nat) :
    (List.range n).countP (fun j => decide (j < bound)) = min n bound := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [List.range_succ, List.countP_append, ih]
    by_cases h : n < bound <;> simp [h] <;> omega

private theorem count_gap (g s : Nat) :
    ((List.range g).map fun j => g - j).countP (fun d => decide (s < d)) = g - s := by
  rw [List.countP_map]
  have predicate : ∀ j : Nat, (decide (s < g - j) : Bool) = decide (j < g - s) := by
    intro j
    by_cases h : s < g - j
    · have h' : j < g - s := by omega
      simp [h, h']
    · have h' : ¬ j < g - s := by omega
      simp [h, h']
  simp only [Function.comp_def, predicate]
  rw [count_before, Nat.min_eq_right (Nat.sub_le _ _)]

/-- The empty-window count is the sum of gap sizes minus the window size,
with each difference truncated at zero. -/
theorem count_empty_starts (gaps : List Nat) (s : Nat) :
    (distances gaps).countP (fun d => decide (s < d)) =
      (gaps.map fun g => g - s).sum := by
  induction gaps with
  | nil => rfl
  | cons g gaps ih =>
    change (((List.range g).map fun j => g - j) ++ distances gaps).countP
      (fun d => decide (s < d)) = (g - s) + (gaps.map fun g => g - s).sum
    rw [List.countP_append, count_gap, ih]

theorem count_all_starts (gaps : List Nat) : (distances gaps).length = gaps.sum := by
  simp [distances, List.length_flatMap]

#print axioms count_empty_starts
#print axioms count_all_starts

end MO182477
