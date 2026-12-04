"""Generate a kernel-checked link between the old destination bands and the new inputs."""
from argparse import ArgumentParser
from bisect import bisect_right
from itertools import pairwise, product
from pathlib import Path
import re

HEADER = """
set_option autoImplicit false
set_option maxRecDepth 45000
set_option maxHeartbeats 20000000
open MO463658.FrontierCounter
namespace MO463658.FrontierCounter.Step020
"""
END = "\nend MO463658.FrontierCounter.Step020\n"
OLD = "MO463658.FrontierCounter.Nineteen"
parser = ArgumentParser(description=__doc__)
parser.add_argument("old_bands", type=Path)
parser.add_argument("work", type=Path)
args = parser.parse_args()
out = args.work / "links"
out.mkdir(exist_ok=True)

old_root = (args.old_bands / "FrontierNineteenRoot.lean").read_text()
tree_text = old_root.split("private def rootBands", 1)[1].split(":=", 1)[1].split("\n\n",1)[0]
tree_text = tree_text.replace("(by decide)", "")
tokens = iter(re.findall(r"\(|\)|BandedTallyMerge\.append|band\d+", tree_text))
old_names = []


def read_expr():
    token = next(tokens)
    if token == "(":
        subtree = read_expr()
        assert next(tokens) == ")"
        return subtree
    if token == "BandedTallyMerge.append":
        return f"({read_expr()} ++ {read_expr()})"
    if re.fullmatch("band[0-9]+", token):
        old_names.append(token)
        return f"{OLD}.{token}.merged"
    raise ValueError(token)


old_expression = read_expr()
assert next(tokens, None) is None
assert old_names == [f"band{k}" for k in range(len(old_names))]
old_rows = []
sparse = None
for number in range(len(old_names)):
    source = (args.old_bands/f"FrontierNineteenBand{number:02}.lean").read_text()
    rows = re.search(r"^private def merged : List \(Nat × Tally\) := \[(.*?)\]$",source,re.M|re.S)
    if rows is None:
        raise ValueError("Expected the saved literal rows of a preceding destination band")
    old_rows.append(rows[1].splitlines() if rows[1] else [])
    if sparse is None:
        sparse = "\n".join(re.findall(r"^private def (?:sparseTally|mergeTally) .*?\n  .*?\n", source, re.M))
        if not sparse:
            raise ValueError("Expected sparse tally notation in the old source")

old_ends = [0]
for rows in old_rows:
    old_ends.append(old_ends[-1] + len(rows))
count = old_ends[-1]
labels = ["".join(bits) for bits in product("LR", repeat=7)]
new_ends = [count*i//len(labels) for i in range(len(labels)+1)]
bounds = sorted(set(old_ends + new_ends))
units = {start: (stop, f"common{index}") for index, (start, stop) in enumerate(pairwise(bounds))}
new_files = []
old_files = []


def chunks(start, stop):
    while start < stop:
        next_start, name = units[start]
        yield start, next_start, name
        start = next_start
    assert start == stop


def append_expr(names):
    return " ++ ".join(names) or "[]"


for number, (start, stop) in enumerate(pairwise(old_ends)):
    module = f"FrontierStep020OldLink{number:02}"
    definitions = []
    shared = []
    for lo, hi, name in chunks(start,stop):
        literal = "\n".join(old_rows[number][lo-start:hi-start]).strip().removesuffix(",")
        definitions.append(f"def {name} : List (Nat × Tally) := [{literal}]")
        shared.append(name)
    theorem = f"oldLink{number}"
    content = (f"import FrontierNineteenBand{number:02}\n"+HEADER+sparse+"\n"
               +"\n\n".join(definitions)
               +f"\ntheorem {theorem} : {OLD}.band{number}.merged = {append_expr(shared)} := by rfl\n"
                f"#print axioms {theorem}\n"+END)
    (out/(module+".lean")).write_text(content)
    old_files.append(module)

for i,label in enumerate(labels):
    module = f"FrontierStep020NewLink{label}"
    parts = list(chunks(new_ends[i], new_ends[i+1]))
    imports = sorted({old_files[bisect_right(old_ends,lo)-1] for lo,_,_ in parts})
    names = [n for _,_,n in parts]
    theorem = f"newLink{label}"
    content = (f"import FrontierStep020Part{label}\n"+"".join(f"import {n}\n" for n in imports)
          +HEADER+f"\ntheorem {theorem} : target{label}_inputs = {append_expr(names)} := by rfl\n"
           f"#print axioms {theorem}\n"+END)
    (out/(module+".lean")).write_text(content)
    new_files.append(module)


def input_tree(labels):
    if len(labels)==1:
        return f"target{labels[0]}_inputs"
    mid = len(labels)//2
    return f"({input_tree(labels[:mid])} ++ {input_tree(labels[mid:])})"


support_module = "FrontierStep020InputLink"
rewrite = ", ".join([f"oldLink{i}" for i in range(len(old_files))]
                     + [f"newLink{label}" for label in labels] + ["List.append_assoc"])
source = ("import FrontierStep020UpperL\nimport FrontierStep020UpperR\n"
          + "".join(f"import {n}\n" for n in new_files)
          +HEADER+f"""
theorem exact_input_link : {old_expression} = targetL_inputs ++ targetR_inputs := by
  change {old_expression} = {input_tree(labels)}
  simp only [{rewrite}]

#print axioms exact_input_link
"""+END)
(out/(support_module+".lean")).write_text(source)
root = (args.work/"bands/FrontierStep020Root.lean").read_text()
marker = "  have eq : certificateStagedNineteen.entries = target_inputs := by rfl"
assert root.count(marker)==1
root = root.replace(marker, "  have eq : certificateStagedNineteen.entries = target_inputs := exact_input_link")
(out/"FrontierStep020Root.lean").write_text(f"import {support_module}\n" + root)
print(f"{count} rows, {len(old_files)} old destination bands, {len(new_files)} input groups and {len(units)} common segments")
