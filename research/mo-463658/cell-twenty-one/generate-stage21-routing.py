"""Certify the destination routing of each checked cell-21 deposit band."""

from bisect import bisect_right
from collections import defaultdict
from pathlib import Path
import argparse
import re

parser = argparse.ArgumentParser(description=__doc__)
parser.add_argument("source", type=Path)
parser.add_argument("deposits", type=Path)
parser.add_argument("--bands", type=int, default=12)
args = parser.parse_args()
assert 1 <= args.bands <= 112

def write(module, imports, code):
    header = "".join(f"import {name}\n" for name in imports)
    path = args.source / f"{module}.lean"
    text = f"""{header}
set_option autoImplicit false
set_option maxRecDepth 75000
set_option maxHeartbeats 32000000

namespace MO463658.FrontierCounter.Twenty
{code}
end MO463658.FrontierCounter.Twenty
"""
    if not path.is_file() or path.read_text() != text:
        path.write_text(text)

rows = [line.split("\t") for line in args.deposits.read_text().splitlines()]
assert len(rows) == 52288
assert all(tag == "live" and a == b == "0" for tag, _, _, a, b, _ in rows)
keys = sorted({int(row[1]) for row in rows})
assert len(keys) == 31536
cuts = keys[128::128] + [keys[-1] + 1]

def tree(lo, hi):
    if lo == hi:
        return ".empty"
    mid = (lo + hi) // 2
    return f".node {mid - lo} ({tree(lo, mid)}) {cuts[mid]} ({tree(mid + 1, hi)})"

write("FrontierStage21RoutingData", ["FrontierStage21Cell", "FrontierBalancedRoutedPacket"], f"""
def stage21Cuts : List Nat := [{", ".join(map(str, cuts))}]
def stage21CutTree : RoutingCuts := {tree(0, len(cuts))}

theorem stage21CutTree_exact : balancedDepositRoute stage21CutTree = depositRoute stage21Cuts :=
  balancedDepositRoute_eq _ _ rfl
    (by simp [stage21CutTree, RoutingCuts.countsCorrect, RoutingCuts.toList]) (by decide)

#print axioms stage21CutTree_exact
""")

def route(module, label, source, imports, local_rows):
    bins = defaultdict(list)
    for _, key, ways, _, _, lanes in local_rows:
        contacts = ", ".join(
            f"({lane}, ⟨{side}, {corner}⟩)"
            for lane, side, corner in (item.split(",") for item in lanes.split(";") if item)
        )
        index = bisect_right(cuts, int(key)) + 1
        bins[index].append(f".live {key} {ways} ⟨0, 0⟩ [{contacts}]")
    literal = ",\n  ".join(f"({index}, [{', '.join(bins[index])}])" for index in sorted(bins))
    write(module, ["FrontierStage21RoutingData", *imports], f"""
def stage21Bins{label} : List (Nat × List Deposit) := [
  {literal}
]

def stage21Routed{label} : RoutedDepositPacket stage21Cuts :=
  RoutedDepositPacket.fromSearch stage21CutTree stage21Cuts {source}
    stage21Bins{label} stage21CutTree_exact rfl

#print axioms stage21Routed{label}
""")

offset = 0
for i in range(12):
    tag = f"{i:02}"
    module = f"FrontierCellTwentyOnePilot{tag}"
    pilot = (args.source / f"{module}.lean").read_text().split(f"def deposits{tag} : List Deposit := [", 1)[1]
    declarations = pilot.split("\n\n", 1)[0]
    count = len(re.findall(r"\.live\s+\d+\s+\d+", declarations))
    assert count > 0
    label = f"Pilot{tag}"
    route(f"FrontierStage21Routed{label}", label, f"TwentyOne.deposits{tag}", [module], rows[offset:offset + count])
    offset += count
assert offset == 2034

for i in range(args.bands):
    label = f"{i:03}"
    packets = sorted(args.source.glob(f"FrontierStage21Packet{label}_*.lean"))
    assert packets
    count = 2 * sum(int(re.search(r"\.take\s+(\d+)", p.read_text())[1]) for p in packets)
    assert 0 < count <= len(rows) - offset
    route(f"FrontierStage21Routed{label}", label, f"stage21BandDeposits{label}",
          [f"FrontierStage21Band{label}"], rows[offset:offset + count])
    offset += count
print(f"Emitted {12 + args.bands} routing packets with {offset:,} deposits.")

if args.bands >= 12:
    labels = [*(f"Pilot{i:02}" for i in range(12)), *(f"{i:03}" for i in range(12))]
    modules = [f"FrontierStage21Routed{label}" for label in labels]
    packets = ", ".join(f"stage21Routed{label}" for label in labels)
    unfolds = ", ".join(f"stage21Routed{label}" for label in labels)
    write("FrontierStage21RoutedPrefix12",
          ["FrontierStage21DepositPrefixLocal12", *modules], f"""
def stage21Routes12 : List (RoutedDepositPacket stage21Cuts) := [{packets}]

theorem stage21Routes12_source :
    stage21DepositPrefix12 = stage21Routes12.flatMap RoutedDepositPacket.source := by
  simp only [stage21DepositPrefix12, TwentyOne.pilotDeposits, stage21Routes12, {unfolds},
    RoutedDepositPacket.fromSearch, List.flatMap_cons, List.flatMap_nil, List.append_nil,
    List.append_assoc]

#print axioms stage21Routes12_source
""")
