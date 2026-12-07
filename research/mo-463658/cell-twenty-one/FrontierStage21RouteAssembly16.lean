import FrontierStage21RouteAssemblyBase
import FrontierCellTwentyExtensionJoined
import FrontierStage21Routed012
import FrontierStage21Routed013
import FrontierStage21Routed014
import FrontierStage21Routed015

set_option autoImplicit false
set_option maxRecDepth 75000
set_option maxHeartbeats 30000000

namespace MO463658.FrontierCounter.Twenty

def stage21Routes16 : List (RoutedDepositPacket stage21Cuts) :=
  stage21Routes12 ++ [stage21Routed012, stage21Routed013, stage21Routed014, stage21Routed015]

theorem stage21Routes16_local :
    extendedRows15.flatMap (predecessorDeposits 13 stage21Cell) =
      stage21Routes16.flatMap RoutedDepositPacket.source := by
  simp only [extendedRows12, extendedRows13, extendedRows14, extendedRows15, List.flatMap_append, stage21Routes12_local, stage21Band012, stage21Band013, stage21Band014, stage21Band015,
    stage21Routes16, List.flatMap_cons, List.flatMap_nil, List.append_nil,
    stage21Routed012, stage21Routed013, stage21Routed014, stage21Routed015, RoutedDepositPacket.fromSearch, List.append_assoc]

#print axioms stage21Routes16_local

end MO463658.FrontierCounter.Twenty
