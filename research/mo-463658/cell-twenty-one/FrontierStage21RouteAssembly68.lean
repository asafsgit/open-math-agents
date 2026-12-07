import FrontierStage21RouteAssembly64
import FrontierCellTwentyWideRangeJoined
import FrontierStage21Routed064
import FrontierStage21Routed065
import FrontierStage21Routed066
import FrontierStage21Routed067

set_option autoImplicit false
set_option maxRecDepth 75000
set_option maxHeartbeats 30000000

namespace MO463658.FrontierCounter.Twenty

def stage21Routes68 : List (RoutedDepositPacket stage21Cuts) :=
  stage21Routes64 ++ [stage21Routed064, stage21Routed065, stage21Routed066, stage21Routed067]

theorem stage21Routes68_local :
    wideExtendedRows19.flatMap (predecessorDeposits 13 stage21Cell) =
      stage21Routes68.flatMap RoutedDepositPacket.source := by
  simp only [wideExtendedRows16, wideExtendedRows17, wideExtendedRows18, wideExtendedRows19, List.flatMap_append, stage21Routes64_local, stage21Band064, stage21Band065, stage21Band066, stage21Band067,
    stage21Routes68, List.flatMap_cons, List.flatMap_nil, List.append_nil,
    stage21Routed064, stage21Routed065, stage21Routed066, stage21Routed067, RoutedDepositPacket.fromSearch, List.append_assoc]

#print axioms stage21Routes68_local

end MO463658.FrontierCounter.Twenty
