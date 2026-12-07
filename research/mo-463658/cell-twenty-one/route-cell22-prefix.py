"""Prepare checked routing packets for the cell-22 input prefix."""
from bisect import bisect_right
from collections import defaultdict
from pathlib import Path
import argparse

parser = argparse.ArgumentParser(description=__doc__)
parser.add_argument("source", type=Path)
parser.add_argument("deposits", type=Path)
parser.add_argument("--bands", type=int, default=8)
args = parser.parse_args()
assert 1 <= args.bands <= 247

def write(module, imports, body):
    head = "".join(f"import {name}\n" for name in imports)
    source = f"""{head}
set_option autoImplicit false
set_option maxRecDepth 75000
set_option maxHeartbeats 32000000

namespace MO463658.FrontierCounter.Twenty
{body}
end MO463658.FrontierCounter.Twenty
"""
    path = args.source / f"{module}.lean"
    if not path.is_file() or path.read_text() != source:
        path.write_text(source)

deposits = [line.split("\t") for line in args.deposits.read_text().splitlines()]
assert len(deposits) == 63072 and all(tag == "live" and a == b == "0"
                                    for tag, _, _, a, b, _ in deposits)
keys = sorted({int(row[1]) for row in deposits})
assert len(keys) == 38056
cuts = keys[128::128] + [keys[-1] + 1]

def tree(start, end):
    if start == end:
        return ".empty"
    mid = (start + end) // 2
    return f".node {mid - start} ({tree(start, mid)}) {cuts[mid]} ({tree(mid + 1, end)})"

write("FrontierStage22RoutingData", ["FrontierStage22Cell", "FrontierBalancedRoutedPacket"], f"""
def stage22Cuts : List Nat := [{", ".join(map(str, cuts))}]
def stage22CutTree : RoutingCuts := {tree(0, len(cuts))}

theorem stage22CutTree_exact : balancedDepositRoute stage22CutTree = depositRoute stage22Cuts :=
  balancedDepositRoute_eq _ _ rfl
    (by simp [stage22CutTree, RoutingCuts.countsCorrect, RoutingCuts.toList]) (by decide)

#print axioms stage22CutTree_exact
""")
for band in range(args.bands):
    label = f"{band:03}"
    bins = defaultdict(list)
    for _, key, weight, _, _, lanes in deposits[256*band:256*(band+1)]:
        contacts = ", ".join(f"({i}, ⟨{x}, {y}⟩)" for i,x,y in
                             (field.split(",") for field in lanes.split(";") if field))
        bins[bisect_right(cuts, int(key)) + 1].append(f".live {key} {weight} ⟨0, 0⟩ [{contacts}]")
    literal = ",\n  ".join(f"({i}, [{', '.join(rows)}])" for i, rows in sorted(bins.items()))
    write(f"FrontierStage22Routed{label}", ["FrontierStage22RoutingData", f"FrontierStage22Band{label}"], f"""
def stage22Bins{label} : List (Nat × List Deposit) := [
  {literal}
]

def stage22Routed{label} : RoutedDepositPacket stage22Cuts :=
  RoutedDepositPacket.fromSearch stage22CutTree stage22Cuts stage22BandDeposits{label}
    stage22Bins{label} stage22CutTree_exact rfl

#print axioms stage22Routed{label}
""")
for upto in range(8, args.bands + 1, 8):
    tag = f"{upto-1:03}"
    modules = [f"FrontierStage22Routed{i:03}" for i in range(upto)]
    instances = ", ".join(f"stage22Routed{i:03}" for i in range(upto))
    # For the larger prefixes, both lists reduce to the same packet sources.
    proof = "  rfl" if upto > 32 else f"""  simp only [stage22DepositsThrough{tag}, stage22RoutedThrough{tag}, {instances},
    RoutedDepositPacket.fromSearch, List.flatten_cons, List.flatten_nil,
    List.flatMap_cons, List.flatMap_nil, List.append_nil]"""
    write(f"FrontierStage22RouteBridge{tag}", [f"FrontierStage22InputBridge{tag}", *modules], f"""
open MO463658.FrontierCounterGeometry (certificateRectangle)

def stage22RoutedThrough{tag} : List (RoutedDepositPacket stage22Cuts) := [{instances}]

theorem stage22RoutedThrough{tag}_correct (corner : Bool) :
    stage21VerifiedThrough{tag}.rows.flatMap
      (predecessorDeposits 13 (cellAt (certificateRectangle corner) 21)) =
    stage22RoutedThrough{tag}.flatMap RoutedDepositPacket.source := by
  rw [stage22DepositsThrough{tag}_correct]
{proof}

#print axioms stage22RoutedThrough{tag}_correct
""")
print(f"Emitted routing checks for {args.bands} source bands.")
