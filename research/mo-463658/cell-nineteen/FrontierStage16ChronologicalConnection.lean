import FrontierVerifiedEighteen
import FrontierStage17SourceBlocks
import FrontierStage17PriorRows27
import FrontierStage17PriorRows49
import FrontierStage17PriorRows59
import FrontierStage17PriorRows69
import FrontierStage17PriorRows79
import FrontierStage17PriorRows89
import FrontierStage17PriorRows99

set_option autoImplicit false
set_option maxRecDepth 100000
set_option maxHeartbeats 40000000

namespace MO463658.FrontierCounter.Twenty
open MO463658.FrontierCounterGeometry (certificateRectangle)


theorem stage17ChronologicalRows_eq :
    stageRows16Chronological.entries = stage17SourceRows00 ++ stage17SourceRows05 ++ stage17SourceRows10 ++ stage17SourceRows15 ++ stage17SourceRows20 ++ stage17SourceRows25 ++ stage17SourceRows30 ++ stage17SourceRows35 ++ stage17SourceRows40 ++ stage17SourceRows45 ++ stage17SourceRows50 ++ stage17SourceRows55 ++ stage17SourceRows60 ++ stage17SourceRows65 ++ stage17SourceRows70 ++ stage17SourceRows75 ++ stage17SourceRows80 ++ stage17SourceRows85 ++ stage17SourceRows90 ++ stage17SourceRows95 := by
  change stage16VerifiedThrough99.rows = _
  erw [stage17PriorRows99, stage17PriorRows89, stage17PriorRows79, stage17PriorRows69, stage17PriorRows59, stage17PriorRows49, stage17PriorRows27]
  simp only [stage17SourceRows00, stage17SourceRows05, stage17SourceRows10, stage17SourceRows15, stage17SourceRows20, stage17SourceRows25, stage17SourceRows30, stage17SourceRows35, stage17SourceRows40, stage17SourceRows45, stage17SourceRows50, stage17SourceRows55, stage17SourceRows60, stage17SourceRows65, stage17SourceRows70, stage17SourceRows75, stage17SourceRows80, stage17SourceRows85, stage17SourceRows90, stage17SourceRows95, List.append_assoc]

#print axioms stage17ChronologicalRows_eq



theorem stageRows16Chronological_eq : stageRows16Chronological = stageRows16 := by
  have h : stageRows16Chronological.entries = stageRows16.entries :=
    stage17ChronologicalRows_eq.trans stage17SourceRows_eq.symm
  change stage16VerifiedThrough99.rows = stageRows16.entries at h
  exact congrArg (fun rows => ReplaySnapshot.mk rows ⟨0, 0⟩) h

theorem stage18_correct_chronological (corner : Bool) :
    ReplayStateEquiv stageRows18.restore
      (replayCells 13 ((List.range 18).map (cellAt (certificateRectangle corner))) (initial, {})) := by
  apply stage18_correct_from_prefix corner
  rw [← stageRows16Chronological_eq]
  exact stage16_correct corner

#print axioms stageRows16Chronological_eq
#print axioms stage18_correct_chronological

end MO463658.FrontierCounter.Twenty
