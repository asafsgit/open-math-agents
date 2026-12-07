import FrontierStage21RoutedPrefix12

set_option autoImplicit false
set_option maxRecDepth 75000
set_option maxHeartbeats 30000000

namespace MO463658.FrontierCounter.Twenty

theorem stage21Routes12_local :
    extendedRows11.flatMap (predecessorDeposits 13 stage21Cell) =
      stage21Routes12.flatMap RoutedDepositPacket.source :=
  stage21DepositPrefix12_local.trans stage21Routes12_source

#print axioms stage21Routes12_local

end MO463658.FrontierCounter.Twenty
