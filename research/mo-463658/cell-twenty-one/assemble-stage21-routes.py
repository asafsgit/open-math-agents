"""Prove that routing certificates in order account for each extended input prefix."""
import argparse
from pathlib import Path

parser = argparse.ArgumentParser(description=__doc__)
parser.add_argument("source", type=Path)
parser.add_argument("--bands", type=int, default=48)
args = parser.parse_args()
assert 12 < args.bands <= 112

bands = [
    (f"{prefix}{index:02}", f"{rows}{index:02}Rows", joined)
    for prefix, rows, joined, size in [
        ("extendedRows", "nextBand", "ExtensionJoined", 16),
        ("treeExtendedRows", "treeBand", "TreeRangeJoined", 32),
        ("wideExtendedRows", "wideBand", "WideRangeJoined", 32),
        ("finalExtendedRows", "finalBand", "FinalRangeJoined", 32),
    ]
    for index in range(size)
]

def write(name, imports, body):
    imports = "".join(f"import {dep}\n" for dep in imports)
    content = f"""{imports}
set_option autoImplicit false
set_option maxRecDepth 75000
set_option maxHeartbeats 30000000

namespace MO463658.FrontierCounter.Twenty
{body}
end MO463658.FrontierCounter.Twenty
"""
    path = args.source / f"{name}.lean"
    if not path.is_file() or path.read_text() != content:
        path.write_text(content)

previous_module = "FrontierStage21RouteAssemblyBase"
write(previous_module, ["FrontierStage21RoutedPrefix12"], """
theorem stage21Routes12_local :
    extendedRows11.flatMap (predecessorDeposits 13 stage21Cell) =
      stage21Routes12.flatMap RoutedDepositPacket.source :=
  stage21DepositPrefix12_local.trans stage21Routes12_source

#print axioms stage21Routes12_local
""")

for start in range(12, args.bands, 4):
    end = min(args.bands, start + 4)
    tag = f"{end:02}"
    module = f"FrontierStage21RouteAssembly{tag}"
    n = [f"{i:03}" for i in range(start, end)]
    prefix = f"stage21Routes{start:02}"
    tail = ", ".join(f"stage21Routed{i}" for i in n)
    rules = ", ".join(f"stage21Band{i}" for i in n)
    projections = ", ".join(f"stage21Routed{i}" for i in n)
    names = ", ".join(row[0] for row in bands[start:end])
    joined = list(dict.fromkeys(f"FrontierCellTwenty{row[2]}" for row in bands[start:end]))
    write(module, [previous_module, *joined, *(f"FrontierStage21Routed{i}" for i in n)], f"""
def stage21Routes{tag} : List (RoutedDepositPacket stage21Cuts) :=
  {prefix} ++ [{tail}]

theorem stage21Routes{tag}_local :
    {bands[end-1][0]}.flatMap (predecessorDeposits 13 stage21Cell) =
      stage21Routes{tag}.flatMap RoutedDepositPacket.source := by
  simp only [{names}, List.flatMap_append, {prefix}_local, {rules},
    stage21Routes{tag}, List.flatMap_cons, List.flatMap_nil, List.append_nil,
    {projections}, RoutedDepositPacket.fromSearch, List.append_assoc]

#print axioms stage21Routes{tag}_local
""")
    previous_module = module

if args.bands == len(bands):
    write("FrontierStage21RoutesFromSnapshot",
          [previous_module, "FrontierStage20FullSnapshotChecked"], """
open MO463658.FrontierCounterGeometry (certificateRectangle)

theorem stage21Routes_from_snapshot (corner : Bool) :
    snapshotDeposits 13 (cellAt (certificateRectangle corner) 20) stageRows20 =
      stage21Routes112.flatMap RoutedDepositPacket.source := by
  rw [stage21CellAgreement]
  exact stage21Routes112_local

#print axioms stage21Routes_from_snapshot
""")
else:
    label = f"{args.bands:02}"
    rows = bands[args.bands - 1][0]
    tail = []
    prior = rows
    for next_rows, next_band, _ in bands[args.bands:]:
        name = f"prefixStep{len(tail):02}"
        tail.append((name, f"private theorem {name} : {prior} <+: {next_rows} :=\n"
                           f"  List.prefix_append {prior} {next_band}"))
        prior = next_rows
    chain = tail[0][0]
    for name, _ in tail[1:]:
        chain = f"({chain}).trans {name}"
    write(f"FrontierStage21RouteConnection{label}",
          [previous_module, "FrontierStage20FullSnapshotChecked"], f"""
open MO463658.FrontierCounterGeometry (certificateRectangle)

{chr(10).join(code for _, code in tail)}

theorem stage21Routes{label}_prefix : {rows} <+: stageRows20.entries :=
  {chain}

theorem stage21Routes{label}_from_snapshot (corner : Bool) :
    (stageRows20.entries.take {rows}.length).flatMap
      (predecessorDeposits 13 (cellAt (certificateRectangle corner) 20)) =
    stage21Routes{label}.flatMap RoutedDepositPacket.source := by
  obtain ⟨rest, same⟩ := stage21Routes{label}_prefix
  rw [← same, List.take_append_of_le_length (Nat.le_refl _), List.take_length, stage21CellAgreement]
  exact stage21Routes{label}_local

#print axioms stage21Routes{label}_from_snapshot
""")
