import FrontierStage16ChronologicalConnection
import FrontierStage20FullSnapshotChecked

set_option autoImplicit false

namespace MO463658.FrontierCounter.Twenty

open MO463658.FrontierCounterGeometry (certificateRectangle)

private theorem chronologicalInput (corner : Bool) :
    ReplayStateEquiv stageRows16.restore
      (replayCells 13 ((List.range 16).map (cellAt (certificateRectangle corner))) (initial, {})) := by
  rw [← stageRows16Chronological_eq]
  exact stage16_correct corner

/-- Reattach the saved nineteenth transition to the replay from the initial state. -/
theorem stage19_correct_chronological (corner : Bool) :
    ReplayStateEquiv stageRows19.restore
      (replayCells 13 ((List.range 19).map (cellAt (certificateRectangle corner))) (initial, {})) :=
  stage19_correct_from_prefix corner (chronologicalInput corner)

/-- Reattach the checked twentieth-cell successor to the original replay. -/
theorem stage20_correct_chronological (corner : Bool) :
    ReplayStateEquiv stageRows20.restore
      (replayCells 13 ((List.range 20).map (cellAt (certificateRectangle corner))) (initial, {})) :=
  stage20_correct_from_prefix corner (chronologicalInput corner)

#print axioms stage19_correct_chronological
#print axioms stage20_correct_chronological

end MO463658.FrontierCounter.Twenty
