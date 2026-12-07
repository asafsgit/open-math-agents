import FrontierNumericalReplay
import FrontierCounterGeometry

open MO463658.FrontierCounter
open MO463658.FrontierCounterGeometry (certificateRectangle)

private def rowLine : Nat × Tally → String
  | (key, row) =>
      let nonzero := row.contacts.toList.zipIdx.filter (fun (s, _) => s.side != 0 || s.corner != 0)
      let contacts := nonzero.map (fun (s, i) => s!"{i},{s.side},{s.corner}")
      s!"{key}\t{row.ways}\t{String.intercalate ";" contacts}"

private def depositLine : Deposit → String
  | .finished earned => s!"finished\t{earned.side}\t{earned.corner}"
  | .live key ways earned lanes =>
      let fields := lanes.map (fun (i, s) => s!"{i},{s.side},{s.corner}")
      s!"live\t{key}\t{ways}\t{earned.side}\t{earned.corner}\t{String.intercalate ";" fields}"

private def saveRows (path : System.FilePath) (state : Counts × Scores) : IO Unit :=
  IO.FS.withFile path .write fun file => do
    file.putStrLn s!"finished\t{state.2.side}\t{state.2.corner}"
    for row in state.1.toList.mergeSort (fun a b => a.1 ≤ b.1) do
      file.putStrLn (rowLine row)

def runCellDiagnostic (args : List String) : IO Unit := do
  let [cellIndex, before, deposits, after] := args
    | throw (IO.userError "expected the cell index and paths for inputs, deposits and outputs")
  let some index := cellIndex.toNat?
    | throw (IO.userError "expected a natural-number cell index")
  let rect := certificateRectangle false
  let mut state := (initial, ({} : Scores))
  for i in [:index] do
    state := advanceCell 13 (cellAt rect i) state.1 state.2
  saveRows before state
  let cell := cellAt rect index
  IO.FS.withFile deposits .write fun file => do
    for row in state.1.toList.mergeSort (fun a b => a.1 ≤ b.1) do
      for deposit in predecessorDeposits 13 cell row do
        file.putStrLn (depositLine deposit)
  saveRows after (advanceCell 13 cell state.1 state.2)

#eval runCellDiagnostic ["21", "current/run-1554/cell22-input.tsv",
  "current/run-1554/cell22-deposits.tsv", "current/run-1554/cell22-output.tsv"]
