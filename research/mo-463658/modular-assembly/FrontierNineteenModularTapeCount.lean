module
public import FrontierNineteenModularOldTape

set_option autoImplicit false
set_option maxRecDepth 45000
set_option maxHeartbeats 12000000

namespace MO463658.FrontierCounter.Nineteen
open MO463658.FrontierCounter

private theorem append_length {lo mid hi : Nat} (midBound : lo ≤ mid) (highBound : mid ≤ hi)
    (left : BandedTallyMerge lo mid) (right : BandedTallyMerge mid hi) :
    (BandedTallyMerge.append midBound highBound left right).merged.length =
      left.merged.length + right.merged.length :=
  List.length_append

public theorem predecessorTape_size : predecessorTape.length = 18048 := by
  rw [← oldBandsMatchPredecessorTape]
  simp only [Eighteen.resultingBands, append_length]
  rfl

#print axioms predecessorTape_size

end MO463658.FrontierCounter.Nineteen
