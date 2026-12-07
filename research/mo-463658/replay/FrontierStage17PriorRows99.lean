import FrontierStage17Data
import FrontierStage16VerifiedThrough99

set_option autoImplicit false
set_option maxRecDepth 100000
set_option maxHeartbeats 40000000

namespace MO463658.FrontierCounter.Twenty
open MO463658.FrontierCounterGeometry (certificateRectangle)

theorem stage16AdvanceRows90 (prior) :
    (stage16AdvanceFull90 prior).rows = prior.rows ++ stage16FullBandRows90 := rfl

theorem stage16AdvanceRows91 (prior) :
    (stage16AdvanceFull91 prior).rows = prior.rows ++ stage16FullBandRows91 := rfl

theorem stage16AdvanceRows92 (prior) :
    (stage16AdvanceFull92 prior).rows = prior.rows ++ stage16FullBandRows92 := rfl

theorem stage16AdvanceRows93 (prior) :
    (stage16AdvanceFull93 prior).rows = prior.rows ++ stage16FullBandRows93 := rfl

theorem stage16AdvanceRows94 (prior) :
    (stage16AdvanceFull94 prior).rows = prior.rows ++ stage16FullBandRows94 := rfl

theorem stage16AdvanceRows95 (prior) :
    (stage16AdvanceFull95 prior).rows = prior.rows ++ stage16FullBandRows95 := rfl

theorem stage16AdvanceRows96 (prior) :
    (stage16AdvanceFull96 prior).rows = prior.rows ++ stage16FullBandRows96 := rfl

theorem stage16AdvanceRows97 (prior) :
    (stage16AdvanceFull97 prior).rows = prior.rows ++ stage16FullBandRows97 := rfl

theorem stage16AdvanceRows98 (prior) :
    (stage16AdvanceFull98 prior).rows = prior.rows ++ stage16FullBandRows98 := rfl

theorem stage16AdvanceRows99 (prior) :
    (stage16AdvanceFull99 prior).rows = prior.rows ++ stage16FullBandRows99 := rfl

theorem stage17PriorRows99 : stage16VerifiedThrough99.rows = stage16VerifiedThrough89.rows ++ stage16FullBandRows90 ++ stage16FullBandRows91 ++ stage16FullBandRows92 ++ stage16FullBandRows93 ++ stage16FullBandRows94 ++ stage16FullBandRows95 ++ stage16FullBandRows96 ++ stage16FullBandRows97 ++ stage16FullBandRows98 ++ stage16FullBandRows99 := by
  unfold stage16VerifiedThrough99
  rw [stage16AdvanceRows99, stage16AdvanceRows98, stage16AdvanceRows97, stage16AdvanceRows96, stage16AdvanceRows95, stage16AdvanceRows94, stage16AdvanceRows93, stage16AdvanceRows92, stage16AdvanceRows91]
  erw [stage16AdvanceRows90 stage16VerifiedThrough89]
  try simp only [List.append_assoc]

#print axioms stage17PriorRows99


end MO463658.FrontierCounter.Twenty
