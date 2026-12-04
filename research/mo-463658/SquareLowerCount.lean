import GroupedColumnCounting
import SquareColumnObstruction

set_option autoImplicit false

namespace MO463658.StripCrop

open MO463658
open MO463658.RectangleExit (Site)
open MO463658.FiniteExitCounting MO463658.FiniteFiberAssignments MO463658.FrontierDecay
open MO463658.IndependentColumns

private def stripColumn (r i : Nat) : List Site :=
  (List.range (2*r+2)).map fun y : Nat => (((i+1 : Nat) : Int), (y : Int))

private def stripColumns (n r : Nat) : List (List Site) :=
  (List.range n).map (stripColumn r)

private theorem stripColumns_flatten (n r : Nat) :
    (stripColumns n r).flatten = StripArm.stripSites n r := by
  simp only [stripColumns, StripArm.stripSites, pairs, List.flatMap_def,
    List.map_map, Function.comp_def]
  rfl

private def mixedStripColumns {n r : Nat} (c : StripArm.Vertex n r → Bool) : Bool :=
  (List.range n).all fun i => mixed ((List.range (2*r+2)).map fun y => readStrip c (i+1) y)

private theorem mixedStripColumns_sites (n r : Nat) (c : Site → Bool) :
    mixedStripColumns (@StripArm.stripColor n r c) =
      (readGrouped (stripColumns n r) c).all mixed := by
  unfold mixedStripColumns readGrouped stripColumns
  simp only [List.map_map, List.all_map, Function.comp_def]
  have agree : ∀ i ∈ List.range n,
      mixed ((List.range (2*r+2)).map fun y => readStrip (@StripArm.stripColor n r c) (i+1) y) =
        mixed ((stripColumn r i).map c) := by
    intro i hi
    congr 1
    unfold stripColumn
    rw [List.map_map]
    apply List.map_congr_left
    intro y hy
    have ii := List.mem_range.mp hi
    have yy := List.mem_range.mp hy
    simp [readStrip, StripArm.stripColor, StripArm.coordinate,
      show i+1 < n+2 by omega, yy, show i+1 ≤ n by omega]
  rw [List.all_eq, List.all_eq]
  congr 1
  apply propext
  constructor <;> intro yes i hi
  · exact (agree i hi).symm.trans (yes i hi)
  · exact (agree i hi).trans (yes i hi)

private theorem constant_of_not_mixed {bits : List Bool} (h : mixed bits ≠ true) :
    ∃ b : Bool, ∀ bit ∈ bits, bit = b := by
  by_cases yes : true ∈ bits
  · refine ⟨true, fun bit member => ?_⟩
    cases bit
    · exact (h (by simp [mixed,yes,member])).elim
    · rfl
  · refine ⟨false, fun bit member => ?_⟩
    cases bit
    · rfl
    · exact (yes member).elim

private theorem boundedCrossing_imp_mixed {n r : Nat} {c : Coloring n}
    (fit : r ≤ n/2) (crossing : boundedCrossing c r) :
    mixedStripColumns (croppedColor (r := r) c) = true := by
  unfold mixedStripColumns
  apply List.all_eq_true.mpr
  intro i hi
  apply Classical.byContradiction
  intro h
  obtain ⟨b, flat⟩ := constant_of_not_mixed h
  have ii := List.mem_range.mp hi
  apply flat_crop_column_excludes_crossing (col := i+1) (b := b) fit (by omega) _ crossing
  intro v hv
  have yy := v.2.isLt
  have vx := v.1.isLt
  have m := flat (readStrip (croppedColor (r := r) c) (i+1) v.2.val)
    (List.mem_map.mpr ⟨v.2.val, List.mem_range.mpr yy, rfl⟩)
  rw [← hv] at m
  simpa [readStrip, vx, yy] using m

open Classical in
/-- Uniform source-square colorings admitting a crossing at radius r
are bounded by the exact no-constant-column census in the crop. -/
theorem square_success_tally (n r : Nat) (fit : r < n/2) (top : n/2+r+1 ≤ n) :
    tally (colorings (translatedSquareSites n r) (fun _ => false))
      (fun c => decide (boundedCrossing (sourceColoring (n := n) r c) r)) ≤
      (2^(2*r+2)-2)^n * 2^(n*n - n*(2*r+2)) := by
  have bound := tally_mono (colorings (translatedSquareSites n r) (fun _ => false))
    (a := fun c => decide (boundedCrossing (sourceColoring (n := n) r c) r))
    (b := fun c => mixedStripColumns (croppedColor (r := r) (sourceColoring (n := n) r c)))
    (fun _ _ h => boundedCrossing_imp_mixed (Nat.le_of_lt fit) (of_decide_eq_true h))
  rw [square_crop_tally n r fit top (fun _ => false) mixedStripColumns] at bound
  have census := tally_grouped_mixed (stripColumns n r) (2*r+2) (by omega)
    (fun _ => false)
    (fun col mem => by
      obtain ⟨i, _, rfl⟩ := List.mem_map.mp mem
      simp [stripColumn])
    (by rw [stripColumns_flatten]; exact StripArm.stripSites_nodup n r)
  rw [stripColumns_flatten, show (stripColumns n r).length = n by simp [stripColumns]] at census
  have eventEq : (fun c => mixedStripColumns (@StripArm.stripColor n r c)) =
      (fun c => (readGrouped (stripColumns n r) c).all mixed) :=
    funext (mixedStripColumns_sites n r)
  rw [eventEq] at bound
  rw [census] at bound
  exact bound

#print axioms square_success_tally

end MO463658.StripCrop
