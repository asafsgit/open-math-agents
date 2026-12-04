import FrontierCounterGeometry
import FrontierSummaryCertificates

set_option autoImplicit false
set_option maxRecDepth 4096

namespace MO463658.FrontierCounter
open MO463658.FrontierCounterGeometry (certificateRectangle)

/-- Extend both checked 20-cell prefixes by the common transition at cell 21. -/
theorem certificate_first_step_021_of_summary (corner : Bool) {tree : DepositBatches}
    {summary : BatchSummary} {previous : ReplaySnapshot}
    (previousDistinct : previous.Distinct)
    (previousReplay : ReplayStateEquiv previous.restore
      (replayCells 13 ((rectangleCells (certificateRectangle corner)).take 20)
        initialSnapshot.restore))
    (source : snapshotDeposits 13 (cellAt (certificateRectangle false) 20) previous =
      tree.deposits)
    (checked : tree.summary = summary) :
    ReplayStateEquiv
      (⟨summary.2, previous.finished.add summary.1⟩ : ReplaySnapshot).restore
      (replayCells 13 ((rectangleCells (certificateRectangle corner)).take 21)
        initialSnapshot.restore) := by
  have next := summary_step_of_checked previousDistinct source checked
  have cellEq : cellAt (certificateRectangle false) 20 = cellAt (certificateRectangle corner) 20 := by
    cases corner <;> rfl
  rw [cellEq] at next
  have cells : (rectangleCells (certificateRectangle corner)).take 21 =
      (rectangleCells (certificateRectangle corner)).take 20 ++ [cellAt (certificateRectangle corner) 20] := by
    cases corner <;> rfl
  rw [cells]
  exact append_replay_of_summary (width := 13) (cell := cellAt (certificateRectangle corner) 20)
    (earlier := (rectangleCells (certificateRectangle corner)).take 20)
    (initial := initialSnapshot) (previous := previous)
    (next := ⟨summary.2, previous.finished.add summary.1⟩)
    previousReplay next

#print axioms certificate_first_step_021_of_summary

end MO463658.FrontierCounter
