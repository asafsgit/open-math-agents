import FrontierStage17Data
import FrontierStage16VerifiedEarlyBands

set_option autoImplicit false
set_option maxRecDepth 100000
set_option maxHeartbeats 40000000

namespace MO463658.FrontierCounter.Twenty
open MO463658.FrontierCounterGeometry (certificateRectangle)

theorem stage16AdvanceRows00 (prior) :
    (stage16AdvancePrefix00 prior).rows = prior.rows ++ stage16PrefixBandRows00 := rfl

theorem stage16AdvanceRows01 (prior) :
    (stage16AdvancePrefix01 prior).rows = prior.rows ++ stage16PrefixBandRows01 := rfl

theorem stage16AdvanceRows02 (prior) :
    (stage16AdvancePrefix02 prior).rows = prior.rows ++ stage16PrefixBandRows02 := rfl

theorem stage16AdvanceRows03 (prior) :
    (stage16AdvancePrefix03 prior).rows = prior.rows ++ stage16PrefixBandRows03 := rfl

theorem stage16AdvanceRows04 (prior) :
    (stage16AdvancePrefix04 prior).rows = prior.rows ++ stage16PrefixBandRows04 := rfl

theorem stage16AdvanceRows05 (prior) :
    (stage16AdvancePrefix05 prior).rows = prior.rows ++ stage16PrefixBandRows05 := rfl

theorem stage16AdvanceRows06 (prior) :
    (stage16AdvancePrefix06 prior).rows = prior.rows ++ stage16PrefixBandRows06 := rfl

theorem stage16AdvanceRows07 (prior) :
    (stage16AdvancePrefix07 prior).rows = prior.rows ++ stage16PrefixBandRows07 := rfl

theorem stage16AdvanceRows08 (prior) :
    (stage16AdvancePrefix08 prior).rows = prior.rows ++ stage16PrefixBandRows08 := rfl

theorem stage16AdvanceRows09 (prior) :
    (stage16AdvancePrefix09 prior).rows = prior.rows ++ stage16PrefixBandRows09 := rfl

theorem stage16AdvanceRows10 (prior) :
    (stage16AdvancePrefix10 prior).rows = prior.rows ++ stage16PrefixBandRows10 := rfl

theorem stage16AdvanceRows11 (prior) :
    (stage16AdvancePrefix11 prior).rows = prior.rows ++ stage16PrefixBandRows11 := rfl

theorem stage16AdvanceRows12 (prior) :
    (stage16AdvancePrefix12 prior).rows = prior.rows ++ stage16PrefixBandRows12 := rfl

theorem stage16AdvanceRows13 (prior) :
    (stage16AdvancePrefix13 prior).rows = prior.rows ++ stage16PrefixBandRows13 := rfl

theorem stage16AdvanceRows14 (prior) :
    (stage16AdvancePrefix14 prior).rows = prior.rows ++ stage16PrefixBandRows14 := rfl

theorem stage16AdvanceRows15 (prior) :
    (stage16AdvancePrefix15 prior).rows = prior.rows ++ stage16PrefixBandRows15 := rfl

theorem stage16AdvanceRows16 (prior) :
    (stage16AdvancePrefix16 prior).rows = prior.rows ++ stage16PrefixBandRows16 := rfl

theorem stage16AdvanceRows17 (prior) :
    (stage16AdvancePrefix17 prior).rows = prior.rows ++ stage16PrefixBandRows17 := rfl

theorem stage16AdvanceRows18 (prior) :
    (stage16AdvancePrefix18 prior).rows = prior.rows ++ stage16PrefixBandRows18 := rfl

theorem stage16AdvanceRows19 (prior) :
    (stage16AdvancePrefix19 prior).rows = prior.rows ++ stage16PrefixBandRows19 := rfl

theorem stage16AdvanceRows20 (prior) :
    (stage16AdvancePrefix20 prior).rows = prior.rows ++ stage16PrefixBandRows20 := rfl

theorem stage16AdvanceRows21 (prior) :
    (stage16AdvancePrefix21 prior).rows = prior.rows ++ stage16PrefixBandRows21 := rfl

theorem stage16AdvanceRows22 (prior) :
    (stage16AdvancePrefix22 prior).rows = prior.rows ++ stage16PrefixBandRows22 := rfl

theorem stage16AdvanceRows23 (prior) :
    (stage16AdvancePrefix23 prior).rows = prior.rows ++ stage16PrefixBandRows23 := rfl

theorem stage16AdvanceRows24 (prior) :
    (stage16AdvancePrefix24 prior).rows = prior.rows ++ stage16PrefixBandRows24 := rfl

theorem stage16AdvanceRows25 (prior) :
    (stage16AdvancePrefix25 prior).rows = prior.rows ++ stage16PrefixBandRows25 := rfl

theorem stage16AdvanceRows26 (prior) :
    (stage16AdvancePrefix26 prior).rows = prior.rows ++ stage16PrefixBandRows26 := rfl

theorem stage16AdvanceRows27 (prior) :
    (stage16AdvancePrefix27 prior).rows = prior.rows ++ stage16PrefixBandRows27 := rfl

theorem stage17PriorRows27 : stage16VerifiedEarlyBands.rows = stage16PrefixBandRows00 ++ stage16PrefixBandRows01 ++ stage16PrefixBandRows02 ++ stage16PrefixBandRows03 ++ stage16PrefixBandRows04 ++ stage16PrefixBandRows05 ++ stage16PrefixBandRows06 ++ stage16PrefixBandRows07 ++ stage16PrefixBandRows08 ++ stage16PrefixBandRows09 ++ stage16PrefixBandRows10 ++ stage16PrefixBandRows11 ++ stage16PrefixBandRows12 ++ stage16PrefixBandRows13 ++ stage16PrefixBandRows14 ++ stage16PrefixBandRows15 ++ stage16PrefixBandRows16 ++ stage16PrefixBandRows17 ++ stage16PrefixBandRows18 ++ stage16PrefixBandRows19 ++ stage16PrefixBandRows20 ++ stage16PrefixBandRows21 ++ stage16PrefixBandRows22 ++ stage16PrefixBandRows23 ++ stage16PrefixBandRows24 ++ stage16PrefixBandRows25 ++ stage16PrefixBandRows26 ++ stage16PrefixBandRows27 := by
  simp only [stage16VerifiedEarlyBands, stage16AdvanceRows00, stage16AdvanceRows01, stage16AdvanceRows02, stage16AdvanceRows03, stage16AdvanceRows04, stage16AdvanceRows05, stage16AdvanceRows06, stage16AdvanceRows07, stage16AdvanceRows08, stage16AdvanceRows09, stage16AdvanceRows10, stage16AdvanceRows11, stage16AdvanceRows12, stage16AdvanceRows13, stage16AdvanceRows14, stage16AdvanceRows15, stage16AdvanceRows16, stage16AdvanceRows17, stage16AdvanceRows18, stage16AdvanceRows19, stage16AdvanceRows20, stage16AdvanceRows21, stage16AdvanceRows22, stage16AdvanceRows23, stage16AdvanceRows24, stage16AdvanceRows25, stage16AdvanceRows26, stage16AdvanceRows27, StagePrefix.empty, List.nil_append, List.append_assoc]

#print axioms stage17PriorRows27


end MO463658.FrontierCounter.Twenty
