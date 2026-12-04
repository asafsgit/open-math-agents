import FiniteFiberAssignments

set_option autoImplicit false

namespace MO463658.IndependentColumns

open MO463658.FiniteExitCounting MO463658.FiniteFiberAssignments

private theorem split_words (h : Nat) :
    bitWords (h+1) = (bitWords h).map (List.cons false) ++
      (bitWords h).map (List.cons true) := by
  simp [bitWords,pairs,Function.comp_def]

private theorem contains_tally (h : Nat) (color : Bool) :
    tally (bitWords h) (fun w => w.contains color) = 2^h - 1 := by
  induction h with
  | zero => cases color <;> rfl
  | succ h ih =>
    rw [split_words, tally_append, tally_map, tally_map, Nat.pow_succ]
    cases color
    · change tally (bitWords h) (fun _ => true) + tally (bitWords h) (fun w => w.contains false) = _
      rw [tally_true, bitWords_length, ih]
      have hp := Nat.pow_pos (by decide : 0 < 2) (n := h)
      omega
    · change tally (bitWords h) (fun w => w.contains true) + tally (bitWords h) (fun _ => true) = _
      rw [tally_true, bitWords_length, ih]
      have hp := Nat.pow_pos (by decide : 0 < 2) (n := h)
      omega

/-- A column is mixed when it contains each color. -/
def mixed (w : List Bool) : Bool := w.contains true && w.contains false

theorem tally_mixed_of_pos (h : Nat) (pos : 0 < h) :
    tally (bitWords h) mixed = 2^h - 2 := by
  obtain ⟨k, rfl⟩ := Nat.exists_eq_succ_of_ne_zero (Nat.ne_of_gt pos)
  rw [split_words, tally_append, tally_map, tally_map, Nat.pow_succ]
  simp only [mixed, List.contains_cons, show (true == false) = false by rfl,
    show (false == true) = false by rfl, show (true == true) = true by rfl,
    show (false == false) = true by rfl, Bool.false_or, Bool.true_or, Bool.and_true,
    Bool.true_and, contains_tally]
  have hp := Nat.pow_pos (by decide : 0 < 2) (n := k)
  omega

/-- Enumerate independent column choices with their full multiplicities. -/
def columnWords (height : Nat) : Nat → List (List (List Bool))
  | 0 => [[]]
  | n+1 => (pairs (bitWords height) (columnWords height n)).map fun p => p.1 :: p.2

theorem tally_all_mixed (h n : Nat) (pos : 0 < h) :
    tally (columnWords h n) (fun cols => cols.all mixed) = (2^h-2)^n := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [columnWords, tally_map]
    change tally (pairs (bitWords h) (columnWords h n))
      (fun p => mixed p.1 && p.2.all mixed) = _
    rw [tally_pairs (bitWords h) (columnWords h n) mixed (fun cols => cols.all mixed),
      tally_mixed_of_pos h pos, ih, Nat.pow_succ, Nat.mul_comm]

/-- The independent column enumeration is exactly the original enumeration
of fair bits when read in column order, with no multiplicity correction. -/
theorem columnWords_flatten (height n : Nat) :
    (columnWords height n).map List.flatten = bitWords (height*n) := by
  induction n with
  | zero => simp [columnWords, bitWords]
  | succ n ih =>
    have mapPairs (xs : List (List Bool)) (ys : List (List (List Bool))) :
        ((pairs xs ys).map fun p => p.1 ++ p.2.flatten) =
          (pairs xs (ys.map List.flatten)).map fun p => p.1 ++ p.2 := by
      induction xs with
      | nil => rfl
      | cons x xs ih =>
        simp [pairs,List.map_map,Function.comp_def] at ih ⊢
        rw [ih]
    rw [columnWords, List.map_map]
    change ((pairs (bitWords height) (columnWords height n)).map
      (fun p => p.1 ++ p.2.flatten)) = _
    rw [mapPairs, ih, words_product, Nat.mul_succ, Nat.add_comm]

#print axioms tally_mixed_of_pos
#print axioms tally_all_mixed
#print axioms columnWords_flatten

end MO463658.IndependentColumns
