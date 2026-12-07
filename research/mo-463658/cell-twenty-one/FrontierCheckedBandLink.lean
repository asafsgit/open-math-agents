import FrontierMergedPackets
import FrontierTreeKeys

set_option autoImplicit false

namespace MO463658.FrontierCounter.Twenty

/-- Attach one band using its checked deposits, tallies and key order. -/
def StagePrefix.withCheckedDeposits
    (width : Nat) (cell : Cell) (snapshot : ReplaySnapshot)
    (inputDistinct : snapshot.entries.Pairwise (fun a b => (a.1 == b.1) = false))
    (lo hi : Nat) (prior : StagePrefix (StageTable width cell snapshot) lo)
    (bounds : lo ≤ hi) (deposits : List Deposit) (rows : List (Nat × Tally))
    (filtered : (snapshotDeposits width cell snapshot).filter (keepBand lo hi) = deposits)
    (inBand : rows.all (fun row => decide (lo ≤ row.1 ∧ row.1 < hi)) = true)
    (agrees : prefixValuesAgree deposits rows = true)
    (complete : sameDestinationKeys (liveDestinationKeys deposits) (rows.map Prod.fst) = true)
    (ordered : increasingKeys (rows.map Prod.fst) = true) :
    StagePrefix (StageTable width cell snapshot) hi := by
  have checked := stageBandCertificate width cell snapshot inputDistinct lo hi
    deposits rows filtered inBand agrees complete
  have distinct := (List.pairwise_map.mp (increasingKeys_sound ordered)).imp
    (fun lt => beq_eq_false_iff_ne.mpr (Nat.ne_of_lt lt))
  exact prior.withBand bounds rows inBand checked.1 checked.2 distinct

#print axioms StagePrefix.withCheckedDeposits

end MO463658.FrontierCounter.Twenty
