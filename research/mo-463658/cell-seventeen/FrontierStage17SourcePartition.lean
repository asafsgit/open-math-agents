import FrontierStage17SourceBlocks

set_option autoImplicit false
set_option maxRecDepth 100000
set_option maxHeartbeats 40000000

namespace MO463658.FrontierCounter.Twenty

def stageRows16 : ReplaySnapshot := ⟨
    stage17SourceRows00 ++
    stage17SourceRows05 ++
    stage17SourceRows10 ++
    stage17SourceRows15 ++
    stage17SourceRows20 ++
    stage17SourceRows25 ++
    stage17SourceRows30 ++
    stage17SourceRows35 ++
    stage17SourceRows40 ++
    stage17SourceRows45 ++
    stage17SourceRows50 ++
    stage17SourceRows55 ++
    stage17SourceRows60 ++
    stage17SourceRows65 ++
    stage17SourceRows70 ++
    stage17SourceRows75 ++
    stage17SourceRows80 ++
    stage17SourceRows85 ++
    stage17SourceRows90 ++
    stage17SourceRows95,
    ⟨0, 0⟩⟩

theorem stage17SourceRows_eq : stageRows16.entries =
    stage17SourceRows00 ++
    stage17SourceRows05 ++
    stage17SourceRows10 ++
    stage17SourceRows15 ++
    stage17SourceRows20 ++
    stage17SourceRows25 ++
    stage17SourceRows30 ++
    stage17SourceRows35 ++
    stage17SourceRows40 ++
    stage17SourceRows45 ++
    stage17SourceRows50 ++
    stage17SourceRows55 ++
    stage17SourceRows60 ++
    stage17SourceRows65 ++
    stage17SourceRows70 ++
    stage17SourceRows75 ++
    stage17SourceRows80 ++
    stage17SourceRows85 ++
    stage17SourceRows90 ++
    stage17SourceRows95 := rfl

theorem stage17Detached_input_keys :
    stageRows16.entries.Pairwise (fun a b => (a.1 == b.1) = false) := by
  have sorted := increasingKeys_sound (keys := stageRows16.entries.map Prod.fst) rfl
  exact (List.pairwise_map.mp sorted).imp (fun lt =>
    beq_eq_false_iff_ne.mpr (Nat.ne_of_lt lt))

#print axioms stage17Detached_input_keys

end MO463658.FrontierCounter.Twenty
