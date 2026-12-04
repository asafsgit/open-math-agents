import FrontierThirteenRoot

set_option autoImplicit false
set_option maxRecDepth 4096

namespace MO463658.FrontierCounter
open MO463658.FrontierCounter.Thirteen

/-- Extend both checked thirteen-cell prefixes by the same local transition. -/
theorem certificate_first_fourteen_of_summary (corner : Bool) {tree : DepositBatches}
    {summary : BatchSummary}
    (source : snapshotDeposits 13 (cellAt (certificateRectangle false) 13) certificateStagedThirteen =
      tree.deposits)
    (checked : tree.summary = summary) :
    ReplayStateEquiv
      (⟨summary.2, certificateStagedThirteen.finished.add summary.1⟩ : ReplaySnapshot).restore
      (replayCells 13 ((rectangleCells (certificateRectangle corner)).take 14)
        initialSnapshot.restore) := by
  have next := summary_step_of_checked certificate_staged_thirteen_distinct source checked
  have cellEq : cellAt (certificateRectangle false) 13 = cellAt (certificateRectangle corner) 13 := by
    cases corner <;> rfl
  rw [cellEq] at next
  have cells : (rectangleCells (certificateRectangle corner)).take 14 =
      (rectangleCells (certificateRectangle corner)).take 13 ++ [cellAt (certificateRectangle corner) 13] := by
    cases corner <;> rfl
  rw [cells]
  exact append_replay_of_summary (width := 13) (cell := cellAt (certificateRectangle corner) 13)
    (earlier := (rectangleCells (certificateRectangle corner)).take 13)
    (initial := initialSnapshot) (previous := certificateStagedThirteen)
    (next := ⟨summary.2, certificateStagedThirteen.finished.add summary.1⟩)
    (certificate_staged_first_thirteen_cells corner) next

#print axioms certificate_first_fourteen_of_summary

end MO463658.FrontierCounter
