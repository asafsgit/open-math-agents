import FrontierThirteenRoot
import FrontierSummaryCertificates

open MO463658.FrontierCounter MO463658.FrontierCounter.Thirteen

private def scoreText (s : Scores) : String :=
  s!"⟨{s.side}, {s.corner}⟩"

private def tallyText (t : Tally) : String :=
  let occupied := t.contacts.toList.zipIdx.filter fun (s, _) => s.side != 0 || s.corner != 0
  let entries := occupied.map fun (s, i) => s!"({i}, {scoreText s})"
  if entries.isEmpty then "{ ways := " ++ toString t.ways ++ " }"
  else s!"sparseTally {t.ways} [" ++ String.intercalate ", " entries ++ "]"

private def entriesText (entries : List (Nat × Tally)) : String :=
  "[" ++ String.intercalate ",\n  " (entries.map fun (key, tally) => s!"({key}, {tallyText tally})") ++ "]"

private def depositText : Deposit → String
  | .finished scores => ".finished " ++ scoreText scores
  | .live key ways earned lanes =>
    let ls := lanes.map (fun (i, s) => s!"({i}, {scoreText s})")
    s!".live {key} {ways} {scoreText earned} [" ++ String.intercalate ", " ls ++ "]"

private def depositsText (deposits : List Deposit) : String :=
  "[" ++ String.intercalate ",\n  " (deposits.map depositText) ++ "]"

private def emitSummary (out : IO.FS.Handle) (name : String) (summary : BatchSummary) : IO Unit :=
  out.putStrLn s!"private def {name}_value : BatchSummary := ⟨{scoreText summary.1}, {entriesText summary.2}⟩"

/-- Split already verified predecessor outputs into a balanced summary tree. -/
private def emitCheckedOutputs (out : IO.FS.Handle) (fuel : Nat) (name : String) (first count : Nat)
    (outputs : Array (List Deposit)) : IO BatchSummary := do
  match fuel with
  | 0 => throw (IO.userError "Insufficient summary tree depth")
  | remaining + 1 =>
    if count = 1 then
      let summary := (DepositBatches.batch outputs[first]!).summary
      out.putStrLn s!"private def {name} : DepositBatches := .batch output{first}"
      emitSummary out name summary
      out.putStrLn s!"private theorem {name}_checked : {name}.summary = {name}_value := by cbv <;> rfl"
      return summary
    else
      let split := count / 2
      let leftName := name ++ "L"
      let rightName := name ++ "R"
      let left ← emitCheckedOutputs out remaining leftName first split outputs
      let right ← emitCheckedOutputs out remaining rightName (first + split) (count - split) outputs
      let summary := combineSummaries left right
      out.putStrLn s!"private def {name} : DepositBatches := .combine {leftName} {rightName}"
      emitSummary out name summary
      out.putStrLn s!"private theorem {name}_merge : combineSummaries {leftName}_value {rightName}_value = {name}_value := by cbv <;> rfl"
      out.putStrLn s!"private theorem {name}_checked : {name}.summary = {name}_value :="
      out.putStrLn s!"  DepositBatches.summary_of_children {leftName}_checked {rightName}_checked {name}_merge"
      return summary

private def emitTargetFourteen : IO Unit := do
  let some path ← IO.getEnv "MO_FRONTIER_OUTPUT"
    | throw (IO.userError "Set MO_FRONTIER_OUTPUT to the candidate source path")
  let out ← IO.FS.Handle.mk path .write
  let r : Rectangle := ⟨13, 37, 4, .side⟩
  let i := 13
  let s := certificateStagedThirteen
  out.putStrLn "import FrontierSummaryCertificates"
  out.putStrLn "import FrontierThirteenRoot"
  out.putStrLn "set_option autoImplicit false"
  out.putStrLn "set_option maxRecDepth 45000"
  out.putStrLn "set_option maxHeartbeats 12000000"
  out.putStrLn "namespace MO463658.FrontierCounter"
  out.putStrLn "attribute [local cbv_opaque] Nat.add"
  out.putStrLn "private def sparseTally (ways : Nat) (lanes : List (Nat × Scores)) : Tally :="
  out.putStrLn "  ⟨ways, lanes.foldl (fun scores (lane, score) => scores.setIfInBounds lane score) (Array.replicate 17 {})⟩"
  out.putStrLn "private def rectangle (corner : Bool) : Rectangle := ⟨13, 37, 4, if corner then .corner else .side⟩"
  let entries := s.entries.toArray
  let indices := List.range ((entries.size + 3) / 4)
  let mut outputs := #[]
  for j in indices do
    let input := (entries.extract (4*j) (4*j+4)).toList
    let output := input.flatMap (predecessorDeposits r.width (cellAt r i))
    outputs := outputs.push output
    out.putStrLn s!"private def input{j} : List (Nat × Tally) := {entriesText input}"
    out.putStrLn s!"private def output{j} : List Deposit := {depositsText output}"
    out.putStrLn s!"private theorem checked{j} : input{j}.flatMap (predecessorDeposits 13 (cellAt (rectangle false) 13)) = output{j} := by rfl"
  discard <| emitCheckedOutputs out 17 "target" 0 outputs.size outputs
  out.putStrLn "private theorem target_source : True := by trivial"
  out.putStrLn "end MO463658.FrontierCounter"

#eval emitTargetFourteen
