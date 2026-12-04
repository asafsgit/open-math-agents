module
public import FrontierRadixAddition

namespace MO463658.FrontierCounter.RadixAddition

-- Cell-19 destination band FrontierNineteenBandRRRR04.lean, key 1794424518684674.
def overlapBase : Nat := 274877906944
def overlapLeft : List Nat := [64424509440, 0, 0, 0, 0, 81604378624, 60129542144, 79456894976, 0, 64424509440, 0, 64424509440, 0, 64424509440, 128849018880, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def overlapRight : List Nat := [32212254720, 0, 0, 0, 0, 40802189312, 30064771072, 23622320128, 0, 64424509440, 0, 32212254720, 0, 32212254720, 64424509440, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
def overlapMerged : List Nat := [96636764160, 0, 0, 0, 0, 122406567936, 90194313216, 103079215104, 0, 128849018880, 0, 96636764160, 0, 96636764160, 193273528320, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]

theorem genuine_overlap :
    decode overlapBase 35 (encode overlapBase overlapLeft + encode overlapBase overlapRight)
      = overlapMerged := by
  have noCarry : ∀ d ∈ List.zipWith (· + ·) overlapLeft overlapRight, d < overlapBase := by
    change ∀ d ∈ [96636764160, 0, 0, 0, 0, 122406567936, 90194313216, 103079215104, 0, 128849018880, 0, 96636764160, 0, 96636764160, 193273528320, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0], d < overlapBase
    simp only [List.mem_cons, List.not_mem_nil, or_false, overlapBase]
    intro d member
    omega
  exact decode_add overlapBase (by decide) overlapLeft overlapRight rfl noCarry

theorem overlap_packed_add :
    encode overlapBase overlapLeft + encode overlapBase overlapRight = 2717252945876452427929213337306340635451007068420891251287268781642306496948855476177832732801078836909713286628989034267825264286889044870609840837774838368432579250487296 := by decide

public theorem overlap_summary :
    decode 274877906944 35 2717252945876452427929213337306340635451007068420891251287268781642306496948855476177832732801078836909713286628989034267825264286889044870609840837774838368432579250487296 = [96636764160, 0, 0, 0, 0, 122406567936, 90194313216, 103079215104, 0, 128849018880, 0, 96636764160, 0, 96636764160, 193273528320, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0] := by
  change decode overlapBase 35 2717252945876452427929213337306340635451007068420891251287268781642306496948855476177832732801078836909713286628989034267825264286889044870609840837774838368432579250487296 = overlapMerged
  rw [← overlap_packed_add]
  exact genuine_overlap

#print axioms genuine_overlap
#print axioms overlap_packed_add

end MO463658.FrontierCounter.RadixAddition
