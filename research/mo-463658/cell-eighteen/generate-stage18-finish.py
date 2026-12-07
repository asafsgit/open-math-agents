"""Assemble the independently checked cell-18 input and output certificates."""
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
assert len(rows) == 30208 and all(row[0] == 'live' for row in rows)
keys = sorted({int(row[1]) for row in rows})
assert len(keys) == 18048
upper = keys[-1] + 1
cuts = [0, *keys[128::128], upper]
write('FrontierStage18BandRule', ['FrontierStage18DistinctKeys','FrontierStage18RoutingData'], '''
abbrev Stage18Table : Counts := StageTable 13 stage18Cell stageRows17

def extendCheckedBand (cell : Cell) (snapshot : ReplaySnapshot)
    (distinctInput : snapshot.entries.Pairwise (fun a b => (a.1 == b.1) = false))
    {lo hi : Nat} (prior : StagePrefix (StageTable 13 cell snapshot) lo)
    (ordered : lo ≤ hi) (selected : List Deposit) (rows : List (Nat × Tally))
    (selection : (snapshotDeposits 13 cell snapshot).filter
      (keepBand lo hi) = selected)
    (inBand : rows.all (fun row => decide (lo ≤ row.1 ∧ row.1 < hi)) = true)
    (values : prefixValuesAgree selected rows = true)
    (support : sameDestinationKeys (liveDestinationKeys selected) (rows.map Prod.fst) = true)
    (increasing : increasingKeys (rows.map Prod.fst) = true) :
    StagePrefix (StageTable 13 cell snapshot) hi := by
  have expected := stageBandCertificate 13 cell snapshot distinctInput
    lo hi selected rows selection inBand values support
  have distinct := (List.pairwise_map.mp (increasingKeys_sound increasing)).imp
    (fun lt => beq_eq_false_iff_ne.mpr (Nat.ne_of_lt lt))
  exact prior.withBand ordered rows inBand expected.1 expected.2 distinct

abbrev extendStage18Band {lo hi : Nat} :=
  @extendCheckedBand stage18Cell stageRows17 stage18Input_distinct lo hi

#print axioms extendStage18Band
''')
for band, (lo,hi) in enumerate(zip(cuts,cuts[1:])):
    tag = f'{band:03}'
    router = (f'mergeSparseFirst {hi} (stage18Cuts.drop 1) stage18PrefixRoutes117' if band==0 else
              f'mergeSparseBand stage18Cuts (stage18Cuts.take {band-1}) '
              f'(stage18Cuts.drop {band+1}) {lo} {hi} rfl (by decide) stage18PrefixRoutes117')
    write(f'FrontierStage18Band{tag}', ['FrontierStage18FullRouting',f'FrontierStage18Output{tag}'], f'''
private def selected{tag} : List Deposit :=
  stage18PrefixRoutes117.flatMap (fun p => sparseRouteLookup p.bins {band+1})

theorem stage18BandFilter{tag} :
    (snapshotDeposits 13 stage18Cell stageRows17).filter (keepBand {lo} {hi}) =
      Stage18Output.deposits{tag} := by
  have choose : (snapshotDeposits 13 stage18Cell stageRows17).filter (keepBand {lo} {hi}) =
      selected{tag} := by
    rw [stage18FullRoutes_source]
    exact {router}
  exact choose.trans (show selected{tag} = Stage18Output.deposits{tag} from rfl)

#print axioms stage18BandFilter{tag}
''')
previous_mod = 'FrontierStage18BandRule'
previous_expr = 'StagePrefix.empty Stage18Table'
for start in range(0, 141, 10):
    hi = min(141,start+10)
    tags = [f'{i:03}' for i in range(start,hi)]
    modules = [f'FrontierStage18Band{t}' for t in tags]
    code = '\n'.join(f'''
def stage18Extend{tag} (prior : StagePrefix Stage18Table {cuts[i]}) :
    StagePrefix Stage18Table {cuts[i+1]} :=
  extendStage18Band prior (by decide) Stage18Output.deposits{tag} Stage18Output.rows{tag}
    stage18BandFilter{tag} Stage18Output.range{tag} Stage18Output.values{tag}
    Stage18Output.support{tag} Stage18Output.keys{tag}
''' for i,tag in zip(range(start,hi),tags))
    next_mod = f'FrontierStage18VerifiedThrough{hi-1:03}'
    next_expr = f'stage18VerifiedThrough{hi-1:03}'
    stages = '\n  '.join(f'|> stage18Extend{tag}' for tag in tags)
    write(next_mod,[previous_mod,*modules], f'''
{code}

def {next_expr} : StagePrefix Stage18Table {cuts[hi]} :=
  {previous_expr}
  {stages}

#print axioms {next_expr}
''')
    previous_mod,previous_expr = next_mod,next_expr

write('FrontierStage18BoundsRule', ['FrontierStage18RoutingData'], f'''
def valid18 : Deposit → Bool
  | .finished _ => false
  | .live key _ _ _ => decide (key < {upper})

theorem stage18UpperFromValid (xs : List Deposit) (h : xs.all valid18 = true) :
    (liveDestinationKeys xs).all (fun key => decide (key < {upper})) = true := by
  apply List.all_eq_true.mpr
  intro key member
  rcases List.mem_filterMap.mp member with ⟨d, hd, hkey⟩
  have check := List.all_eq_true.mp h d hd
  cases d with
  | finished earned => simp [valid18] at check
  | live dest ways earned lanes =>
    have eq : dest = key := by simpa [liveKey] using hkey
    simpa [valid18, eq] using check

theorem stage18FinishedFromValid (xs : List Deposit) (h : xs.all valid18 = true)
    (corner : Bool) : (xs.map (depositFinished corner)).sum = 0 := by
  induction xs with
  | nil => rfl
  | cons head tail ih =>
    have tailCheck := List.all_eq_true.mpr
      (fun d hd => List.all_eq_true.mp h d (List.mem_cons_of_mem _ hd))
    have headCheck := List.all_eq_true.mp h head (List.mem_cons_self ..)
    cases head with
    | finished earned => simp [valid18] at headCheck
    | live dest ways earned lanes => simp [depositFinished, ih tailCheck]

#print axioms stage18UpperFromValid
#print axioms stage18FinishedFromValid
''')
prior = None
for low in range(0,118,5):
    hi = min(118,low+5)
    tag, end = f'{low:03}', f'{hi-1:03}'
    deps = ['FrontierStage18BoundsRule',f'FrontierStage18RoutedPrefix{end}']
    lines = f'exact stage18ValidChunk{tag}'
    if prior is not None:
        deps += [f'FrontierStage18BoundsPrefix{prior}']
        lines = f'''simp only [stage18PrefixRoutes{end}, List.flatMap_append, List.all_append,
    stage18ValidPrefix{prior}, stage18ValidChunk{tag}, Bool.and_self]'''
    write(f'FrontierStage18BoundsPrefix{end}', deps, f'''
theorem stage18ValidChunk{tag} :
    (stage18ChunkRoutes{tag}.flatMap RoutedDepositPacket.source).all valid18 = true := rfl

theorem stage18ValidPrefix{end} :
    (stage18PrefixRoutes{end}.flatMap RoutedDepositPacket.source).all valid18 = true := by
  {lines}

#print axioms stage18ValidPrefix{end}
''')
    prior = end

write('FrontierStage18TransitionRule', ['FrontierStage18BandRule','FrontierStage18BoundsRule'], f'''
theorem advanceFromCheckedBands (cell : Cell) (snapshot : ReplaySnapshot)
    (distinct : snapshot.entries.Pairwise (fun a b => (a.1 == b.1) = false))
    (deposits : List Deposit) (source : snapshotDeposits 13 cell snapshot = deposits)
    (valid : deposits.all valid18 = true)
    (verified : StagePrefix (StageTable 13 cell snapshot) {upper}) :
    ReplayStateEquiv (⟨verified.rows, snapshot.finished⟩ : ReplaySnapshot).restore
      (advanceCell 13 cell snapshot.restore.1 snapshot.restore.2) := by
  have upper := stageTable_key_bound 13 cell snapshot distinct deposits source _
    (stage18UpperFromValid _ valid)
  have side := stage18FinishedFromValid _ valid false
  have corner := stage18FinishedFromValid _ valid true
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

#print axioms advanceFromCheckedBands
''')

write('FrontierVerifiedEighteen', [previous_mod,'FrontierStage18BoundsPrefix117',
                                  'FrontierStage18TransitionRule'], '''
open MO463658.FrontierCounterGeometry (certificateRectangle)

def stageRows18 : ReplaySnapshot := ⟨stage18VerifiedThrough140.rows, ⟨0, 0⟩⟩

theorem stage18_step (corner : Bool) : ReplayStateEquiv stageRows18.restore
    (advanceCell 13 (cellAt (certificateRectangle corner) 17)
      stageRows17.restore.1 stageRows17.restore.2) := by
  rw [stage18CellAgreement corner]
  exact advanceFromCheckedBands stage18Cell stageRows17 stage18Input_distinct _
    stage18FullRoutes_source stage18ValidPrefix117 stage18VerifiedThrough140

theorem stage18_correct_from_prefix (corner : Bool)
    (priorCorrect : ReplayStateEquiv stageRows16.restore
      (replayCells 13 ((List.range 16).map (cellAt (certificateRectangle corner))) (initial, {}))) :
    ReplayStateEquiv stageRows18.restore
      (replayCells 13 ((List.range 18).map (cellAt (certificateRectangle corner))) (initial, {})) :=
  orderedChronological_step corner 17 _ _ (stage17_correct_from_prefix corner priorCorrect) (stage18_step corner)

#print axioms stage18_step
#print axioms stage18_correct_from_prefix
''')
