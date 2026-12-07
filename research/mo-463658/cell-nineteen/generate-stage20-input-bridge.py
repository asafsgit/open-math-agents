"""Match the stage-19 output table to the input of the existing cell-20 replay."""
from itertools import accumulate
from pathlib import Path
import re
import sys

root = Path(sys.argv[1])
old_tags = [f"{section}{i:02}" for section, count in
            (("LLL",11),("LLR",11),("LR",22),("R",43)) for i in range(count)]
new_tags = [f"{i:03}" for i in range(170)]

row = re.compile(r"\((\d+), (?:(?:sparseTally|rowTally) (\d+) \[(.*)\]|\{ ways := (\d+) \})\)")
lanes = re.compile(r"\((\d+), ⟨(\d+), (\d+)⟩\)")

def table(file, declaration):
    source = file.read_text()
    start = source.index(f"def {declaration} : List (Nat × Tally) := [")
    body = source[start:].split(" := [",1)[1].split("\n\n",1)[0]
    result = []
    for line in body.splitlines():
        if line.strip() in ('', ']'):
            continue
        match = row.fullmatch(line.strip().removesuffix(',').removesuffix(']'))
        if match is None:
            match = row.fullmatch(line.strip().removesuffix(','))
        assert match, (file, line[:100])
        key, weight, contacts, scalar = match.groups()
        result.append((int(key),int(weight or scalar),
                       tuple(sorted(tuple(map(int,m)) for m in lanes.findall(contacts or "")))))
    return result

old = [table(root/f"FrontierNineteenBand{tag}.lean","merged") for tag in old_tags]
new = [table(root/f"FrontierStage19Output{tag}.lean",f"rows{tag}") for tag in new_tags]
old_flat = [entry for entries in old for entry in entries]
new_flat = [entry for entries in new for entry in entries]
assert old_flat == new_flat and len(new_flat) == 21696
assert all(len(band) == 128 for band in new[:-1]) and len(new[-1]) == 64
print("All 21,696 cell-20 input keys, weights and contact tallies match in the same order.")

for tag, start, values in zip(old_tags, accumulate(map(len,old),initial=0), old):
    stop = start + len(values)
    used = []
    terms = []
    for idx in range(start//128, (stop-1)//128 + 1):
        offset = max(start - 128 * idx,0)
        size = min(stop - 128 * idx,len(new[idx])) - offset
        new_tag = new_tags[idx]
        term = f"Stage19Output.rows{new_tag}"
        if offset:
            term = f"({term}.drop {offset})"
        if size < len(new[idx]) - offset:
            term = f"({term}.take {size})"
        used.append(f"import FrontierStage19Output{new_tag}")
        terms.append(term)
    number = str(int(tag[-2:]))
    old_name = f"MO463658.FrontierCounter.Nineteen.band{tag[:-2]}{number}"
    sources = "\n".join(used)
    fragments = " ++ ".join(terms)
    (root/f"FrontierStage20InputBridge{tag}.lean").write_text(f"""import FrontierNineteenBand{tag}
{sources}

set_option autoImplicit false
set_option maxRecDepth 50000
set_option maxHeartbeats 32000000

namespace MO463658.FrontierCounter.Twenty

theorem stage20InputBridge{tag} :
    {old_name}.merged = {fragments} := by
  rfl

#print axioms stage20InputBridge{tag}

end MO463658.FrontierCounter.Twenty
""")

# Normalize both table presentations to identical slices. Each arithmetic
# comparison stays inside an individual checked band.
prefix = "MO463658.FrontierCounter.Nineteen."
old_boundaries = list(accumulate(map(len,old),initial=0))
new_boundaries = list(accumulate(map(len,new),initial=0))

segments = {}
owners = {}
for idx, tag in enumerate(new_tags):
    begin, end = new_boundaries[idx:idx+2]
    boundaries = [begin, *(i for i in old_boundaries if begin < i < end), end]
    if len(boundaries) == 2:
        segments[begin, end] = f"Stage19Output.rows{tag}"
        continue
    ranges = list(zip(boundaries,boundaries[1:]))
    aliases, definitions = [], []
    for j, (lo, hi) in enumerate(ranges):
        offset = lo - begin
        term = f"Stage19Output.rows{tag}"
        if offset:
            term = f"({term}.drop {offset})"
        if hi < end:
            term = f"({term}.take {hi-lo})"
        alias = f"stage20Segment{tag}_{j}"
        aliases.append(alias)
        segments[lo, hi] = alias
        owners[lo, hi] = f"FrontierStage20InputSegments{tag}"
        definitions.append(f"def {alias} : List (Nat × Tally) := {term}")
    joined = " ++ ".join(aliases)
    declarations = "\n\n".join(definitions)
    (root/f"FrontierStage20InputSegments{tag}.lean").write_text(f"""import FrontierStage19Output{tag}

set_option autoImplicit false
set_option maxRecDepth 50000
set_option maxHeartbeats 32000000

namespace MO463658.FrontierCounter.Twenty

{declarations}

theorem stage20InputSegments{tag} : Stage19Output.rows{tag} = {joined} := rfl

#print axioms stage20InputSegments{tag}

end MO463658.FrontierCounter.Twenty
""")

for idx, tag in enumerate(old_tags):
    begin, end = old_boundaries[idx:idx+2]
    pieces = [span for span in segments if begin <= span[0] and span[1] <= end]
    assert sum(hi-lo for lo,hi in pieces) == end-begin
    terms = " ++ ".join(segments[span] for span in pieces)
    deps = "\n".join(f"import {name}" for name in sorted({owners[span] for span in pieces if span in owners}))
    old_rows = f"{prefix}band{tag[:-2]}{int(tag[-2:])}.merged"
    (root/f"FrontierStage20SegmentJoin{tag}.lean").write_text(f"""import FrontierStage20InputBridge{tag}
{deps}

set_option autoImplicit false
set_option maxRecDepth 50000
set_option maxHeartbeats 32000000

namespace MO463658.FrontierCounter.Twenty

theorem stage20SegmentJoin{tag} : {old_rows} = {terms} :=
  stage20InputBridge{tag}

#print axioms stage20SegmentJoin{tag}

end MO463658.FrontierCounter.Twenty
""")

decl = re.compile(r"^(?:private )?def\s+([A-Za-z0-9]+)\s*:=\s*([^\n]+(?:\n +[^\n]+)*)", re.M)
names = {}
local = {}
for file in root.glob("FrontierCellTwenty*.lean"):
    for hit in decl.finditer(file.read_text()):
        name, expr = hit.groups()
        if re.fullmatch(r"(?:lll|llr|lr|r)\w*[Bb]ands|allCellTwentyInputs",name):
            names[name] = (file, expr)
        if name in {"older","late"}:
            local[file,name] = expr
leaf = re.compile(r"band(LLL|LLR|LR|R)(\d+)\.merged")
def expand(expr,file):
    word = re.compile(r"band(?:LLL|LLR|LR|R)\d+\.merged|\b\w+\b")
    def replace(match):
        token = match.group()
        if leaf.fullmatch(token):
            return prefix + token
        if (file,token) in local:
            return f"({expand(local[file,token],file)})"
        parent, definition = names[token]
        return f"({expand(definition,parent)})"
    return word.sub(replace,expr)
file, expr = names["allCellTwentyInputs"]
old_expression = expand(expr,file)
assert [f"{section}{int(i):02}" for section,i in leaf.findall(old_expression)] == old_tags
# Line breaks keep long generated expressions printable.
old_expression = old_expression.replace(" ++ ", " ++\n      ")
new_expression = " ++\n      ".join(f"Stage19Output.rows{tag}" for tag in new_tags)
slice_tags = [tag for tag in new_tags if (root/f"FrontierStage20InputSegments{tag}.lean").exists()]
dependencies = "\n".join([

                           *(f"import FrontierStage20SegmentJoin{tag}" for tag in old_tags),
                           *(f"import FrontierStage20InputSegments{tag}" for tag in slice_tags)])
rules = ",\n    ".join(["List.append_assoc",*(f"stage20SegmentJoin{tag}" for tag in old_tags),
                       *(f"stage20InputSegments{tag}" for tag in slice_tags)])
(root/"FrontierStage20SlicedRows.lean").write_text(f"""{dependencies}

set_option autoImplicit false
set_option maxRecDepth 100000
set_option maxHeartbeats 40000000

namespace MO463658.FrontierCounter.Twenty

def stage20ArithmeticRows : List (Nat × Tally) :=
      {new_expression}

def stage20LegacyRows : List (Nat × Tally) :=
      {old_expression}

theorem stage20InputSlices_eq : stage20ArithmeticRows = stage20LegacyRows := by
  unfold stage20ArithmeticRows stage20LegacyRows
  simp (config := {{maxSteps := 1000000}}) only [{rules}]

#print axioms stage20InputSlices_eq

end MO463658.FrontierCounter.Twenty
""")
(root/"FrontierStage20SnapshotLink.lean").write_text("""import FrontierStage20SlicedRows
import FrontierStage20InputConnect

set_option autoImplicit false

namespace MO463658.FrontierCounter.Twenty

theorem stage20SavedSnapshot_eq :
    stageRows19.entries = stage20LegacyRows :=
  stage20SavedInput_eq.trans stage20InputSlices_eq

#print axioms stage20SavedSnapshot_eq

end MO463658.FrontierCounter.Twenty
""")
(root/"FrontierStage20InputTableEquality.lean").write_text("""import FrontierStage20SnapshotLink
import FrontierCellTwentyAllBands

set_option autoImplicit false
set_option maxRecDepth 100000
set_option maxHeartbeats 40000000

namespace MO463658.FrontierCounter.Twenty

theorem stage20InputTableEquality :
    stageRows19.entries = allCellTwentyInputs := by
  rw [stage20SavedSnapshot_eq]
  rfl

#print axioms stage20InputTableEquality

end MO463658.FrontierCounter.Twenty
""")
