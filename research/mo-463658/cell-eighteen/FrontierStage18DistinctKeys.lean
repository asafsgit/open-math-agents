import FrontierVerifiedSeventeen

set_option autoImplicit false

namespace MO463658.FrontierCounter.Twenty

theorem stage18Input_distinct :
    stageRows17.entries.Pairwise (fun a b => (a.1 == b.1) = false) :=
  stage17VerifiedThrough117.distinct

#print axioms stage18Input_distinct

end MO463658.FrontierCounter.Twenty
