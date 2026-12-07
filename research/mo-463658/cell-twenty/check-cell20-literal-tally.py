"""Independently aggregate the legacy Lean cell-20 deposits and check the saved table."""
from collections import defaultdict
from pathlib import Path
import argparse
import gzip
import re

parser = argparse.ArgumentParser(description=__doc__)
parser.add_argument("source", type=Path)
parser.add_argument("saved_inputs", type=Path)
parser.add_argument("saved_outputs", type=Path)
args = parser.parse_args()
modules = set()

def visit(name):
    file = args.source / (name + ".lean")
    if name in modules or not file.is_file():
        return
    modules.add(name)
    for imported in re.findall(r"^import (\w+)", file.read_text(),re.M):
        visit(imported)

visit("FrontierCellTwentyAllBands")
input_decl = re.compile(r"^def \w+BatchInput : List \(Nat × Tally\) := \[(.*?)\n(?=theorem |def )",re.M|re.S)
deposit_decl = re.compile(r"^def \w+BatchDeposits : List Deposit := \[(.*?)\n(?=theorem |def )",re.M|re.S)
input_row = re.compile(r"\((\d+), (?:sparseTally (\d+) \[([^\n]*)\]|\{ ways := (\d+) \})\)")
deposit_row = re.compile(r"\.live (\d+) (\d+) ⟨(\d+), (\d+)⟩ \[([^\n]*)\]")
lanes = re.compile(r"\((\d+), ⟨(\d+), (\d+)⟩\)")

def lanes_of(text):
    terms = lanes.findall(text)
    result = {int(i):(int(side),int(corner)) for i,side,corner in terms}
    assert len(result) == len(terms)
    return {lane:scores for lane,scores in result.items() if any(scores)}

def data_rows(lines, prefix):
    result = {}
    for line in lines:
        fields = line.strip().split("\t")
        if len(fields) == len(prefix) + 2:
            fields.append("")
        assert fields[:len(prefix)] == prefix, fields
        key, weight, contacts = fields[len(prefix):]
        values = {}
        for item in contacts.split(";"):
            if item:
                lane, side, corner = map(int,item.split(","))
                if side or corner:
                    values[lane] = side,corner
        key = int(key)
        assert key not in result
        result[key] = int(weight),values
    return result

replies = []
for module in sorted(modules):
    if not module.endswith("Batch"):
        continue
    source = (args.source / (module + ".lean")).read_text()
    ins, outs = input_decl.search(source), deposit_decl.search(source)
    if not (ins and outs):
        raise ValueError(f"Missing literal table in {module}")
    parsed_inputs = [(int(key),int(weight or scalar),lanes_of(lane_text)) for
                     key,weight,lane_text,scalar in input_row.findall(ins[1])]
    raw_deposits = deposit_row.findall(outs[1])
    assert len(parsed_inputs) > 0 and len(raw_deposits) == 2*len(parsed_inputs), module
    replies.append((parsed_inputs,raw_deposits))
replies.sort(key=lambda group:group[0][0][0])
full_inputs = [entry for rows,_ in replies for entry in rows]
inputs = data_rows(args.saved_inputs.read_text().splitlines()[1:],["row"])
assert full_inputs == [(key,weight,contacts) for key,(weight,contacts) in inputs.items()]

# The batch proofs use two deposits per input, with exact nonnegative integer scores.
weights = defaultdict(int)
scores = defaultdict(lambda:defaultdict(lambda:[0,0]))
retired = [0,0]
deposits = 0
for _, group in replies:
    for key, weight, side, corner, terms in group:
        deposits += 1
        key = int(key)
        weights[key] += int(weight)
        retired[0] += int(side)
        retired[1] += int(corner)
        for lane,(a,b) in lanes_of(terms).items():
            scores[key][lane][0] += a
            scores[key][lane][1] += b
with gzip.open(args.saved_outputs,"rt") as stream:
    header, columns, *saved = stream.read().splitlines()
assert header.split("finished ")[-1] == " ".join(map(str,retired))
output = data_rows(saved,[])
assert output == {k:(w,{i:tuple(x) for i,x in scores[k].items()}) for k,w in weights.items()}
assert (len(full_inputs),deposits,len(output)) == (21696,43392,26144)
print(f"{len(replies)} disjoint batches, {len(full_inputs):,} inputs, {deposits:,} deposits and {len(output):,} successor rows match; retired scores {retired}.")
