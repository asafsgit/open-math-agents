"""Join cell-19 packet proofs and route their checked deposits."""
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
assert len(rows) == 36096 and all(r[0] == 'live' for r in rows)
destinations = sorted({int(row[1]) for row in rows})
assert len(destinations) == 21696
cuts = destinations[128::128] + [destinations[-1] + 1]

def tree(lo, hi):
    if lo == hi:
        return '.empty'
    mid = (lo + hi) // 2
    return f'.node {mid-lo} ({tree(lo, mid)}) {cuts[mid]} ({tree(mid+1, hi)})'

cut_literals = ', '.join(map(str, cuts))
balanced = tree(0, len(cuts))
write('FrontierStage19RoutingData', ['FrontierNumericalReplay', 'FrontierBalancedRoutedPacket'], f'''
open MO463658.FrontierCounterGeometry (certificateRectangle)

def stage19Cell : Cell := cellAt (certificateRectangle false) 18
def stage19Cuts : List Nat := [{cut_literals}]
def stage19CutTree : RoutingCuts := {balanced}

theorem stage19CutTree_exact : balancedDepositRoute stage19CutTree = depositRoute stage19Cuts :=
  balancedDepositRoute_eq _ _ rfl
    (by simp [stage19CutTree, RoutingCuts.countsCorrect, RoutingCuts.toList]) (by decide)

theorem stage19CellAgreement (corner : Bool) :
    cellAt (certificateRectangle corner) 18 = stage19Cell := by
  cases corner <;> rfl

#print axioms stage19CutTree_exact
#print axioms stage19CellAgreement
''')

for band in range(141):
    tag = f'{band:03}'
    module_names = []
    certificate_names = []
    for part in range(4):
        if band == 0:
            module_names.append(f'FrontierStage19PilotPacket{part:02}')
            certificate_names.append(f'stage19PilotPacket{part:02}')
        else:
            number = 4 * band + part
            module_names.append(f'FrontierStage19InputPacket{number:03}')
            certificate_names.append(f'stage19InputPacket{number:03}')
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
    write(f'FrontierStage19Routed{tag}', ['FrontierStage19RoutingData', *module_names], f'''
private def packets{tag} : List (StageDepositPacket 13 stage19Cell) := [{blocks}]

def stage19Bins{tag} : List (Nat × List Deposit) := [
  {bin_text}
]

def stage19Routed{tag} : RoutedDepositPacket stage19Cuts :=
  RoutedDepositPacket.fromSearch stage19CutTree stage19Cuts (stagePacketDeposits packets{tag})
    stage19Bins{tag} stage19CutTree_exact rfl

theorem stage19RouteSource{tag} :
    Stage18Output.rows{band:03}.flatMap (predecessorDeposits 13 stage19Cell) =
      stage19Routed{tag}.source := by
  have input : stagePacketInputs packets{tag} = Stage18Output.rows{band:03} := rfl
  rw [← input]
  exact stagePacket_compose packets{tag}

#print axioms stage19Routed{tag}
#print axioms stage19RouteSource{tag}
''')

for low in range(0, 141, 5):
    hi = min(141, low + 5)
    tag = f'{low:03}'
    bands = range(low, hi)
    sources = ' ++ '.join(f'Stage18Output.rows{i:03}' for i in bands)
    routes = ', '.join(f'stage19Routed{i:03}' for i in bands)
    source_rules = ', '.join(f'stage19RouteSource{i:03}' for i in bands)
    write(f'FrontierStage19RouteChunk{tag}', [
        f'FrontierStage19Routed{i:03}' for i in bands
    ], f'''
def stage19ChunkRows{tag} : List (Nat × Tally) := {sources}

def stage19ChunkRoutes{tag} : List (RoutedDepositPacket stage19Cuts) := [{routes}]

theorem stage19ChunkSource{tag} :
    stage19ChunkRows{tag}.flatMap (predecessorDeposits 13 stage19Cell) =
      stage19ChunkRoutes{tag}.flatMap RoutedDepositPacket.source := by
  simp only [stage19ChunkRows{tag}, stage19ChunkRoutes{tag}, List.flatMap_append,
    List.flatMap_cons, List.flatMap_nil, List.append_nil, List.append_assoc, {source_rules}]

#print axioms stage19ChunkSource{tag}
''')

previous = None
for low in range(0, 141, 5):
    hi = min(141, low + 5)
    tag = f'{hi-1:03}'
    chunk = f'{low:03}'
    inputs = ' ++ '.join(f'Stage18Output.rows{i:03}' for i in range(hi))
    imports = [f'FrontierStage19RouteChunk{chunk}']
    routes = f'stage19ChunkRoutes{chunk}'
    proof = f'  exact stage19ChunkSource{chunk}'
    if previous is not None:
        imports.append(f'FrontierStage19RoutedPrefix{previous}')
        routes = f'stage19PrefixRoutes{previous} ++ {routes}'
        new_rows = ' ++ '.join(f'Stage18Output.rows{i:03}' for i in range(low, hi))
        statement = f'(stage19PrefixRows{previous} ++ {new_rows})'
        proof = f'''  have groupRows (prior : List (Nat × Tally)) :
      (prior ++ {new_rows}) = prior ++ stage19ChunkRows{chunk} := by
    simp only [stage19ChunkRows{chunk}, List.append_assoc]
  change {statement}.flatMap (predecessorDeposits 13 stage19Cell) =
    (stage19PrefixRoutes{previous} ++ stage19ChunkRoutes{chunk}).flatMap RoutedDepositPacket.source
  rw [groupRows, List.flatMap_append, List.flatMap_append,
    stage19PrefixSource{previous}, stage19ChunkSource{chunk}]'''
    write(f'FrontierStage19RoutedPrefix{tag}', imports, f'''
def stage19PrefixRows{tag} : List (Nat × Tally) := {inputs}

def stage19PrefixRoutes{tag} : List (RoutedDepositPacket stage19Cuts) := {routes}

theorem stage19PrefixSource{tag} :
    stage19PrefixRows{tag}.flatMap (predecessorDeposits 13 stage19Cell) =
      stage19PrefixRoutes{tag}.flatMap RoutedDepositPacket.source := by
{proof}

#print axioms stage19PrefixSource{tag}
''')
    previous = tag

write('FrontierStage19FullRouting', ['FrontierStage19RoutedPrefix140','FrontierStage19InputConnect'], '''
theorem stage19FullRoutes_source :
    snapshotDeposits 13 stage19Cell stageRows18 =
      stage19PrefixRoutes140.flatMap RoutedDepositPacket.source := by
  change stageRows18.entries.flatMap (predecessorDeposits 13 stage19Cell) = _
  rw [stage19SavedInput_eq]
  exact stage19PrefixSource140

#print axioms stage19FullRoutes_source
''')
