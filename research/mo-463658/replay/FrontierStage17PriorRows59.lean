import FrontierStage17Data
import FrontierStage16VerifiedThrough59

set_option autoImplicit false
set_option maxRecDepth 100000
set_option maxHeartbeats 40000000

namespace MO463658.FrontierCounter.Twenty
open MO463658.FrontierCounterGeometry (certificateRectangle)

theorem stage16AdvanceRows50 (prior) :
    (stage16AdvanceFull50 prior).rows = prior.rows ++ stage16FullBandRows50 := rfl

theorem stage16AdvanceRows51 (prior) :
    (stage16AdvanceFull51 prior).rows = prior.rows ++ stage16FullBandRows51 := rfl

theorem stage16AdvanceRows52 (prior) :
    (stage16AdvanceFull52 prior).rows = prior.rows ++ stage16FullBandRows52 := rfl

theorem stage16AdvanceRows53 (prior) :
    (stage16AdvanceFull53 prior).rows = prior.rows ++ stage16FullBandRows53 := rfl

theorem stage16AdvanceRows54 (prior) :
    (stage16AdvanceFull54 prior).rows = prior.rows ++ stage16FullBandRows54 := rfl

theorem stage16AdvanceRows55 (prior) :
    (stage16AdvanceFull55 prior).rows = prior.rows ++ stage16FullBandRows55 := rfl

theorem stage16AdvanceRows56 (prior) :
    (stage16AdvanceFull56 prior).rows = prior.rows ++ stage16FullBandRows56 := rfl

theorem stage16AdvanceRows57 (prior) :
    (stage16AdvanceFull57 prior).rows = prior.rows ++ stage16FullBandRows57 := rfl

theorem stage16AdvanceRows58 (prior) :
    (stage16AdvanceFull58 prior).rows = prior.rows ++ stage16FullBandRows58 := rfl

theorem stage16AdvanceRows59 (prior) :
    (stage16AdvanceFull59 prior).rows = prior.rows ++ stage16FullBandRows59 := rfl

theorem stage17PriorRows59 : stage16VerifiedThrough59.rows = stage16VerifiedFiftyBands.rows ++ stage16FullBandRows50 ++ stage16FullBandRows51 ++ stage16FullBandRows52 ++ stage16FullBandRows53 ++ stage16FullBandRows54 ++ stage16FullBandRows55 ++ stage16FullBandRows56 ++ stage16FullBandRows57 ++ stage16FullBandRows58 ++ stage16FullBandRows59 := by
  unfold stage16VerifiedThrough59
  rw [stage16AdvanceRows59, stage16AdvanceRows58, stage16AdvanceRows57, stage16AdvanceRows56, stage16AdvanceRows55, stage16AdvanceRows54, stage16AdvanceRows53, stage16AdvanceRows52, stage16AdvanceRows51]
  erw [stage16AdvanceRows50 stage16VerifiedFiftyBands]
  try simp only [List.append_assoc]

#print axioms stage17PriorRows59


end MO463658.FrontierCounter.Twenty
