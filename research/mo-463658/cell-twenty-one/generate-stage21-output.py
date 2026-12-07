"""Emit kernel-checkable output and range certificates for cell 21."""
from bisect import bisect_right
from collections import defaultdict
from pathlib import Path
import sys

deposits_path, stages_path, source = (Path(arg) for arg in sys.argv[1:4])
selected = set(map(int, sys.argv[4:]))
header, *saved = stages_path.read_text().splitlines()
assert header == 'finished\t0\t0'
rows = {}
for line in saved:
    key, ways, data = line.split('\t')
    k, weight = int(key), int(ways)
    assert k not in rows
    lanes = tuple(tuple(map(int, cell.split(','))) for cell in data.split(';') if cell)
    rows[k] = f'({k}, rowTally {weight} [{", ".join(f"({i}, ⟨{a}, {b}⟩)" for i, a, b in lanes)}])'
keys = sorted(rows)
assert len(keys) == 31536 and keys[0] == 0
cuts = keys[128::128]+[keys[-1]+1]
starts = [0] + cuts[:-1]
deposits = defaultdict(list)
for line in deposits_path.read_text().splitlines():
    tag, key, ways, side, corner, data = line.split('\t')
    assert tag == 'live' and int(side) == int(corner) == 0
    k = int(key)
    lanes = tuple(tuple(map(int, cell.split(','))) for cell in data.split(';') if cell)
    lane_text = ', '.join(f'({i}, ⟨{a}, {b}⟩)' for i, a, b in lanes)
    deposits[bisect_right(cuts, k)].append(f'.live {k} {ways} ⟨0, 0⟩ [{lane_text}]')

for band, (lo, hi) in enumerate(zip(starts, cuts)):
    if selected and band not in selected:
        continue
    i = f'{band:03}'
    value_lits = ',\n  '.join(rows[k] for k in keys[128*band:128*(band+1)])
    deposit_lits = ',\n  '.join(deposits[band])
    (source / f'FrontierStage21Output{i}.lean').write_text(f'''import FrontierCellTwentyTreeTally
import FrontierTreeKeys

set_option autoImplicit false
set_option maxRecDepth 50000
set_option maxHeartbeats 20000000

namespace MO463658.FrontierCounter.Twenty.Stage21Output

private def rowTally (ways : Nat) (lanes : List (Nat × Scores)) : Tally :=
  ⟨ways, lanes.foldl (fun scores (j,s) => scores.setIfInBounds j s) (Array.replicate 17 {{}})⟩

def deposits{i} : List Deposit := [
  {deposit_lits}
]

def rows{i} : List (Nat × Tally) := [
  {value_lits}
]

theorem values{i} : prefixValuesAgree deposits{i} rows{i} = true := rfl

theorem support{i} :
    sameDestinationKeys (liveDestinationKeys deposits{i}) (rows{i}.map Prod.fst) = true := rfl

theorem range{i} : rows{i}.all (fun row => decide ({lo} ≤ row.1 ∧ row.1 < {hi})) = true := rfl

theorem keys{i} : increasingKeys (rows{i}.map Prod.fst) = true := rfl

#print axioms values{i}
#print axioms support{i}
#print axioms range{i}
#print axioms keys{i}

end MO463658.FrontierCounter.Twenty.Stage21Output
''')
