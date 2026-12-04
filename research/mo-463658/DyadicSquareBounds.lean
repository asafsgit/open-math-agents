import DyadicSquareUpper
import DyadicSquareLower
import StripWiring

set_option autoImplicit false

namespace MO463658.StripCrop

open MO463658.FiniteExitCounting MO463658.FiniteFiberAssignments MO463658.FrontierDecay
open MO463658.StripWiring

open Classical in
/-- Both logarithmic-radius estimates refer to the same source-square model.
The upper side uses the finite rectangle certificate and wired duality. -/
theorem source_square_logarithmic_tallies
    (wired : WiredComplementaryCrossing) (cert : CoveredContactCounts)
    (n : Nat) (hn : 32768 ≤ n) :
    (2^(dyadicLowerRadius n) *
      tally (colorings (translatedSquareSites n (dyadicLowerRadius n)) (fun _ => false))
        (fun c => decide (boundedCrossing
          (sourceColoring (n := n) (dyadicLowerRadius n) c) (dyadicLowerRadius n))) ≤ 2^(n*n)) ∧
    (n * tally (colorings (translatedSquareSites n (dyadicRadius n)) (fun _ => false))
      (fun c => decide (¬ boundedCrossing
        (sourceColoring (n := n) (dyadicRadius n) c) (dyadicRadius n))) ≤ 263 * 2^(n*n)) := by
  refine ⟨square_success_tally_dyadic n (by omega), square_failure_tally_inverse cert n hn ?_⟩
  have positive : 0 < dyadicRadius n := by unfold dyadicRadius; omega
  generalize e : dyadicRadius n = k at positive ⊢
  cases k with
  | zero => omega
  | succ r =>
    intro color blocked
    apply monochromatic_of_no_strip_crossing (hasWiredObstruction wired) _ _ blocked
    intro v exterior
    exact if_neg exterior

#print axioms source_square_logarithmic_tallies

end MO463658.StripCrop
