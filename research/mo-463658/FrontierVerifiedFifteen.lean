import FrontierStage15DepositAssembly
import FrontierStage15LinkedThrough87
import FrontierStage15Bounds

set_option autoImplicit false
set_option maxRecDepth 85000
set_option maxHeartbeats 32000000

namespace MO463658.FrontierCounter.Twenty
open MO463658.FrontierCounterGeometry (certificateRectangle)

def stageRows15 : ReplaySnapshot := stage15Snapshot stage15LinkedThrough87

theorem stage15_correct (corner : Bool) : ReplayStateEquiv stageRows15.restore
    (replayCells 13 ((List.range 15).map (cellAt (certificateRectangle corner))) (initial, {})) :=
  orderedChronological_step corner 14 _ _ (stage14_correct corner)
    (stage15_step_from_prefix stage15_stageExpected stage15LinkedThrough87 corner)

#print axioms stage15_correct
end MO463658.FrontierCounter.Twenty
