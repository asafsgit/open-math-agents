import FrontierStage20ReplayChecked
import FrontierCellTwentyWholeSnapshot

set_option autoImplicit false

namespace MO463658.FrontierCounter.Twenty

open MO463658.FrontierCounterGeometry (certificateRectangle)

def stageRows20 := wholeCellTwentySnapshot stageRows19.finished

theorem stage20_correct_from_prefix (corner : Bool)
    (prior : ReplayStateEquiv stageRows16.restore
      (replayCells 13 ((List.range 16).map (cellAt (certificateRectangle corner))) (initial, {}))) :
    ReplayStateEquiv stageRows20.restore
      (replayCells 13 ((List.range 20).map (cellAt (certificateRectangle corner))) (initial, {})) :=
  wholeCellTwenty_from_initial corner stageRows19 stage20InputTableEquality
    (stage19_correct_from_prefix corner prior)

#print axioms stage20_correct_from_prefix

end MO463658.FrontierCounter.Twenty
