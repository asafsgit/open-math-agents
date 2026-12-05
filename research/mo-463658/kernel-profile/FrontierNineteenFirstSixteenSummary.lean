module
public import FrontierNineteenUpperLLL
public import FrontierNineteenFirstSixteenSources

set_option autoImplicit false
set_option maxRecDepth 45000

namespace MO463658.FrontierCounter.Nineteen

public theorem first_sixteen_summary_size : targetLLL.summary.2.length = 2712 := by
  rw [targetLLL_checked]
  rfl

#print axioms first_sixteen_summary_size
#print axioms targetLLL_checked
#print axioms verified_sources_LLL

end MO463658.FrontierCounter.Nineteen
