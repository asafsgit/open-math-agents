"""Link the saved cell-18 input to the already checked cell-17 step."""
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

projection_rules = []
projections = []
previous = None
for lo in range(0, 118, 10):
    hi = min(117, lo + 9)
    group = range(lo, hi+1)
    prefix = f'stage17VerifiedThrough{hi:02}'
    block = f'FrontierStage17SnapshotRows{hi:02}'
    projections.append(block)
    rules = '\n'.join(f'''private theorem advanceRows{i:02} (prior) :
    (stage17AdvanceFull{i} prior).rows = prior.rows ++ Stage17OutputAudit.rows{i:02} := rfl
''' for i in group)
    pieces = [f'Stage17OutputAudit.rows{i:02}' for i in group]
    if previous:
        pieces.insert(0, f'{previous}.rows')
    by_parts = ' ++\n    '.join(pieces)
    lemmas = ', '.join(f'advanceRows{i:02}' for i in group)
    rule = f'stage17SnapshotRows{hi:02}'
    projection_rules.append(rule)
    write(block, [f'FrontierStage17VerifiedThrough{hi:02}'], f'''
{rules}
theorem {rule} : {prefix}.rows =
    {by_parts} := by
  simp only [{prefix}, {lemmas}, StagePrefix.empty, List.nil_append, List.append_assoc]

#print axioms {rule}
''')
    previous = prefix

saved_rows = ' ++\n    '.join(f'Stage17OutputAudit.rows{i:02}' for i in range(118))
previous = None
for lo in range(0, 118, 10):
    hi = min(117, lo + 9)
    tag = f'{hi:02}'
    name = f'FrontierStage18PrefixJoin{tag}'
    prefix = f'stage17VerifiedThrough{tag}'
    saved = ' ++ '.join(f'Stage17OutputAudit.rows{i:02}' for i in range(hi + 1))
    proof = f'stage17SnapshotRows{tag}'
    imports = [f'FrontierStage17SnapshotRows{tag}']
    if previous is not None:
        imports.append(f'FrontierStage18PrefixJoin{previous}')
        tail = ' ++ '.join(f'Stage17OutputAudit.rows{i:02}' for i in range(lo, hi + 1))
        proof += f'.trans (congrArg (fun rows => rows ++ {tail}) stage18PrefixJoin{previous})'
    write(name, imports, f'''
theorem stage18PrefixJoin{tag} : {prefix}.rows =
    {saved} :=
  {proof}

#print axioms stage18PrefixJoin{tag}
''')
    previous = tag

write('FrontierStage18InputConnect', ['FrontierVerifiedSeventeen', 'FrontierStage18PrefixJoin117'], f'''
def stage18SavedInput : List (Nat × Tally) :=
    {saved_rows}

theorem stage18SavedInput_eq :
    stageRows17.entries = stage18SavedInput :=
  stage18PrefixJoin117

#print axioms stage18SavedInput_eq
''')

write('FrontierStage18PilotConnect', ['FrontierStage18InputConnect', *(
    f'FrontierStage18PilotPacket{i:02}' for i in range(4)
)], '''
open MO463658.FrontierCounterGeometry (certificateRectangle)

private def stage18PilotPackets : List (StageDepositPacket 13
    (cellAt (certificateRectangle false) 17)) :=
  [stage18PilotPacket00, stage18PilotPacket01, stage18PilotPacket02, stage18PilotPacket03]

private theorem stage18SavedInput_firstBand :
    stage18SavedInput.take 128 = Stage17OutputAudit.rows00 := by
  unfold stage18SavedInput
  simp only [List.append_assoc,
    List.take_append_of_le_length (by decide : 128 ≤ Stage17OutputAudit.rows00.length)] <;> rfl

theorem stage18Pilot_checked :
    (stageRows17.entries.take 128).flatMap
      (predecessorDeposits 13 (cellAt (certificateRectangle false) 17)) =
    stagePacketDeposits stage18PilotPackets := by
  have same : stagePacketInputs stage18PilotPackets = Stage17OutputAudit.rows00 := rfl
  rw [stage18SavedInput_eq, stage18SavedInput_firstBand, ← same]
  exact stagePacket_compose stage18PilotPackets

#print axioms stage18Pilot_checked
''')
