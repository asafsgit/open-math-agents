import FrontierStage17BoundsRule

set_option autoImplicit false
set_option maxRecDepth 100000
set_option maxHeartbeats 40000000

namespace MO463658.FrontierCounter.Twenty
open MO463658.FrontierCounterGeometry (certificateRectangle)

def Stage17Table : Counts := StageTable 13 stage17Cell stageRows16

def extendStage17Band {lo hi : Nat} (prior : StagePrefix Stage17Table lo)
    (ordered : lo ≤ hi)
    (selected : List Deposit) (rows : List (Nat × Tally))
    (selection : (snapshotDeposits 13 stage17Cell stageRows16).filter
         (keepBand lo hi) = selected)
    (inBand : rows.all (fun row => decide (lo ≤ row.1 ∧ row.1 < hi)) = true)
    (values : prefixValuesAgree selected rows = true)
    (support : sameDestinationKeys (liveDestinationKeys selected) (rows.map Prod.fst) = true)
    (increasing : increasingKeys (rows.map Prod.fst) = true) : StagePrefix Stage17Table hi := by
  have expected := stageBandCertificate 13 stage17Cell
    stageRows16 stage16VerifiedThrough99.distinct lo hi selected rows selection inBand values support
  have distinct := (List.pairwise_map.mp (increasingKeys_sound increasing)).imp
    (fun lt => beq_eq_false_iff_ne.mpr (Nat.ne_of_lt lt))
  exact prior.withBand ordered rows inBand expected.1 expected.2 distinct

#print axioms extendStage17Band

end MO463658.FrontierCounter.Twenty
