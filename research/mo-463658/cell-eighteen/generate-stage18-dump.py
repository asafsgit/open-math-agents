"""Prepare a diagnostic for cell 18 from the saved cell-17 bands."""
from pathlib import Path
import sys

root = Path(sys.argv[1])
imports = '\n'.join(f'import FrontierStage17OutputAudit{i:02}' for i in range(118))
rows = ' ++\n  '.join(f'Stage17OutputAudit.rows{i:02}' for i in range(118))
(root / 'DumpStage18Deposits.lean').write_text(f'''{imports}
import FrontierNumericalReplay

set_option maxHeartbeats 0
open MO463658.FrontierCounter MO463658.FrontierCounter.Twenty
open MO463658.FrontierCounterGeometry (certificateRectangle)

private def savedRows : List (Nat × Tally) :=
  {rows}

private def dump : IO Unit := do
  let prior : ReplaySnapshot := ⟨savedRows, ⟨0, 0⟩⟩
  for deposit in snapshotDeposits 13 (cellAt (certificateRectangle false) 17) prior do
    match deposit with
    | .finished earned => IO.println s!"finished\\t{{earned.side}}\\t{{earned.corner}}"
    | .live key ways earned lanes =>
      let fields := lanes.map fun (i, s) => s!"{{i}},{{s.side}},{{s.corner}}"
      IO.println s!"live\\t{{key}}\\t{{ways}}\\t{{earned.side}}\\t{{earned.corner}}\\t{{String.intercalate ";" fields}}"

#eval dump
''')
