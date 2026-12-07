"""Assemble the independently checked cell-19 input and output certificates."""
from pathlib import Path
import sys

root, tsv = (Path(arg) for arg in sys.argv[1:])
ns = 'MO463658.FrontierCounter.Twenty'
opts = """set_option autoImplicit false
set_option maxRecDepth 100000
set_option maxHeartbeats 40000000"""

def write(name, imports, body):
    head = '\n'.join(f'import {mod}' for mod in imports)
    (root/f'{name}.lean').write_text(f'{head}\n\n{opts}\n\nnamespace {ns}\n{body}\nend {ns}\n')

rows = [line.split('\t') for line in tsv.read_text().splitlines()]
assert len(rows) == 36096 and all(row[0] == 'live' for row in rows)
keys = sorted({int(row[1]) for row in rows})
assert len(keys) == 21696
upper = keys[-1] + 1
cuts = [0, *keys[128::128], upper]
write('FrontierStage19BandRule', ['FrontierStage19DistinctKeys','FrontierStage19RoutingData','FrontierStage18BandRule'], '''
abbrev Stage19Table : Counts := StageTable 13 stage19Cell stageRows18

abbrev extendStage19Band {lo hi : Nat} :=
  @extendCheckedBand stage19Cell stageRows18 stage19Input_distinct lo hi

#print axioms extendStage19Band
''')
for band, (lo,hi) in enumerate(zip(cuts,cuts[1:])):
    tag = f'{band:03}'
    router = (f'mergeSparseFirst {hi} (stage19Cuts.drop 1) stage19PrefixRoutes140' if band==0 else
              f'mergeSparseBand stage19Cuts (stage19Cuts.take {band-1}) '
              f'(stage19Cuts.drop {band+1}) {lo} {hi} rfl (by decide) stage19PrefixRoutes140')
    write(f'FrontierStage19Band{tag}', ['FrontierStage19FullRouting',f'FrontierStage19Output{tag}'], f'''
private def selected{tag} : List Deposit :=
  stage19PrefixRoutes140.flatMap (fun p => sparseRouteLookup p.bins {band+1})

theorem stage19BandFilter{tag} :
    (snapshotDeposits 13 stage19Cell stageRows18).filter (keepBand {lo} {hi}) =
      Stage19Output.deposits{tag} := by
  have choose : (snapshotDeposits 13 stage19Cell stageRows18).filter (keepBand {lo} {hi}) =
      selected{tag} := by
    rw [stage19FullRoutes_source]
    exact {router}
  exact choose.trans (show selected{tag} = Stage19Output.deposits{tag} from rfl)

#print axioms stage19BandFilter{tag}
''')
previous_mod = 'FrontierStage19BandRule'
previous_expr = 'StagePrefix.empty Stage19Table'
for start in range(0, 170, 10):
    hi = min(170,start+10)
    tags = [f'{i:03}' for i in range(start,hi)]
    modules = [f'FrontierStage19Band{t}' for t in tags]
    code = '\n'.join(f'''
def stage19Extend{tag} (prior : StagePrefix Stage19Table {cuts[i]}) :
    StagePrefix Stage19Table {cuts[i+1]} :=
  extendStage19Band prior (by decide) Stage19Output.deposits{tag} Stage19Output.rows{tag}
    stage19BandFilter{tag} Stage19Output.range{tag} Stage19Output.values{tag}
    Stage19Output.support{tag} Stage19Output.keys{tag}
''' for i,tag in zip(range(start,hi),tags))
    next_mod = f'FrontierStage19VerifiedThrough{hi-1:03}'
    next_expr = f'stage19VerifiedThrough{hi-1:03}'
    stages = '\n  '.join(f'|> stage19Extend{tag}' for tag in tags)
    write(next_mod,[previous_mod,*modules], f'''
{code}

def {next_expr} : StagePrefix Stage19Table {cuts[hi]} :=
  {previous_expr}
  {stages}

#print axioms {next_expr}
''')
    previous_mod,previous_expr = next_mod,next_expr

write('FrontierStage19BoundsRule', ['FrontierStage19RoutingData'], f'''
def valid19 : Deposit → Bool
  | .finished _ => false
  | .live key _ _ _ => decide (key < {upper})

theorem stage19UpperFromValid (xs : List Deposit) (h : xs.all valid19 = true) :
    (liveDestinationKeys xs).all (fun key => decide (key < {upper})) = true := by
  apply List.all_eq_true.mpr
  intro key member
  rcases List.mem_filterMap.mp member with ⟨d, hd, hkey⟩
  have check := List.all_eq_true.mp h d hd
  cases d with
  | finished earned => simp [valid19] at check
  | live dest ways earned lanes =>
    have eq : dest = key := by simpa [liveKey] using hkey
    simpa [valid19, eq] using check

theorem stage19FinishedFromValid (xs : List Deposit) (h : xs.all valid19 = true)
    (corner : Bool) : (xs.map (depositFinished corner)).sum = 0 := by
  induction xs with
  | nil => rfl
  | cons head tail ih =>
    have tailCheck := List.all_eq_true.mpr
      (fun d hd => List.all_eq_true.mp h d (List.mem_cons_of_mem _ hd))
    have headCheck := List.all_eq_true.mp h head (List.mem_cons_self ..)
    cases head with
    | finished earned => simp [valid19] at headCheck
    | live dest ways earned lanes => simp [depositFinished, ih tailCheck]

#print axioms stage19UpperFromValid
#print axioms stage19FinishedFromValid
''')
prior = None
for low in range(0,141,5):
    hi = min(141,low+5)
    tag, end = f'{low:03}', f'{hi-1:03}'
    deps = ['FrontierStage19BoundsRule',f'FrontierStage19RoutedPrefix{end}']
    lines = f'exact stage19ValidChunk{tag}'
    if prior is not None:
        deps += [f'FrontierStage19BoundsPrefix{prior}']
        lines = f'''simp only [stage19PrefixRoutes{end}, List.flatMap_append, List.all_append,
    stage19ValidPrefix{prior}, stage19ValidChunk{tag}, Bool.and_self]'''
    write(f'FrontierStage19BoundsPrefix{end}', deps, f'''
theorem stage19ValidChunk{tag} :
    (stage19ChunkRoutes{tag}.flatMap RoutedDepositPacket.source).all valid19 = true := rfl

theorem stage19ValidPrefix{end} :
    (stage19PrefixRoutes{end}.flatMap RoutedDepositPacket.source).all valid19 = true := by
  {lines}

#print axioms stage19ValidPrefix{end}
''')
    prior = end

write('FrontierStage19TransitionRule', ['FrontierStage19BandRule','FrontierStage19BoundsRule'], f'''
theorem advanceFromCheckedBands19 (cell : Cell) (snapshot : ReplaySnapshot)
    (distinct : snapshot.entries.Pairwise (fun a b => (a.1 == b.1) = false))
    (deposits : List Deposit) (source : snapshotDeposits 13 cell snapshot = deposits)
    (valid : deposits.all valid19 = true)
    (verified : StagePrefix (StageTable 13 cell snapshot) {upper}) :
    ReplayStateEquiv (⟨verified.rows, snapshot.finished⟩ : ReplaySnapshot).restore
      (advanceCell 13 cell snapshot.restore.1 snapshot.restore.2) := by
  have upper := stageTable_key_bound 13 cell snapshot distinct deposits source _
    (stage19UpperFromValid _ valid)
  have side := stage19FinishedFromValid _ valid false
  have corner := stage19FinishedFromValid _ valid true
  have totals : (⟨snapshot.finished.side + (deposits.map (depositFinished false)).sum,
      snapshot.finished.corner + (deposits.map (depositFinished true)).sum⟩
      : Scores) = snapshot.finished :=
    (congrArg (fun a => Scores.mk (snapshot.finished.side + a)
      (snapshot.finished.corner + (deposits.map (depositFinished true)).sum))
      side).trans (congrArg (fun b => Scores.mk snapshot.finished.side
        (snapshot.finished.corner + b)) corner)
  have finished := (stagePacket_finished 13 cell snapshot distinct deposits source).trans totals
  have pair : (StageTable 13 cell snapshot, snapshot.finished) =
      advanceCell 13 cell snapshot.restore.1 snapshot.restore.2 :=
    Prod.ext rfl finished.symm
  rw [← pair]
  exact verified.restore upper snapshot.finished

#print axioms advanceFromCheckedBands19
''')

write('FrontierVerifiedNineteen', [previous_mod,'FrontierStage19BoundsPrefix140',
                                  'FrontierStage19TransitionRule'], '''
open MO463658.FrontierCounterGeometry (certificateRectangle)

def stageRows19 : ReplaySnapshot := ⟨stage19VerifiedThrough169.rows, ⟨0, 0⟩⟩

theorem stage19_step (corner : Bool) : ReplayStateEquiv stageRows19.restore
    (advanceCell 13 (cellAt (certificateRectangle corner) 18)
      stageRows18.restore.1 stageRows18.restore.2) := by
  rw [stage19CellAgreement corner]
  exact advanceFromCheckedBands19 stage19Cell stageRows18 stage19Input_distinct _
    stage19FullRoutes_source stage19ValidPrefix140 stage19VerifiedThrough169

theorem stage19_correct_from_prefix (corner : Bool)
    (priorCorrect : ReplayStateEquiv stageRows16.restore
      (replayCells 13 ((List.range 16).map (cellAt (certificateRectangle corner))) (initial, {}))) :
    ReplayStateEquiv stageRows19.restore
      (replayCells 13 ((List.range 19).map (cellAt (certificateRectangle corner))) (initial, {})) :=
  orderedChronological_step corner 18 _ _ (stage18_correct_from_prefix corner priorCorrect) (stage19_step corner)

#print axioms stage19_step
#print axioms stage19_correct_from_prefix
''')
