"""Link the saved cell-19 input to the already checked cell-18 step."""
from pathlib import Path
import sys

root = Path(sys.argv[1])
ns = 'MO463658.FrontierCounter.Twenty'
options = '''set_option autoImplicit false
set_option maxRecDepth 75000
set_option maxHeartbeats 32000000'''

def write(name, imports, body):
    header = '\n'.join(f'import {module}' for module in imports)
    (root / f'{name}.lean').write_text(
        f'{header}\n\n{options}\n\nnamespace {ns}\n{body}\nend {ns}\n'
    )

previous = None
for lo in range(0, 141, 10):
    hi = min(140, lo + 9)
    group = range(lo, hi+1)
    prefix = f'stage18VerifiedThrough{hi:03}'
    block = f'FrontierStage18SnapshotRows{hi:03}'
    rules = '\n'.join(f'''private theorem advanceRows{i:03} (prior) :
    (stage18Extend{i:03} prior).rows = prior.rows ++ Stage18Output.rows{i:03} := rfl
''' for i in group)
    pieces = [f'Stage18Output.rows{i:03}' for i in group]
    if previous:
        pieces.insert(0, f'{previous}.rows')
    by_parts = ' ++\n    '.join(pieces)
    lemmas = ', '.join(f'advanceRows{i:03}' for i in group)
    rule = f'stage18SnapshotRows{hi:03}'
    write(block, [f'FrontierStage18VerifiedThrough{hi:03}'], f'''
{rules}
theorem {rule} : {prefix}.rows =
    {by_parts} := by
  simp only [{prefix}, {lemmas}, StagePrefix.empty, List.nil_append, List.append_assoc]

#print axioms {rule}
''')
    previous = prefix

saved_rows = ' ++\n    '.join(f'Stage18Output.rows{i:03}' for i in range(141))
previous = None
for lo in range(0, 141, 10):
    hi = min(140, lo + 9)
    tag = f'{hi:03}'
    name = f'FrontierStage19PrefixJoin{tag}'
    prefix = f'stage18VerifiedThrough{tag}'
    saved = ' ++ '.join(f'Stage18Output.rows{i:03}' for i in range(hi + 1))
    proof = f'stage18SnapshotRows{tag}'
    imports = [f'FrontierStage18SnapshotRows{tag}']
    if previous is not None:
        imports.append(f'FrontierStage19PrefixJoin{previous}')
        tail = ' ++ '.join(f'Stage18Output.rows{i:03}' for i in range(lo, hi + 1))
        proof += f'.trans (congrArg (fun rows => rows ++ {tail}) stage19PrefixJoin{previous})'
    write(name, imports, f'''
theorem stage19PrefixJoin{tag} : {prefix}.rows =
    {saved} :=
  {proof}

#print axioms stage19PrefixJoin{tag}
''')
    previous = tag

write('FrontierStage19InputConnect', ['FrontierVerifiedEighteen', 'FrontierStage19PrefixJoin140'], f'''
def stage19SavedInput : List (Nat × Tally) :=
    {saved_rows}

theorem stage19SavedInput_eq :
    stageRows18.entries = stage19SavedInput :=
  stage19PrefixJoin140

#print axioms stage19SavedInput_eq
''')

write('FrontierStage19PilotConnect', ['FrontierStage19InputConnect', *(
    f'FrontierStage19PilotPacket{i:02}' for i in range(4)
)], '''
open MO463658.FrontierCounterGeometry (certificateRectangle)

private def stage19PilotPackets : List (StageDepositPacket 13
    (cellAt (certificateRectangle false) 18)) :=
  [stage19PilotPacket00, stage19PilotPacket01, stage19PilotPacket02, stage19PilotPacket03]

private theorem stage19SavedInput_firstBand :
    stage19SavedInput.take 128 = Stage18Output.rows000 := by
  unfold stage19SavedInput
  simp only [List.append_assoc,
    List.take_append_of_le_length (by decide : 128 ≤ Stage18Output.rows000.length)] <;> rfl

theorem stage19Pilot_checked :
    (stageRows18.entries.take 128).flatMap
      (predecessorDeposits 13 (cellAt (certificateRectangle false) 18)) =
    stagePacketDeposits stage19PilotPackets := by
  have same : stagePacketInputs stage19PilotPackets = Stage18Output.rows000 := rfl
  rw [stage19SavedInput_eq, stage19SavedInput_firstBand, ← same]
  exact stagePacket_compose stage19PilotPackets

#print axioms stage19Pilot_checked
''')
