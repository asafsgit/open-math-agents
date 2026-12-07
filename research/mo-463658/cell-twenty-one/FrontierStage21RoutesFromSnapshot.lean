import FrontierStage21RouteAssembly112
import FrontierStage20FullSnapshotChecked

set_option autoImplicit false
set_option maxRecDepth 75000
set_option maxHeartbeats 30000000

namespace MO463658.FrontierCounter.Twenty

open MO463658.FrontierCounterGeometry (certificateRectangle)

theorem stage21Routes_from_snapshot (corner : Bool) :
    snapshotDeposits 13 (cellAt (certificateRectangle corner) 20) stageRows20 =
      stage21Routes112.flatMap RoutedDepositPacket.source := by
  rw [stage21CellAgreement]
  exact stage21Routes112_local

#print axioms stage21Routes_from_snapshot

end MO463658.FrontierCounter.Twenty
