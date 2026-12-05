module
public import FrontierNineteenUpperLL
public import FrontierNineteenFirstThirtyTwoSources

set_option autoImplicit false
set_option maxRecDepth 45000

namespace MO463658.FrontierCounter.Nineteen

public theorem first_thirty_two_summary_size : targetLL.summary.2.length = 5424 := by
  rw [targetLL_checked]
  rfl

#print axioms first_thirty_two_summary_size
#print axioms targetLL_checked
#print axioms verified_sources_LL

end MO463658.FrontierCounter.Nineteen
