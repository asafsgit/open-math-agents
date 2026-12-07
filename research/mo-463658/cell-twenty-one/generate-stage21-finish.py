"""Connect checked cell-21 routes, destination bands and the ordered scan."""
from pathlib import Path
import argparse

parser = argparse.ArgumentParser(description=__doc__)
parser.add_argument("source", type=Path)
parser.add_argument("output", type=Path)
args = parser.parse_args()

def write(name, imports, body):
    heading = "".join(f"import {module}\n" for module in imports)
    content = f"""{heading}
set_option autoImplicit false
set_option maxRecDepth 90000
set_option maxHeartbeats 35000000

namespace MO463658.FrontierCounter.Twenty
{body}
end MO463658.FrontierCounter.Twenty
"""
    file = args.source/f"{name}.lean"
    if not file.is_file() or file.read_text() != content:
        file.write_text(content)

header, *rows = args.output.read_text().splitlines()
assert header == "finished\t0\t0"
keys = [int(row.split("\t",1)[0]) for row in rows]
assert len(keys) == 31536 and all(a < b for a,b in zip(keys, keys[1:]))
upper = keys[-1] + 1
cuts = [0, *keys[128::128], upper]
write("FrontierStage21BoundsRule", ["FrontierStage21RoutingData"], f"""
def stage21Valid : Deposit → Bool
  | .finished _ => false
  | .live key _ _ _ => decide (key < {upper})

theorem stage21UpperFromValid (xs : List Deposit) (h : xs.all stage21Valid = true) :
    (liveDestinationKeys xs).all (fun key => decide (key < {upper})) = true := by
  apply List.all_eq_true.mpr
  intro key member
  rcases List.mem_filterMap.mp member with ⟨d, hd, hkey⟩
  have check := List.all_eq_true.mp h d hd
  cases d with
  | finished earned => simp [stage21Valid] at check
  | live dest ways earned lanes =>
    have eq : dest = key := by simpa [liveKey] using hkey
    simpa [stage21Valid, eq] using check

theorem stage21FinishedFromValid (xs : List Deposit) (h : xs.all stage21Valid = true)
    (corner : Bool) : (xs.map (depositFinished corner)).sum = 0 := by
  induction xs with
  | nil => rfl
  | cons head tail ih =>
    have tailCheck := List.all_eq_true.mpr
      (fun d hd => List.all_eq_true.mp h d (List.mem_cons_of_mem _ hd))
    have headCheck := List.all_eq_true.mp h head (List.mem_cons_self ..)
    cases head with
    | finished earned => simp [stage21Valid] at headCheck
    | live dest ways earned lanes => simp [depositFinished, ih tailCheck]

#print axioms stage21UpperFromValid
#print axioms stage21FinishedFromValid
""")
previous = "FrontierStage21BoundsBase"
write(previous, ["FrontierStage21RouteAssemblyBase", "FrontierStage21BoundsRule"], """
theorem stage21ValidPrefix12 :
    (stage21Routes12.flatMap RoutedDepositPacket.source).all stage21Valid = true := rfl

#print axioms stage21ValidPrefix12
""")
for start in range(12,112,4):
    tag = f"{start+4:02}"
    next_module=f"FrontierStage21Bounds{tag}"
    new_routes=", ".join(f"stage21Routed{i:03}" for i in range(start, start+4))
    write(next_module, [previous,f"FrontierStage21RouteAssembly{tag}"], f"""
private theorem stage21ValidChunk{tag} :
    ([{new_routes}].flatMap RoutedDepositPacket.source).all
      stage21Valid = true := rfl

theorem stage21ValidPrefix{tag} :
    (stage21Routes{tag}.flatMap RoutedDepositPacket.source).all stage21Valid = true := by
  simp only [stage21Routes{tag}, List.flatMap_append, List.all_append,
    stage21ValidPrefix{start:02}, stage21ValidChunk{tag}, Bool.and_self]

#print axioms stage21ValidPrefix{tag}
""")
    previous=next_module

prior = (args.source/"FrontierStage19TransitionRule.lean").read_text()
transition = prior.split("theorem advanceFromCheckedBands19",1)[1].split("\nend ",1)[0]
transition = ("theorem advanceFromCheckedBands21"+transition
              .replace("advanceFromCheckedBands19","advanceFromCheckedBands21")
              .replace("valid19","stage21Valid")
              .replace("2259522253226755",str(upper))
              .replace("stage19UpperFromValid","stage21UpperFromValid")
              .replace("stage19FinishedFromValid","stage21FinishedFromValid"))
write("FrontierStage21TransitionRule", ["FrontierStage21BoundsRule", "FrontierMergedPackets"], transition)
write("FrontierStage21BandRule", ["FrontierStage21RoutesFromSnapshot", "FrontierStage18BandRule"], """
abbrev Stage21Table : Counts := StageTable 13 stage21Cell stageRows20

abbrev extendStage21Band {lo hi : Nat} :=
  @extendCheckedBand stage21Cell stageRows20 wholeCellTwenty_distinct lo hi

#print axioms extendStage21Band
""")
for band,(lo,hi) in enumerate(zip(cuts,cuts[1:])):
    tag=f"{band:03}"
    route = (f"mergeSparseFirst {hi} (stage21Cuts.drop 1) stage21Routes112" if band == 0 else
             f"mergeSparseBand stage21Cuts (stage21Cuts.take {band-1}) "
             f"(stage21Cuts.drop {band+1}) {lo} {hi} rfl (by decide) stage21Routes112")
    write(f"FrontierStage21Destination{tag}",["FrontierStage21RoutesFromSnapshot",f"FrontierStage21Output{tag}"],f"""
private def selected{tag} : List Deposit :=
  stage21Routes112.flatMap (fun p => sparseRouteLookup p.bins {band+1})

theorem stage21Destination{tag} :
    (snapshotDeposits 13 stage21Cell stageRows20).filter (keepBand {lo} {hi}) =
      Stage21Output.deposits{tag} := by
  have choose : (snapshotDeposits 13 stage21Cell stageRows20).filter (keepBand {lo} {hi}) =
      selected{tag} := by
    have same : snapshotDeposits 13 stage21Cell stageRows20 =
        stage21Routes112.flatMap RoutedDepositPacket.source :=
      stage21Routes_from_snapshot false
    rw [same]
    exact {route}
  exact choose.trans (show selected{tag} = Stage21Output.deposits{tag} from rfl)

#print axioms stage21Destination{tag}
""")
last = "FrontierStage21BandRule"
prefix = "StagePrefix.empty Stage21Table"
for start in range(0,len(cuts)-1,8):
    hi=min(len(cuts)-1,start+8)
    stages=range(start,hi)
    definitions="".join(f"""
def stage21Extend{i:03} (prior : StagePrefix Stage21Table {cuts[i]}) :
    StagePrefix Stage21Table {cuts[i+1]} :=
  extendStage21Band prior (by decide) Stage21Output.deposits{i:03} Stage21Output.rows{i:03}
    stage21Destination{i:03} Stage21Output.range{i:03} Stage21Output.values{i:03}
    Stage21Output.support{i:03} Stage21Output.keys{i:03}
""" for i in stages)
    name=f"FrontierStage21VerifiedThrough{hi-1:03}"
    new_prefix=f"stage21VerifiedThrough{hi-1:03}"
    chain="".join(f"\n  |> stage21Extend{i:03}" for i in stages)
    write(name,[last,*(f"FrontierStage21Destination{i:03}" for i in stages)],f"""
{definitions}
def {new_prefix} : StagePrefix Stage21Table {cuts[hi]} := {prefix}{chain}

#print axioms {new_prefix}
""")
    last,prefix=name,new_prefix

write("FrontierStage21FullSnapshotChecked",[last,"FrontierStage21Bounds112","FrontierStage21TransitionRule"],f"""
open MO463658.FrontierCounterGeometry (certificateRectangle)

def stageRows21 : ReplaySnapshot := ⟨{prefix}.rows, stageRows20.finished⟩

theorem stage21_step (corner : Bool) : ReplayStateEquiv stageRows21.restore
    (advanceCell 13 (cellAt (certificateRectangle corner) 20)
      stageRows20.restore.1 stageRows20.restore.2) := by
  rw [stage21CellAgreement corner]
  exact advanceFromCheckedBands21 stage21Cell stageRows20 wholeCellTwenty_distinct _
    (stage21Routes_from_snapshot false) stage21ValidPrefix112 {prefix}

theorem stage21_correct_from_prefix (corner : Bool)
    (prior : ReplayStateEquiv stageRows16.restore
      (replayCells 13 ((List.range 16).map (cellAt (certificateRectangle corner))) (initial, {{}}))) :
    ReplayStateEquiv stageRows21.restore
      (replayCells 13 ((List.range 21).map (cellAt (certificateRectangle corner))) (initial, {{}})) :=
  orderedChronological_step corner 20 _ _ (stage20_correct_from_prefix corner prior) (stage21_step corner)

#print axioms stage21_step
#print axioms stage21_correct_from_prefix
""")
