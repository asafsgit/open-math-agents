"""Link the saved cell-20 input to the already checked cell-19 step."""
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
for lo in range(0, 170, 10):
    hi = min(169, lo + 9)
    group = range(lo, hi+1)
    prefix = f'stage19VerifiedThrough{hi:03}'
    block = f'FrontierStage19SnapshotRows{hi:03}'
    rules = '\n'.join(f'''private theorem advanceRows{i:03} (prior) :
    (stage19Extend{i:03} prior).rows = prior.rows ++ Stage19Output.rows{i:03} := rfl
''' for i in group)
    pieces = [f'Stage19Output.rows{i:03}' for i in group]
    if previous:
        pieces.insert(0, f'{previous}.rows')
    by_parts = ' ++\n    '.join(pieces)
    lemmas = ', '.join(f'advanceRows{i:03}' for i in group)
    rule = f'stage19SnapshotRows{hi:03}'
    write(block, [f'FrontierStage19VerifiedThrough{hi:03}'], f'''
{rules}
theorem {rule} : {prefix}.rows =
    {by_parts} := by
  simp only [{prefix}, {lemmas}, StagePrefix.empty, List.nil_append, List.append_assoc]

#print axioms {rule}
''')
    previous = prefix

saved_rows = ' ++\n    '.join(f'Stage19Output.rows{i:03}' for i in range(170))
previous = None
for lo in range(0, 170, 10):
    hi = min(169, lo + 9)
    tag = f'{hi:03}'
    name = f'FrontierStage20PrefixJoin{tag}'
    prefix = f'stage19VerifiedThrough{tag}'
    saved = ' ++ '.join(f'Stage19Output.rows{i:03}' for i in range(hi + 1))
    proof = f'stage19SnapshotRows{tag}'
    imports = [f'FrontierStage19SnapshotRows{tag}']
    if previous is not None:
        imports.append(f'FrontierStage20PrefixJoin{previous}')
        tail = ' ++ '.join(f'Stage19Output.rows{i:03}' for i in range(lo, hi + 1))
        proof += f'.trans (congrArg (fun rows => rows ++ {tail}) stage20PrefixJoin{previous})'
    write(name, imports, f'''
theorem stage20PrefixJoin{tag} : {prefix}.rows =
    {saved} :=
  {proof}

#print axioms stage20PrefixJoin{tag}
''')
    previous = tag

write('FrontierStage20InputConnect', ['FrontierVerifiedNineteen', 'FrontierStage20PrefixJoin169'], f'''
def stage20SavedInput : List (Nat × Tally) :=
    {saved_rows}

theorem stage20SavedInput_eq :
    stageRows19.entries = stage20SavedInput :=
  stage20PrefixJoin169

#print axioms stage20SavedInput_eq
''')

