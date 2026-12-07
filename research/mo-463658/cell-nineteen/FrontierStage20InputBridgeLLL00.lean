import FrontierNineteenBandLLL00
import FrontierStage19Output000
import FrontierStage19Output001

set_option autoImplicit false
set_option maxRecDepth 50000
set_option maxHeartbeats 32000000

namespace MO463658.FrontierCounter.Twenty

theorem stage20InputBridgeLLL00 :
    MO463658.FrontierCounter.Nineteen.bandLLL0.merged = Stage19Output.rows000 ++ Stage19Output.rows001 := by
  rfl

#print axioms stage20InputBridgeLLL00

end MO463658.FrontierCounter.Twenty
