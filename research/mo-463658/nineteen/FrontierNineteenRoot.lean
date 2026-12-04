import FrontierNineteenContinuation
import FrontierEighteenRoot

set_option autoImplicit false
set_option maxRecDepth 45000
set_option maxHeartbeats 12000000

namespace MO463658.FrontierCounter.Nineteen
open MO463658.FrontierCounter
open MO463658.FrontierCounter.Eighteen
open MO463658.FrontierCounterGeometry (certificateRectangle)

def certificateStagedNineteen : ReplaySnapshot := advanceNineteen certificateStagedEighteen

theorem certificate_staged_first_nineteen_cells (corner : Bool) :
    ReplayStateEquiv certificateStagedNineteen.restore
      (replayCells 13 ((rectangleCells (certificateRectangle corner)).take 19)
        initialSnapshot.restore) :=
  replay_after_nineteen corner exact_input_link certificate_staged_eighteen_distinct
    (certificate_staged_first_eighteen_cells corner)

theorem certificate_staged_nineteen_distinct : certificateStagedNineteen.Distinct :=
  advance_nineteen_distinct certificateStagedEighteen

theorem certificate_staged_nineteen_state_count :
    certificateStagedNineteen.entries.length = 21696 :=
  advance_nineteen_state_count certificateStagedEighteen

#print axioms certificate_staged_first_nineteen_cells
#print axioms certificate_staged_nineteen_distinct
#print axioms certificate_staged_nineteen_state_count

end MO463658.FrontierCounter.Nineteen
