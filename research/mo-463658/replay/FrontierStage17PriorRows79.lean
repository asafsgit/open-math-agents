import FrontierStage17Data
import FrontierStage16VerifiedThrough79

set_option autoImplicit false
set_option maxRecDepth 100000
set_option maxHeartbeats 40000000

namespace MO463658.FrontierCounter.Twenty
open MO463658.FrontierCounterGeometry (certificateRectangle)

theorem stage16AdvanceRows70 (prior) :
    (stage16AdvanceFull70 prior).rows = prior.rows ++ stage16FullBandRows70 := rfl

theorem stage16AdvanceRows71 (prior) :
    (stage16AdvanceFull71 prior).rows = prior.rows ++ stage16FullBandRows71 := rfl

theorem stage16AdvanceRows72 (prior) :
    (stage16AdvanceFull72 prior).rows = prior.rows ++ stage16FullBandRows72 := rfl

theorem stage16AdvanceRows73 (prior) :
    (stage16AdvanceFull73 prior).rows = prior.rows ++ stage16FullBandRows73 := rfl

theorem stage16AdvanceRows74 (prior) :
    (stage16AdvanceFull74 prior).rows = prior.rows ++ stage16FullBandRows74 := rfl

theorem stage16AdvanceRows75 (prior) :
    (stage16AdvanceFull75 prior).rows = prior.rows ++ stage16FullBandRows75 := rfl

theorem stage16AdvanceRows76 (prior) :
    (stage16AdvanceFull76 prior).rows = prior.rows ++ stage16FullBandRows76 := rfl

theorem stage16AdvanceRows77 (prior) :
    (stage16AdvanceFull77 prior).rows = prior.rows ++ stage16FullBandRows77 := rfl

theorem stage16AdvanceRows78 (prior) :
    (stage16AdvanceFull78 prior).rows = prior.rows ++ stage16FullBandRows78 := rfl

theorem stage16AdvanceRows79 (prior) :
    (stage16AdvanceFull79 prior).rows = prior.rows ++ stage16FullBandRows79 := rfl

theorem stage17PriorRows79 : stage16VerifiedThrough79.rows = stage16VerifiedThrough69.rows ++ stage16FullBandRows70 ++ stage16FullBandRows71 ++ stage16FullBandRows72 ++ stage16FullBandRows73 ++ stage16FullBandRows74 ++ stage16FullBandRows75 ++ stage16FullBandRows76 ++ stage16FullBandRows77 ++ stage16FullBandRows78 ++ stage16FullBandRows79 := by
  unfold stage16VerifiedThrough79
  rw [stage16AdvanceRows79, stage16AdvanceRows78, stage16AdvanceRows77, stage16AdvanceRows76, stage16AdvanceRows75, stage16AdvanceRows74, stage16AdvanceRows73, stage16AdvanceRows72, stage16AdvanceRows71]
  erw [stage16AdvanceRows70 stage16VerifiedThrough69]
  try simp only [List.append_assoc]

#print axioms stage17PriorRows79


end MO463658.FrontierCounter.Twenty
