import FrontierStage17Data
import FrontierStage16VerifiedFiftyBands

set_option autoImplicit false
set_option maxRecDepth 100000
set_option maxHeartbeats 40000000

namespace MO463658.FrontierCounter.Twenty
open MO463658.FrontierCounterGeometry (certificateRectangle)

theorem stage16AdvanceRows28 (prior) :
    (stage16AdvancePrefix28 prior).rows = prior.rows ++ stage16PrefixBandRows28 := rfl

theorem stage16AdvanceRows29 (prior) :
    (stage16AdvancePrefix29 prior).rows = prior.rows ++ stage16PrefixBandRows29 := rfl

theorem stage16AdvanceRows30 (prior) :
    (stage16AdvancePrefix30 prior).rows = prior.rows ++ stage16PrefixBandRows30 := rfl

theorem stage16AdvanceRows31 (prior) :
    (stage16AdvancePrefix31 prior).rows = prior.rows ++ stage16PrefixBandRows31 := rfl

theorem stage16AdvanceRows32 (prior) :
    (stage16AdvancePrefix32 prior).rows = prior.rows ++ stage16PrefixBandRows32 := rfl

theorem stage16AdvanceRows33 (prior) :
    (stage16AdvancePrefix33 prior).rows = prior.rows ++ stage16PrefixBandRows33 := rfl

theorem stage16AdvanceRows34 (prior) :
    (stage16AdvancePrefix34 prior).rows = prior.rows ++ stage16PrefixBandRows34 := rfl

theorem stage16AdvanceRows35 (prior) :
    (stage16AdvancePrefix35 prior).rows = prior.rows ++ stage16PrefixBandRows35 := rfl

theorem stage16AdvanceRows36 (prior) :
    (stage16AdvancePrefix36 prior).rows = prior.rows ++ stage16PrefixBandRows36 := rfl

theorem stage16AdvanceRows37 (prior) :
    (stage16AdvancePrefix37 prior).rows = prior.rows ++ stage16PrefixBandRows37 := rfl

theorem stage16AdvanceRows38 (prior) :
    (stage16AdvancePrefix38 prior).rows = prior.rows ++ stage16PrefixBandRows38 := rfl

theorem stage16AdvanceRows39 (prior) :
    (stage16AdvancePrefix39 prior).rows = prior.rows ++ stage16PrefixBandRows39 := rfl

theorem stage16AdvanceRows40 (prior) :
    (stage16AdvancePrefix40 prior).rows = prior.rows ++ stage16PrefixBandRows40 := rfl

theorem stage16AdvanceRows41 (prior) :
    (stage16AdvancePrefix41 prior).rows = prior.rows ++ stage16PrefixBandRows41 := rfl

theorem stage16AdvanceRows42 (prior) :
    (stage16AdvancePrefix42 prior).rows = prior.rows ++ stage16PrefixBandRows42 := rfl

theorem stage16AdvanceRows43 (prior) :
    (stage16AdvancePrefix43 prior).rows = prior.rows ++ stage16PrefixBandRows43 := rfl

theorem stage16AdvanceRows44 (prior) :
    (stage16AdvancePrefix44 prior).rows = prior.rows ++ stage16PrefixBandRows44 := rfl

theorem stage16AdvanceRows45 (prior) :
    (stage16AdvancePrefix45 prior).rows = prior.rows ++ stage16PrefixBandRows45 := rfl

theorem stage16AdvanceRows46 (prior) :
    (stage16AdvancePrefix46 prior).rows = prior.rows ++ stage16PrefixBandRows46 := rfl

theorem stage16AdvanceRows47 (prior) :
    (stage16AdvancePrefix47 prior).rows = prior.rows ++ stage16PrefixBandRows47 := rfl

theorem stage16AdvanceRows48 (prior) :
    (stage16AdvancePrefix48 prior).rows = prior.rows ++ stage16PrefixBandRows48 := rfl

theorem stage16AdvanceRows49 (prior) :
    (stage16AdvancePrefix49 prior).rows = prior.rows ++ stage16PrefixBandRows49 := rfl

theorem stage17PriorRows49 : stage16VerifiedFiftyBands.rows = stage16VerifiedEarlyBands.rows ++ stage16PrefixBandRows28 ++ stage16PrefixBandRows29 ++ stage16PrefixBandRows30 ++ stage16PrefixBandRows31 ++ stage16PrefixBandRows32 ++ stage16PrefixBandRows33 ++ stage16PrefixBandRows34 ++ stage16PrefixBandRows35 ++ stage16PrefixBandRows36 ++ stage16PrefixBandRows37 ++ stage16PrefixBandRows38 ++ stage16PrefixBandRows39 ++ stage16PrefixBandRows40 ++ stage16PrefixBandRows41 ++ stage16PrefixBandRows42 ++ stage16PrefixBandRows43 ++ stage16PrefixBandRows44 ++ stage16PrefixBandRows45 ++ stage16PrefixBandRows46 ++ stage16PrefixBandRows47 ++ stage16PrefixBandRows48 ++ stage16PrefixBandRows49 := by
  unfold stage16VerifiedFiftyBands
  rw [stage16AdvanceRows49, stage16AdvanceRows48, stage16AdvanceRows47, stage16AdvanceRows46, stage16AdvanceRows45, stage16AdvanceRows44, stage16AdvanceRows43, stage16AdvanceRows42, stage16AdvanceRows41, stage16AdvanceRows40, stage16AdvanceRows39, stage16AdvanceRows38, stage16AdvanceRows37, stage16AdvanceRows36, stage16AdvanceRows35, stage16AdvanceRows34, stage16AdvanceRows33, stage16AdvanceRows32, stage16AdvanceRows31, stage16AdvanceRows30, stage16AdvanceRows29]
  erw [stage16AdvanceRows28 stage16VerifiedEarlyBands]
  try simp only [List.append_assoc]

#print axioms stage17PriorRows49


end MO463658.FrontierCounter.Twenty
