import FrontierFourteenUpperL
import FrontierFourteenUpperR
import FrontierFourteenJoin

set_option autoImplicit false
set_option maxHeartbeats 12000000
set_option maxRecDepth 45000

namespace MO463658.FrontierCounter.Fourteen
open MO463658.FrontierCounter MO463658.FrontierCounter.Thirteen

/-- The independent batches exhaust the actual checked thirteen-cell snapshot. -/
theorem certificate_fourteen_deposits_from_prefix :
    snapshotDeposits 13 (cellAt (certificateRectangle false) 13) certificateStagedThirteen =
      (DepositBatches.combine targetL targetR).deposits := by
  have entryEq : certificateStagedThirteen.entries = targetL_inputs ++ targetR_inputs := by rfl
  rw [snapshotDeposits, entryEq]
  exact DepositBatches.source_of_children targetL_source targetR_source

#print axioms certificate_fourteen_deposits_from_prefix

end MO463658.FrontierCounter.Fourteen
