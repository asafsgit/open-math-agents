module
public import Lean.Elab.Tactic

open Lean Elab Tactic Meta

/-- Build a reflexivity proof and let the kernel check its definitional equality. -/
elab "kernel_rfl" : tactic => withMainContext do
  let goal ← getMainGoal
  let type ← instantiateMVars (← goal.getType)
  unless type.isAppOfArity ``Eq 3 do
    throwError "kernel_rfl expects an equality goal"
  let right := type.getAppArgs[2]!
  let proof ← mkAppM ``Eq.refl #[right]
  goal.assign proof
  replaceMainGoal []
