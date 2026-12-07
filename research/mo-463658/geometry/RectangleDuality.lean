import RectangleFlux
import SourceLeastDeviationTail

set_option autoImplicit false

namespace MO463658.RectangleDuality

open MO463658
open MO463658.RectangleFlux

/-- If no open horizontal crossing exists, the closed dual edges have a
bottom-to-top crossing, including when all columns are boundary columns. -/
theorem complementary_crossing : StripWiring.WiredComplementaryCrossing := by
  classical
  intro w h opened blocked
  apply Classical.byContradiction
  intro obstructed
  let P (v : WiredVertex) := Reach
    (fun e : {e : RectEdge w h // opened e} => primalSrc e.val)
    (fun e : {e : RectEdge w h // opened e} => primalDst e.val) (.inl false) v
  let Q (v : DualVertex w h) := Reach
    (fun e : {e : RectEdge w h // ¬ opened e} => dualSrc e.val)
    (fun e : {e : RectEdge w h // ¬ opened e} => dualDst e.val) (.inl false) v
  let p (v : WiredVertex) : Int := if P v then 1 else 0
  let q (v : DualVertex w h) : Int := if Q v then 1 else 0
  let a (x y : Nat) := p (wire w x y)
  let b (x y : Nat) : Int :=
    if hx : x < w+1 then
      if hy : y < h+3 then q (packCell (⟨x,hx⟩,⟨y,hy⟩)) else 0
    else 0
  have p_eq (e : RectEdge w h) (he : opened e) : p (primalSrc e) = p (primalDst e) := by
    have linked : P (primalSrc e) ↔ P (primalDst e) :=
      by
      let edge : {f : RectEdge w h // opened f} := ⟨e, he⟩
      exact ⟨fun path => Reach.forward edge path, fun path => Reach.backward edge path⟩
    simp only [p, linked]
  have q_eq (e : RectEdge w h) (he : ¬ opened e) : q (dualSrc e) = q (dualDst e) := by
    have linked : Q (dualSrc e) ↔ Q (dualDst e) :=
      by
      let edge : {f : RectEdge w h // ¬ opened f} := ⟨e, he⟩
      exact ⟨fun path => Reach.forward edge path, fun path => Reach.backward edge path⟩
    simp only [q, linked]
  have pZero : P (.inl false) := .refl
  have qZero : Q (.inl false) := .refl
  have pOne : ¬ P (.inl true) := blocked
  have qOne : ¬ Q (.inl true) := obstructed
  apply no_disjoint_cut_marks w h a b _ _ _ _ _ _
  · intro j _
    simp [a, wire, p, pZero]
  · intro j _
    simp [a, wire, p, pOne]
  · intro x hx
    have bx : x < w+1 := by omega
    simp [b, bx, show 0 < h+3 by omega, packCell, q, qZero]
  · intro x hx
    have bx : x < w+1 := by omega
    simp [b, bx, show h+2 < h+3 by omega, packCell, q, qOne]
  · intro x hx j hj
    have bx : x < w+1 := by omega
    have by0 : j < h+3 := by omega
    have by1 : j+1 < h+3 := by omega
    let e : RectEdge w h := .inl (⟨x,bx⟩,⟨j,hj⟩)
    by_cases he : opened e
    · have equal : a x j = a (x+1) j := p_eq e he
      rw [equal]
    · have lo : b x j = q (dualSrc e) := by
        rw [← pack_src e]
        simp [b, bx, by0, e, cellSrc]
      have hi : b x (j+1) = q (dualDst e) := by
        rw [← pack_dst e]
        simp [b, bx, by1, e, cellDst]
      rw [lo, hi, q_eq e he, Int.sub_self, Int.mul_zero, Int.mul_zero]
  · intro x hx j hj
    have bx : x < w+1 := by omega
    have bx' : x+1 < w+1 := by omega
    have by1 : j+1 < h+3 := by omega
    let e : RectEdge w h := .inr (⟨x,hx⟩,⟨j,hj⟩)
    by_cases he : opened e
    · have equal : a (x+1) j = a (x+1) (j+1) := p_eq e he
      rw [equal]
    · have lo : b x (j+1) = q (dualSrc e) := by
        rw [← pack_src e]
        simp [b, bx, by1, e, cellSrc]
      have hi : b (x+1) (j+1) = q (dualDst e) := by
        rw [← pack_dst e]
        simp [b, bx', by1, e, cellDst]
      rw [lo, hi, q_eq e he, Int.sub_self, Int.mul_zero, Int.mul_zero]

open Classical in
/-- The square fluctuation estimate now requires only the numerical bound
on the two rectangle placements. -/
theorem leastDeviation_logarithmic_tally_of_counter
    (numerical : ∀ kind lane,
      FrontierCounter.coordinate lane (FrontierCounter.counterPure
        (FrontierCounterGeometry.certificateRectangle kind)) ≤
      FrontierCounter.coordinate lane (FrontierCounter.reportedUpper kind)) :
    ∀ m : Nat, ∃ N : Nat, ∀ n : Nat, N ≤ n →
      m * FiniteExitCounting.tally (StripCrop.uniformSquares n)
        (fun c => decide (¬ StripCrop.leastDeviationInRange c 4 2000)) <
          (StripCrop.uniformSquares n).length :=
  StripCrop.leastDeviation_logarithmic_tally complementary_crossing numerical

#print axioms complementary_crossing
#print axioms leastDeviation_logarithmic_tally_of_counter

end MO463658.RectangleDuality
