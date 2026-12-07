"""Audit the cell-21 diagnostic and emit bounded Lean packets from the saved cell-20 bands."""
from collections import defaultdict
from pathlib import Path
import argparse
import gzip
import re

parser = argparse.ArgumentParser(description=__doc__)
parser.add_argument("source", type=Path)
parser.add_argument("diagnostics", type=Path)
parser.add_argument("legacy_table", type=Path)
parser.add_argument("--bands", type=int, default=12)
args = parser.parse_args()
assert 1 <= args.bands <= 112

def scores(text):
    fields = [tuple(map(int, item.split(","))) for item in text.split(";") if item]
    assert len({index for index, *_ in fields}) == len(fields)
    return fields

def rows(path_lines):
    result = []
    for line in path_lines:
        key, ways, contact = line.split("\t")
        row = (int(key), int(ways), sorted(scores(contact)))
        result.append(row)
    assert all(a[0] < b[0] for a, b in zip(result, result[1:]))
    return result

def table(name):
    first, *data = (args.diagnostics / name).read_text().splitlines()
    flag, a, b = first.split("\t")
    assert flag == "finished"
    return (int(a), int(b)), rows(data)

def contact_literal(terms):
    return "[" + ", ".join(f"({i}, ⟨{x}, {y}⟩)" for i, x, y in terms) + "]"

retired_before, inputs = table("cell21-input.tsv")
retired_after, output = table("cell21-output.tsv")
with gzip.open(args.legacy_table, "rt") as table_file:
    header, columns, *legacy = table_file.read().splitlines()
assert rows(legacy) == inputs and len(inputs) == 26144
assert header.split("finished ")[-1] == " ".join(map(str, retired_before))
assert columns.startswith("key\tways\t")

totals = defaultdict(int)
contacts = defaultdict(lambda: defaultdict(lambda: [0, 0]))
finished = list(retired_before)
deposits = []
for line in (args.diagnostics / "cell21-deposits.tsv").read_text().splitlines():
    kind, key, ways, side, corner, field = line.split("\t")
    assert kind == "live"
    key, amount, side, corner = map(int, (key, ways, side, corner))
    terms = scores(field)
    totals[key] += amount
    finished[0] += side
    finished[1] += corner
    for i, x, y in terms:
        contacts[key][i][0] += x
        contacts[key][i][1] += y
    deposits.append((key, amount, side, corner, terms))
computed = [(key, totals[key], [(i, x, y) for i, (x, y) in sorted(contacts[key].items()) if x or y])
            for key in sorted(totals)]
assert computed == output and tuple(finished) == retired_after
assert len(deposits) == 2 * len(inputs)

literal_deposit = re.compile(r"\.live (\d+) (\d+) ⟨\s*(\d+),\s*(\d+)\s*⟩ \[([^\n]*)\]")
literal_lane = re.compile(r"\((\d+),\s*⟨(\d+),\s*(\d+)⟩\)")
literal_row = re.compile(r"\((\d+),\s*\w+\s+(\d+)\s*\[([^\n]*)\]\)")
def lean_deposit(row):
    key, amount, side, corner, terms = row
    return f".live {key} {amount} ⟨{side}, {corner}⟩ {contact_literal(terms)}"

def lean_rows(source, declaration):
    body = source.split(f"def {declaration} : List (Nat × Tally) := [", 1)[1].split("\n\n", 1)[0]
    return [(int(key), int(ways), sorted(tuple(map(int, field)) for field in literal_lane.findall(contacts)
                                        if int(field[1]) or int(field[2])))
            for key, ways, contacts in literal_row.findall(body)]

pilot_inputs, pilot_deposits = [], []
for i in range(12):
    source = (args.source / f"FrontierCellTwentyOnePilot{i:02}.lean").read_text()
    pilot_inputs.extend(lean_rows(source, f"input{i:02}"))
    body = source.split(f"def deposits{i:02} : List Deposit := [", 1)[1].split("\n\n", 1)[0]
    pilot_deposits.extend((int(key), int(ways), int(a), int(b), [tuple(map(int, v)) for v in literal_lane.findall(term)])
                          for key, ways, a, b, term in literal_deposit.findall(body))
assert len(pilot_inputs) == 1017 and inputs[:1017] == pilot_inputs
assert deposits[:2034] == pilot_deposits

specifications = [("Extension", "nextBand", 16), ("TreeRange", "treeBand", 32),
                  ("WideRange", "wideBand", 32), ("FinalRange", "finalBand", 32)]
bands = [(f"FrontierCellTwenty{module}{i:02}", f"{tag}{i:02}Rows")
         for module, tag, limit in specifications for i in range(limit)]
options = """set_option autoImplicit false
set_option maxRecDepth 40000
set_option maxHeartbeats 13000000"""
namespace = "MO463658.FrontierCounter.Twenty"

def write(name, imports, body):
    lines = "\n".join(f"import {imported}" for imported in imports)
    path = args.source / (name + ".lean")
    content = f"{lines}\n\n{options}\n\nnamespace {namespace}\n{body}\nend {namespace}\n"
    if not path.is_file() or path.read_text() != content:
        path.write_text(content)

write("FrontierStage21Cell", ["FrontierMergedPackets", "FrontierSparsePlan"], """
open MO463658.FrontierCounterGeometry (certificateRectangle)

def stage21Cell := cellAt (certificateRectangle false) 20

theorem stage21CellAgreement (corner : Bool) :
    cellAt (certificateRectangle corner) 20 = stage21Cell := by
  cases corner <;> rfl

#print axioms stage21CellAgreement
""")
offset = 1017
for i, (source, band) in enumerate(bands):
    legacy_rows = lean_rows((args.source / f"{source}.lean").read_text(), band)
    assert legacy_rows and inputs[offset:offset+len(legacy_rows)] == legacy_rows, (source, offset)
    tag = f"{i:03}"
    if i < args.bands:
        chunks = range(0, len(legacy_rows), 32)
        names = [f"FrontierStage21Packet{tag}_{start//32:02}" for start in chunks]
        for start, name in zip(chunks, names):
            length = min(32, len(legacy_rows)-start)
            packet = name.removeprefix("FrontierStage21Packet")
            literal = ",\n  ".join(lean_deposit(row)
                for row in deposits[2*(offset+start):2*(offset+start+length)])
            write(name, ["FrontierStage21Cell", source], f"""
private def packetRows : List (Nat × Tally) := ({band}.drop {start}).take {length}

private def packetOutput : List Deposit := [
  {literal}]

def stage21Packet{packet} : StageDepositPacket 13 stage21Cell where
  inputs := packetRows
  deposits := packetOutput
  checked := by
    calc
      _ = evaluatePreparedBatch stage21Cell
          (packetRows.map (fun (e : Nat × Tally) => preparePredecessorSparse 13 stage21Cell e.1))
          (packetRows.map Prod.snd) := (evaluateSparseBatch_entries _ _ _).symm
      _ = packetOutput := rfl

#print axioms stage21Packet{packet}
""")
        packet_list = ", ".join(f"stage21Packet{tag}_{i:02}" for i in range(len(names)))
        write(f"FrontierStage21Band{tag}", names, f"""
private def packets : List (StageDepositPacket 13 stage21Cell) := [{packet_list}]

def stage21BandDeposits{tag} : List Deposit := stagePacketDeposits packets

theorem stage21Band{tag} :
    {band}.flatMap (predecessorDeposits 13 stage21Cell) = stage21BandDeposits{tag} :=
  stagePacket_compose packets

#print axioms stage21Band{tag}
""")
    offset += len(legacy_rows)
assert offset == len(inputs)
print(f"{len(inputs):,} input rows match the saved cell-20 table in all {len(bands)} bands.")
print(f"{len(deposits):,} deposits independently aggregate to all {len(output):,} cell-21 output rows with retired scores {finished}.")
print("The first 1,017 inputs and 2,034 deposits also match the earlier Lean pilot literals.")
print(f"Emitted packet checks for the next {args.bands} input bands.")
