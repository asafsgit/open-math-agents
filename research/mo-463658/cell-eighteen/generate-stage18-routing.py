"""Join cell-18 packet proofs and route their checked deposits."""
from bisect import bisect_right
from collections import defaultdict
from pathlib import Path
import sys

source, tsv = (Path(arg) for arg in sys.argv[1:])
ns = 'MO463658.FrontierCounter.Twenty'
options = '''set_option autoImplicit false
set_option maxRecDepth 75000
set_option maxHeartbeats 32000000'''

def write(name, imports, body):
    head = '\n'.join(f'import {dep}' for dep in imports)
    (source / f'{name}.lean').write_text(
        f'{head}\n\n{options}\n\nnamespace {ns}\n{body}\nend {ns}\n'
    )

rows = [line.split('\t') for line in tsv.read_text().splitlines()]
assert len(rows) == 30208 and all(r[0] == 'live' for r in rows)
destinations = sorted({int(row[1]) for row in rows})
assert len(destinations) == 18048
cuts = destinations[128::128] + [destinations[-1] + 1]

def tree(lo, hi):
    if lo == hi:
        return '.empty'
    mid = (lo + hi) // 2
    return f'.node {mid-lo} ({tree(lo, mid)}) {cuts[mid]} ({tree(mid+1, hi)})'

cut_literals = ', '.join(map(str, cuts))
balanced = tree(0, len(cuts))
write('FrontierStage18RoutingData', ['FrontierNumericalReplay', 'FrontierBalancedRoutedPacket'], f'''
open MO463658.FrontierCounterGeometry (certificateRectangle)

def stage18Cell : Cell := cellAt (certificateRectangle false) 17
def stage18Cuts : List Nat := [{cut_literals}]
def stage18CutTree : RoutingCuts := {balanced}

theorem stage18CutTree_exact : balancedDepositRoute stage18CutTree = depositRoute stage18Cuts :=
  balancedDepositRoute_eq _ _ rfl
    (by simp [stage18CutTree, RoutingCuts.countsCorrect, RoutingCuts.toList]) (by decide)

theorem stage18CellAgreement (corner : Bool) :
    cellAt (certificateRectangle corner) 17 = stage18Cell := by
  cases corner <;> rfl

#print axioms stage18CutTree_exact
#print axioms stage18CellAgreement
''')

for band in range(118):
    tag = f'{band:03}'
    module_names = []
    certificate_names = []
    for part in range(4):
        if band == 0:
            module_names.append(f'FrontierStage18PilotPacket{part:02}')
            certificate_names.append(f'stage18PilotPacket{part:02}')
        else:
            number = 4 * band + part
            module_names.append(f'FrontierStage18InputPacket{number:03}')
            certificate_names.append(f'stage18InputPacket{number:03}')
    blocks = ', '.join(certificate_names)
    bins = defaultdict(list)
    for action, key, weight, side, corner, lanes in rows[256 * band:256 * (band + 1)]:
        assert action == 'live' and side == corner == '0'
        scores = []
        for label in lanes.split(';'):
            if label:
                i,a,b = map(int,label.split(','))
                scores.append(f'({i}, ⟨{a}, {b}⟩)')
        literal = f'.live {key} {weight} ⟨0, 0⟩ [{", ".join(scores)}]'
        bins[bisect_right(cuts, int(key)) + 1].append(literal)
    bin_text = ',\n  '.join(f'({j}, [{", ".join(ls)}])' for j, ls in sorted(bins.items()))
    write(f'FrontierStage18Routed{tag}', ['FrontierStage18RoutingData', *module_names], f'''
private def packets{tag} : List (StageDepositPacket 13 stage18Cell) := [{blocks}]

def stage18Bins{tag} : List (Nat × List Deposit) := [
  {bin_text}
]

def stage18Routed{tag} : RoutedDepositPacket stage18Cuts :=
  RoutedDepositPacket.fromSearch stage18CutTree stage18Cuts (stagePacketDeposits packets{tag})
    stage18Bins{tag} stage18CutTree_exact rfl

theorem stage18RouteSource{tag} :
    Stage17OutputAudit.rows{band:02}.flatMap (predecessorDeposits 13 stage18Cell) =
      stage18Routed{tag}.source := by
  have input : stagePacketInputs packets{tag} = Stage17OutputAudit.rows{band:02} := rfl
  rw [← input]
  exact stagePacket_compose packets{tag}

#print axioms stage18Routed{tag}
#print axioms stage18RouteSource{tag}
''')

for low in range(0, 118, 5):
    hi = min(118, low + 5)
    tag = f'{low:03}'
    bands = range(low, hi)
    sources = ' ++ '.join(f'Stage17OutputAudit.rows{i:02}' for i in bands)
    routes = ', '.join(f'stage18Routed{i:03}' for i in bands)
    source_rules = ', '.join(f'stage18RouteSource{i:03}' for i in bands)
    write(f'FrontierStage18RouteChunk{tag}', [
        f'FrontierStage18Routed{i:03}' for i in bands
    ], f'''
def stage18ChunkRows{tag} : List (Nat × Tally) := {sources}

def stage18ChunkRoutes{tag} : List (RoutedDepositPacket stage18Cuts) := [{routes}]

theorem stage18ChunkSource{tag} :
    stage18ChunkRows{tag}.flatMap (predecessorDeposits 13 stage18Cell) =
      stage18ChunkRoutes{tag}.flatMap RoutedDepositPacket.source := by
  simp only [stage18ChunkRows{tag}, stage18ChunkRoutes{tag}, List.flatMap_append,
    List.flatMap_cons, List.flatMap_nil, List.append_nil, List.append_assoc, {source_rules}]

#print axioms stage18ChunkSource{tag}
''')

previous = None
for low in range(0, 118, 5):
    hi = min(118, low + 5)
    tag = f'{hi-1:03}'
    chunk = f'{low:03}'
    inputs = ' ++ '.join(f'Stage17OutputAudit.rows{i:02}' for i in range(hi))
    imports = [f'FrontierStage18RouteChunk{chunk}']
    routes = f'stage18ChunkRoutes{chunk}'
    proof = f'  exact stage18ChunkSource{chunk}'
    if previous is not None:
        imports.append(f'FrontierStage18RoutedPrefix{previous}')
        routes = f'stage18PrefixRoutes{previous} ++ {routes}'
        new_rows = ' ++ '.join(f'Stage17OutputAudit.rows{i:02}' for i in range(low, hi))
        statement = f'(stage18PrefixRows{previous} ++ {new_rows})'
        proof = f'''  have groupRows (prior : List (Nat × Tally)) :
      (prior ++ {new_rows}) = prior ++ stage18ChunkRows{chunk} := by
    simp only [stage18ChunkRows{chunk}, List.append_assoc]
  change {statement}.flatMap (predecessorDeposits 13 stage18Cell) =
    (stage18PrefixRoutes{previous} ++ stage18ChunkRoutes{chunk}).flatMap RoutedDepositPacket.source
  rw [groupRows, List.flatMap_append, List.flatMap_append,
    stage18PrefixSource{previous}, stage18ChunkSource{chunk}]'''
    write(f'FrontierStage18RoutedPrefix{tag}', imports, f'''
def stage18PrefixRows{tag} : List (Nat × Tally) := {inputs}

def stage18PrefixRoutes{tag} : List (RoutedDepositPacket stage18Cuts) := {routes}

theorem stage18PrefixSource{tag} :
    stage18PrefixRows{tag}.flatMap (predecessorDeposits 13 stage18Cell) =
      stage18PrefixRoutes{tag}.flatMap RoutedDepositPacket.source := by
{proof}

#print axioms stage18PrefixSource{tag}
''')
    previous = tag

write('FrontierStage18FullRouting', ['FrontierStage18RoutedPrefix117','FrontierStage18InputConnect'], '''
theorem stage18FullRoutes_source :
    snapshotDeposits 13 stage18Cell stageRows17 =
      stage18PrefixRoutes117.flatMap RoutedDepositPacket.source := by
  change stageRows17.entries.flatMap (predecessorDeposits 13 stage18Cell) = _
  rw [stage18SavedInput_eq]
  exact stage18PrefixSource117

#print axioms stage18FullRoutes_source
''')
