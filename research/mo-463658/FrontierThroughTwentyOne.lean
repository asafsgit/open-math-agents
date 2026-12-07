import FrontierThroughTwenty
import FrontierStage21FullSnapshotChecked

set_option autoImplicit false

namespace MO463658.FrontierCounter.Twenty

open MO463658.FrontierCounterGeometry (certificateRectangle)

/-- Relate the checked cell-21 snapshot to the original ordered replay. -/
theorem stage21_correct_chronological (corner : Bool) :
    ReplayStateEquiv stageRows21.restore
      (replayCells 13 ((List.range 21).map (cellAt (certificateRectangle corner))) (initial, {})) :=
  orderedChronological_step corner 20 _ _ (stage20_correct_chronological corner) (stage21_step corner)

#print axioms stage21_correct_chronological

end MO463658.FrontierCounter.Twenty
