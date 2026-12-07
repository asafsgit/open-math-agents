"""Compare evaluated cell-18 deposits to the separately saved successor table."""
from collections import defaultdict
from pathlib import Path
import re
import sys

deposit_path, stages_path, source = (Path(p) for p in sys.argv[1:])
ways = defaultdict(int)
lanes = defaultdict(lambda: defaultdict(lambda: (0, 0)))
retired = [0, 0]
deposits = []

for line in deposit_path.read_text().splitlines():
    action, *fields = line.split('\t')
    if action == 'finished':
        a, b = map(int, fields)
        retired[0] += a
        retired[1] += b
        deposits.append(f'.finished ⟨{a}, {b}⟩')
        continue
    key, weight, a, b = map(int, fields[:4])
    assert action == 'live', line
    retired[0] += a
    retired[1] += b
    ways[key] += weight
    values = []
    for entry in fields[4].split(';'):
        if entry:
            i, side, corner = map(int, entry.split(','))
            old_side, old_corner = lanes[key][i]
            lanes[key][i] = (side + old_side, corner + old_corner)
            values.append(f'({i}, ⟨{side}, {corner}⟩)')
    deposits.append(f'.live {key} {weight} ⟨{a}, {b}⟩ [{", ".join(values)}]')

data = stages_path.read_text()
initial = re.search(r'^stage 17 (\d+) (\d+)\n(.*?)(?=^stage )', data, re.M | re.S)
saved = re.search(r'^stage 18 (\d+) (\d+)\n(.*?)(?=^stage )', data, re.M | re.S)
assert initial and saved
assert sum(1 for line in initial[3].splitlines() if line.startswith('row')) * 2 == len(deposits)
assert retired == [int(saved[i]) - int(initial[i]) for i in (1, 2)]

expected = {}
for line in saved[3].splitlines():
    tag, k, w, entries = line.split('\t')
    key = int(k)
    assert tag == 'row' and key not in expected
    values = {}
    for entry in entries.split(';'):
        if entry:
            i, side, corner = map(int, entry.split(','))
            if side or corner:
                values[i] = (side, corner)
    expected[key] = (int(w), values)

actual = {key: (weight, {i: scores for i, scores in lanes[key].items() if any(scores)})
          for key, weight in ways.items()}
assert actual == expected, f'{len(actual)} computed keys, {len(expected)} expected keys'
print(f'{len(deposits):,} deposits; all {len(actual):,} successor rows and both retired scores match.')

for packet in range(4, len(deposits) // 64):
    first = 32 * packet
    band, offset = divmod(first, 128)
    tag = f'{packet:03}'
    literal = ',\n  '.join(deposits[2*first:2*(first+32)])
    (source / f'FrontierStage18InputPacket{tag}.lean').write_text(f'''import FrontierStage17OutputAudit{band:02}
import FrontierMergedPackets

set_option autoImplicit false
set_option maxRecDepth 75000
set_option maxHeartbeats 32000000

namespace MO463658.FrontierCounter.Twenty
open MO463658.FrontierCounterGeometry (certificateRectangle)

def stage18InputDeposits{tag} : List Deposit := [
  {literal}
]

def stage18InputPacket{tag} : StageDepositPacket 13
    (cellAt (certificateRectangle false) 17) :=
  ⟨(Stage17OutputAudit.rows{band:02}.drop {offset}).take 32, stage18InputDeposits{tag}, rfl⟩

#print axioms stage18InputPacket{tag}

end MO463658.FrontierCounter.Twenty
''')
