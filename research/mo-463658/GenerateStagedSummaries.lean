import FrontierSummaryCertificates

open MO463658.FrontierCounter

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

private def emitSummary (name : String) (summary : BatchSummary) : IO Unit :=
  IO.println s!"private def {name}_value : BatchSummary := ⟨{scoreText summary.1}, {entriesText summary.2}⟩"

/-- Emit independent proof obligations. The native execution supplies candidate values only. -/
private def emitTree (name : String) (batches : DepositBatches) : IO Unit := do
  match batches with
  | .batch leaves =>
    IO.println s!"private def {name} : DepositBatches := .batch {depositsText leaves}"
    emitSummary name batches.summary
    IO.println s!"private theorem {name}_checked : {name}.summary = {name}_value := by cbv <;> rfl"
  | .combine left right =>
    let leftName := name ++ "L"
    let rightName := name ++ "R"
    emitTree leftName left
    emitTree rightName right
    IO.println s!"private def {name} : DepositBatches := .combine {leftName} {rightName}"
    emitSummary name batches.summary
    IO.println s!"private theorem {name}_merge : combineSummaries {leftName}_value {rightName}_value = {name}_value := by cbv <;> rfl"
    IO.println s!"private theorem {name}_checked : {name}.summary = {name}_value :="
    IO.println s!"  DepositBatches.summary_of_children {leftName}_checked {rightName}_checked {name}_merge"

private def generate (r : Rectangle) (name : String) (leafSize depth : Nat) : IO Unit := do
  IO.println "import FrontierSummaryCertificates"
  IO.println "set_option autoImplicit false"
  IO.println "set_option maxRecDepth 16384"
  IO.println "set_option maxHeartbeats 3000000"
  IO.println "namespace MO463658.FrontierCounter"
  IO.println "attribute [local cbv_opaque] Nat.add"
  IO.println "private def sparseTally (ways : Nat) (lanes : List (Nat × Scores)) : Tally :="
  IO.println "  ⟨ways, lanes.foldl (fun scores (lane, score) => scores.setIfInBounds lane score) (Array.replicate 17 {})⟩"
  let placement := if r.pattern == .side then "side" else "corner"
  IO.println s!"private def pilot : Rectangle := ⟨{r.width}, {r.height}, {r.back}, .{placement}⟩"
  IO.println "private def s0 : ReplaySnapshot := initialSnapshot"
  let mut snapshot := initialSnapshot
  let count := r.width * r.height
  for i in [:count] do
    let raw := snapshotDeposits r.width (cellAt r i) snapshot
    let tree := DepositBatches.split leafSize depth raw
    let label := s!"batch{i}"
    emitTree label tree
    IO.println s!"private def ds{i} : List Deposit := {depositsText raw}"
    IO.println s!"private theorem deposits{i} : snapshotDeposits {r.width} (cellAt pilot {i}) s{i} = ds{i} := by cbv"
    IO.println s!"private theorem split{i} : DepositBatches.split {leafSize} {depth} ds{i} = {label} := by rfl"
    snapshot := summaryAdvance leafSize depth r.width (cellAt r i) snapshot
    IO.println s!"private def s{i+1} : ReplaySnapshot := ⟨{label}_value.2, {scoreText snapshot.finished}⟩"
    IO.println s!"private theorem step{i} : summaryAdvance {leafSize} {depth} {r.width} (cellAt pilot {i}) s{i} = s{i+1} := by"
    IO.println s!"  have h : (DepositBatches.split {leafSize} {depth} (snapshotDeposits {r.width} (cellAt pilot {i}) s{i})).summary = {label}_value := by"
    IO.println s!"    rw [deposits{i}, split{i}, {label}_checked]"
    IO.println "  exact summaryAdvance_of_certificate h"
  let cells := String.intercalate ", " ((List.range count).map fun i => s!"cellAt pilot {i}")
  let steps := String.intercalate ", " ((List.range count).map fun i => s!"step{i}")
  IO.println "private theorem final_snapshot :"
  IO.println s!"    replaySummaries {leafSize} {depth} pilot.width (rectangleCells pilot) initialSnapshot = s{count} := by"
  IO.println s!"  change replaySummaries {leafSize} {depth} {r.width} [{cells}] s0 = s{count}"
  IO.println s!"  simp only [replaySummaries, List.foldl_cons, List.foldl_nil, {steps}]"
  IO.println s!"theorem {name} (corner : Bool) : coordinate corner (counterPure pilot) ="
  IO.println s!"    if corner then {snapshotTotal snapshot true} else {snapshotTotal snapshot false} := by"
  IO.println s!"  rw [← summaryCounter_eq {leafSize} {depth} pilot corner, final_snapshot]"
  IO.println "  cases corner <;> cbv <;> rfl"
  IO.println s!"#print axioms {name}"
  IO.println "end MO463658.FrontierCounter"

#eval generate ⟨3, 5, 1, .side⟩ "certifiedStagedThreeByFive" 3 6
