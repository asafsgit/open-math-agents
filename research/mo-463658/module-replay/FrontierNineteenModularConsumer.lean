module
public import FrontierNineteenModularExample

set_option autoImplicit false
set_option maxRecDepth 45000

namespace MO463658.FrontierCounter.Nineteen

public theorem neighboring_bands_entry_count :
    (bandRRRR4.merged ++ bandRRRR5.merged).length = 512 := by rfl

#print axioms neighboring_bands_entry_count
#print axioms neighboring_bands_verified

end MO463658.FrontierCounter.Nineteen
