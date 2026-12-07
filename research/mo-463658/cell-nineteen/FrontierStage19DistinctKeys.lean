import FrontierVerifiedEighteen

set_option autoImplicit false

namespace MO463658.FrontierCounter.Twenty

theorem stage19Input_distinct :
    stageRows18.entries.Pairwise (fun a b => (a.1 == b.1) = false) :=
  stage18VerifiedThrough140.distinct

#print axioms stage19Input_distinct

end MO463658.FrontierCounter.Twenty
