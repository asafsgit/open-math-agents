import FrontierNineteenBandRRRR04
import FrontierNineteenBandRRRR05

set_option autoImplicit false
set_option maxRecDepth 45000

namespace MO463658.FrontierCounter.Nineteen
open MO463658.FrontierCounter

theorem neighboring_bands_verified :
    mergeTallyGroups (bandRRRR4.left ++ bandRRRR5.left)
      (bandRRRR4.right ++ bandRRRR5.right) =
        bandRRRR4.merged ++ bandRRRR5.merged :=
  (BandedTallyMerge.append (by decide) (by decide) bandRRRR4 bandRRRR5).verified

#print axioms neighboring_bands_verified

end MO463658.FrontierCounter.Nineteen

open MO463658.FrontierCounter.Nineteen in
theorem neighboring_bands_entry_count :
    (bandRRRR4.merged ++ bandRRRR5.merged).length = 512 := by rfl
