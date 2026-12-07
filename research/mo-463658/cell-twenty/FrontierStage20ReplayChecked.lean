import FrontierStage20InputTableEquality
import FrontierCellTwentyLegacyReplayRules

set_option autoImplicit false

namespace MO463658.FrontierCounter.Twenty

open MO463658.FrontierCounterGeometry (certificateRectangle)

theorem stage20_deposits_from_saved (corner : Bool) :
    snapshotDeposits 13 (cellAt (certificateRectangle corner) 19) stageRows19 =
      allCellTwentyDeposits := by
  exact (congrArg (fun rows =>
    rows.flatMap (predecessorDeposits 13 (cellAt (certificateRectangle corner) 19)))
    stage20InputTableEquality).trans (allCellTwenty_deposits_checked corner)

theorem stage20_replay_from_prefix (corner : Bool)
    (prior : ReplayStateEquiv stageRows16.restore
      (replayCells 13 ((List.range 16).map (cellAt (certificateRectangle corner))) (initial, {}))) :
    ReplayStateEquiv (cellTwentySuccessor stageRows19)
      (replayCells 13 ((List.range 20).map (cellAt (certificateRectangle corner))) (initial, {})) :=
  cellTwentyExtendsPrefix corner stageRows19 stage20InputTableEquality
    (stage19_correct_from_prefix corner prior)

#print axioms stage20_deposits_from_saved
#print axioms stage20_replay_from_prefix

end MO463658.FrontierCounter.Twenty
