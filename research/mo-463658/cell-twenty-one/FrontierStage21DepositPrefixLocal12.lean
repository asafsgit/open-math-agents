import FrontierCellTwentyExtensionJoined
import FrontierStage21Band000
import FrontierStage21Band001
import FrontierStage21Band002
import FrontierStage21Band003
import FrontierStage21Band004
import FrontierStage21Band005
import FrontierStage21Band006
import FrontierStage21Band007
import FrontierStage21Band008
import FrontierStage21Band009
import FrontierStage21Band010
import FrontierStage21Band011

set_option autoImplicit false
set_option maxRecDepth 80000
set_option maxHeartbeats 32000000

namespace MO463658.FrontierCounter.Twenty

def stage21DepositPrefix12 := TwentyOne.pilotDeposits ++ stage21BandDeposits000 ++ stage21BandDeposits001 ++ stage21BandDeposits002 ++ stage21BandDeposits003 ++ stage21BandDeposits004 ++ stage21BandDeposits005 ++ stage21BandDeposits006 ++ stage21BandDeposits007 ++ stage21BandDeposits008 ++ stage21BandDeposits009 ++ stage21BandDeposits010 ++ stage21BandDeposits011

theorem stage21DepositPrefix12_local :
    extendedRows11.flatMap (predecessorDeposits 13 stage21Cell) =
    stage21DepositPrefix12 := by
  have pilot : TwentyOne.pilotInputs.flatMap (predecessorDeposits 13 stage21Cell) =
      TwentyOne.pilotDeposits := TwentyOne.pilotDeposits_checked false
  simp only [extendedRows00, extendedRows01, extendedRows02, extendedRows03, extendedRows04, extendedRows05, extendedRows06, extendedRows07, extendedRows08, extendedRows09, extendedRows10, extendedRows11, List.flatMap_append, pilot, stage21Band000, stage21Band001, stage21Band002, stage21Band003, stage21Band004, stage21Band005, stage21Band006, stage21Band007, stage21Band008, stage21Band009, stage21Band010, stage21Band011, stage21DepositPrefix12]

#print axioms stage21DepositPrefix12_local

end MO463658.FrontierCounter.Twenty
