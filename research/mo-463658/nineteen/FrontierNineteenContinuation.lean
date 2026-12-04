import FrontierNineteenTransition
import FrontierElevenJoin

set_option autoImplicit false
set_option maxRecDepth 45000
set_option maxHeartbeats 12000000

namespace MO463658.FrontierCounter.Nineteen
open MO463658.FrontierCounter
open MO463658.FrontierCounterGeometry (certificateRectangle)

def advanceNineteen (previous : ReplaySnapshot) : ReplaySnapshot :=
  ⟨target_value.2, previous.finished.add target_value.1⟩

theorem replay_after_nineteen (corner : Bool) {previous : ReplaySnapshot}
    (entries : previous.entries = target_inputs)
    (distinct : previous.Distinct)
    (replay : ReplayStateEquiv previous.restore
      (replayCells 13 ((rectangleCells (certificateRectangle corner)).take 18)
        initialSnapshot.restore)) :
    ReplayStateEquiv (advanceNineteen previous).restore
      (replayCells 13 ((rectangleCells (certificateRectangle corner)).take 19)
        initialSnapshot.restore) :=
  certificate_first_nineteen_of_summary corner distinct replay
    ((congrArg
      (fun input => input.flatMap (predecessorDeposits 13 (cellAt (certificateRectangle false) 18)))
      entries).trans target_source)
    target_checked

theorem advance_nineteen_distinct (previous : ReplaySnapshot) : (advanceNineteen previous).Distinct :=
  certificate_summary_distinct target_checked _

private theorem bandLengthAppend {lo mid hi : Nat} (hm : lo ≤ mid) (hu : mid ≤ hi)
    (left : BandedTallyMerge lo mid) (right : BandedTallyMerge mid hi) :
    (BandedTallyMerge.append hm hu left right).merged.length =
      left.merged.length + right.merged.length :=
  List.length_append

theorem advance_nineteen_state_count (previous : ReplaySnapshot) :
    (advanceNineteen previous).entries.length = 21696 := by
  change rootBands.merged.length = _
  simp only [rootBands, bandLengthAppend]
  rfl

#print axioms replay_after_nineteen
#print axioms advance_nineteen_distinct
#print axioms advance_nineteen_state_count

end MO463658.FrontierCounter.Nineteen
