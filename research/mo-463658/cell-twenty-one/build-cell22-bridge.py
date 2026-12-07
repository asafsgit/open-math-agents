"""Generate exact Lean checks for the first cell-22 source bands."""
import argparse
from pathlib import Path
import re

parser = argparse.ArgumentParser(description=__doc__)
parser.add_argument("source", type=Path)
parser.add_argument("data", type=Path)
parser.add_argument("--bands", type=int, default=2)
args = parser.parse_args()
assert 1 <= args.bands <= 247

def parse_lanes(field):
    return sorted((int(i), int(x), int(y)) for i, x, y in
                  (lane.split(",") for lane in field.split(";") if lane)
                  if int(x) or int(y))

def read_input(row):
    key, ways, scores = row.split("\t")
    return int(key), int(ways), parse_lanes(scores)

header, *rows = (args.data / "cell22-input.tsv").read_text().splitlines()
assert header == "finished\t0\t0"
table = [read_input(row) for row in rows]
deposits = [r.split("\t") for r in (args.data / "cell22-deposits.tsv").read_text().splitlines()]
assert len(table) == 31536 and len(deposits) == 2 * len(table)

def literal(deposit):
    tag, key, weight, side, corner, lane_data = deposit
    assert tag == "live"
    contacts = ", ".join(f"({i}, ⟨{x}, {y}⟩)" for i, x, y in
        (field.split(",") for field in lane_data.split(";") if field))
    return f".live {int(key)} {int(weight)} ⟨{int(side)}, {int(corner)}⟩ [{contacts}]"

def write(name, imports, body):
    header = "".join(f"import {module}\n" for module in imports)
    module = f"""{header}
set_option autoImplicit false
set_option maxRecDepth 45000
set_option maxHeartbeats 16000000

namespace MO463658.FrontierCounter.Twenty
{body}
end MO463658.FrontierCounter.Twenty
"""
    path = args.source / f"{name}.lean"
    if not path.is_file() or path.read_text() != module:
        path.write_text(module)

write("FrontierStage22Cell", ["FrontierStage21Cell"], """
open MO463658.FrontierCounterGeometry (certificateRectangle)

def stage22Cell := cellAt (certificateRectangle false) 21

theorem stage22CellAgreement (corner : Bool) :
    cellAt (certificateRectangle corner) 21 = stage22Cell := by
  cases corner <;> rfl

#print axioms stage22CellAgreement
""")
lean_row = re.compile(r"\((\d+), rowTally (\d+) \[([^\n]*)\]\)")
lean_lane = re.compile(r"\((\d+),\s*⟨(\d+),\s*(\d+)⟩\)")
for band in range(args.bands):
    label = f"{band:03}"
    saved = args.source / f"FrontierStage21Output{label}.lean"
    values = saved.read_text().split(f"def rows{label} : List (Nat × Tally) := [", 1)[1].split("\n\n",1)[0]
    parsed = [(int(key), int(ways), sorted(tuple(map(int, item)) for item in lean_lane.findall(lanes)
               if int(item[1]) or int(item[2]))) for key, ways, lanes in lean_row.findall(values)]
    offset = 128 * band
    assert parsed and parsed == table[offset:offset + 128]
    modules = []
    packets = []
    for start in range(0, len(parsed), 32):
        tag = f"{label}_{start//32:02}"
        name = f"FrontierStage22Packet{tag}"
        packet = f"stage22Packet{tag}"
        size = min(32, len(parsed) - start)
        outgoing = ",\n  ".join(literal(r) for r in deposits[2*(offset+start):2*(offset+start+size)])
        write(name, ["FrontierStage22Cell",saved.stem],f"""
private def packetRows : List (Nat × Tally) :=
  (Stage21Output.rows{label}.drop {start}).take {size}

private def packetOutput : List Deposit := [
  {outgoing}]

def {packet} : StageDepositPacket 13 stage22Cell where
  inputs := packetRows
  deposits := packetOutput
  checked := by
    calc
      _ = evaluatePreparedBatch stage22Cell
          (packetRows.map fun (e : Nat × Tally) => preparePredecessorSparse 13 stage22Cell e.1)
          (packetRows.map Prod.snd) := (evaluateSparseBatch_entries _ _ _).symm
      _ = packetOutput := rfl

#print axioms {packet}
""")
        modules.append(name)
        packets.append(packet)
    write(f"FrontierStage22Band{label}", modules, f"""
private def packets : List (StageDepositPacket 13 stage22Cell) := [{", ".join(packets)}]

def stage22BandDeposits{label} : List Deposit := stagePacketDeposits packets

theorem stage22Band{label} :
    Stage21Output.rows{label}.flatMap (predecessorDeposits 13 stage22Cell) = stage22BandDeposits{label} :=
  stagePacket_compose packets

#print axioms stage22Band{label}
""")
print(f"Matched the first {args.bands} source bands and emitted their kernel checks.")

for upto in range(8, args.bands + 1, 8):
    group = f"{upto - 1:03}"
    rows = " ++ ".join(["[]", *(f"Stage21Output.rows{i:03}" for i in range(upto))])
    outgoing = ", ".join(f"stage22BandDeposits{i:03}" for i in range(upto))
    checks = ", ".join(f"stage22Band{i:03}" for i in range(upto))
    prefix = f"stage21VerifiedThrough{group}"
    source = (args.source / f"FrontierStage21VerifiedThrough{group}.lean").read_text()
    match = re.search(rf"def {prefix} : StagePrefix Stage21Table (\d+) :=", source)
    assert match
    upper = match[1]
    write(f"FrontierStage22InputBridge{group}",
          [f"FrontierStage21VerifiedThrough{group}", *(f"FrontierStage22Band{i:03}" for i in range(upto))],f"""
open MO463658.FrontierCounterGeometry (certificateRectangle)

def stage22DepositsThrough{group} : List Deposit :=
  [{outgoing}].flatten

theorem stage22DepositsThrough{group}_correct (corner : Bool) :
    {prefix}.rows.flatMap
      (predecessorDeposits 13 (cellAt (certificateRectangle corner) 21)) =
    stage22DepositsThrough{group} := by
  rw [stage22CellAgreement]
  change ({rows}).flatMap (predecessorDeposits 13 stage22Cell) = _
  simp only [List.nil_append, List.flatMap_append, {checks},
    stage22DepositsThrough{group}, List.flatten_cons, List.flatten_nil, List.append_nil,
    List.append_assoc]

theorem stage22InputBridge{group} (corner : Bool) :
    (∀ key, key < {upper} →
      (key ∈ Stage21Table ↔ key ∈ {prefix}.rows.map Prod.fst)) ∧
    (({prefix}.rows).map (fun row => (row.1, bucketAt Stage21Table row.1)) =
      {prefix}.rows) ∧
    ({prefix}.rows.flatMap
      (predecessorDeposits 13 (cellAt (certificateRectangle corner) 21)) =
        stage22DepositsThrough{group}) :=
  ⟨{prefix}.support.2, {prefix}.values, stage22DepositsThrough{group}_correct corner⟩

#print axioms stage22DepositsThrough{group}_correct
#print axioms stage22InputBridge{group}
""")
