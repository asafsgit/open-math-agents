import FrontierStage17Data
import FrontierStage16VerifiedThrough69

set_option autoImplicit false
set_option maxRecDepth 100000
set_option maxHeartbeats 40000000

namespace MO463658.FrontierCounter.Twenty
open MO463658.FrontierCounterGeometry (certificateRectangle)

theorem stage16AdvanceRows60 (prior) :
    (stage16AdvanceFull60 prior).rows = prior.rows ++ stage16FullBandRows60 := rfl

theorem stage16AdvanceRows61 (prior) :
    (stage16AdvanceFull61 prior).rows = prior.rows ++ stage16FullBandRows61 := rfl

theorem stage16AdvanceRows62 (prior) :
    (stage16AdvanceFull62 prior).rows = prior.rows ++ stage16FullBandRows62 := rfl

theorem stage16AdvanceRows63 (prior) :
    (stage16AdvanceFull63 prior).rows = prior.rows ++ stage16FullBandRows63 := rfl

theorem stage16AdvanceRows64 (prior) :
    (stage16AdvanceFull64 prior).rows = prior.rows ++ stage16FullBandRows64 := rfl

theorem stage16AdvanceRows65 (prior) :
    (stage16AdvanceFull65 prior).rows = prior.rows ++ stage16FullBandRows65 := rfl

theorem stage16AdvanceRows66 (prior) :
    (stage16AdvanceFull66 prior).rows = prior.rows ++ stage16FullBandRows66 := rfl

theorem stage16AdvanceRows67 (prior) :
    (stage16AdvanceFull67 prior).rows = prior.rows ++ stage16FullBandRows67 := rfl

theorem stage16AdvanceRows68 (prior) :
    (stage16AdvanceFull68 prior).rows = prior.rows ++ stage16FullBandRows68 := rfl

theorem stage16AdvanceRows69 (prior) :
    (stage16AdvanceFull69 prior).rows = prior.rows ++ stage16FullBandRows69 := rfl

theorem stage17PriorRows69 : stage16VerifiedThrough69.rows = stage16VerifiedThrough59.rows ++ stage16FullBandRows60 ++ stage16FullBandRows61 ++ stage16FullBandRows62 ++ stage16FullBandRows63 ++ stage16FullBandRows64 ++ stage16FullBandRows65 ++ stage16FullBandRows66 ++ stage16FullBandRows67 ++ stage16FullBandRows68 ++ stage16FullBandRows69 := by
  unfold stage16VerifiedThrough69
  rw [stage16AdvanceRows69, stage16AdvanceRows68, stage16AdvanceRows67, stage16AdvanceRows66, stage16AdvanceRows65, stage16AdvanceRows64, stage16AdvanceRows63, stage16AdvanceRows62, stage16AdvanceRows61]
  erw [stage16AdvanceRows60 stage16VerifiedThrough59]
  try simp only [List.append_assoc]

#print axioms stage17PriorRows69


end MO463658.FrontierCounter.Twenty
