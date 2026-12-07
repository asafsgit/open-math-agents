import FrontierStage17Data
import FrontierStage16VerifiedThrough89

set_option autoImplicit false
set_option maxRecDepth 100000
set_option maxHeartbeats 40000000

namespace MO463658.FrontierCounter.Twenty
open MO463658.FrontierCounterGeometry (certificateRectangle)

theorem stage16AdvanceRows80 (prior) :
    (stage16AdvanceFull80 prior).rows = prior.rows ++ stage16FullBandRows80 := rfl

theorem stage16AdvanceRows81 (prior) :
    (stage16AdvanceFull81 prior).rows = prior.rows ++ stage16FullBandRows81 := rfl

theorem stage16AdvanceRows82 (prior) :
    (stage16AdvanceFull82 prior).rows = prior.rows ++ stage16FullBandRows82 := rfl

theorem stage16AdvanceRows83 (prior) :
    (stage16AdvanceFull83 prior).rows = prior.rows ++ stage16FullBandRows83 := rfl

theorem stage16AdvanceRows84 (prior) :
    (stage16AdvanceFull84 prior).rows = prior.rows ++ stage16FullBandRows84 := rfl

theorem stage16AdvanceRows85 (prior) :
    (stage16AdvanceFull85 prior).rows = prior.rows ++ stage16FullBandRows85 := rfl

theorem stage16AdvanceRows86 (prior) :
    (stage16AdvanceFull86 prior).rows = prior.rows ++ stage16FullBandRows86 := rfl

theorem stage16AdvanceRows87 (prior) :
    (stage16AdvanceFull87 prior).rows = prior.rows ++ stage16FullBandRows87 := rfl

theorem stage16AdvanceRows88 (prior) :
    (stage16AdvanceFull88 prior).rows = prior.rows ++ stage16FullBandRows88 := rfl

theorem stage16AdvanceRows89 (prior) :
    (stage16AdvanceFull89 prior).rows = prior.rows ++ stage16FullBandRows89 := rfl

theorem stage17PriorRows89 : stage16VerifiedThrough89.rows = stage16VerifiedThrough79.rows ++ stage16FullBandRows80 ++ stage16FullBandRows81 ++ stage16FullBandRows82 ++ stage16FullBandRows83 ++ stage16FullBandRows84 ++ stage16FullBandRows85 ++ stage16FullBandRows86 ++ stage16FullBandRows87 ++ stage16FullBandRows88 ++ stage16FullBandRows89 := by
  unfold stage16VerifiedThrough89
  rw [stage16AdvanceRows89, stage16AdvanceRows88, stage16AdvanceRows87, stage16AdvanceRows86, stage16AdvanceRows85, stage16AdvanceRows84, stage16AdvanceRows83, stage16AdvanceRows82, stage16AdvanceRows81]
  erw [stage16AdvanceRows80 stage16VerifiedThrough79]
  try simp only [List.append_assoc]

#print axioms stage17PriorRows89


end MO463658.FrontierCounter.Twenty
