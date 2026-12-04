"""Export the replay tallies and keep the proofs in the private module data."""
from argparse import ArgumentParser
from pathlib import Path
import re

parser = ArgumentParser(description=__doc__)
parser.add_argument("source", type=Path)
parser.add_argument("output", type=Path)
args = parser.parse_args()
source = args.source.read_text()
module = args.source.stem
match = re.search(
    r"^def (band\w+) : BandedTallyMerge (\d+) (\d+) :=\n"
    r"  BandedTallyMerge.ofChecks \d+ \d+ left right merged\n"
    r"    \(by cbv\) \(by cbv\) \(by cbv <;> rfl\)$",
    source, re.MULTILINE,
)
if not match:
    raise ValueError(f"{module} is not an independent band")
band, lo, hi = match.groups()
namespace = re.search(r"^namespace (MO463658\.FrontierCounter\.\w+)$", source, re.M)[1]
args.output.write_text(
    ("module\n" + source[:match.start()]).replace(
        "import BandedTallyMerge", "public import BandedTallyMerge\nimport all FrontierKernelMerge\nimport all Init.Data.Array.Basic", 1
    ).replace(f"namespace {namespace}", f"namespace {namespace}.{module}", 1)
    .replace("private def ", "@[expose] public def ")
    + f"""public theorem leftWithin :
    left.all (fun row => decide ({lo} ≤ row.1 ∧ row.1 < {hi})) = true := by cbv

public theorem rightWithin :
    right.all (fun row => decide ({lo} ≤ row.1 ∧ row.1 < {hi})) = true := by cbv

public theorem mergedCorrect : mergeTallyGroups left right = merged :=
  tally_merge_of_kernel_check _ _ _ (by cbv <;> rfl)

end {namespace}.{module}

namespace {namespace}
open MO463658.FrontierCounter

@[expose] public def {band} : BandedTallyMerge {lo} {hi} :=
  .ofChecks {lo} {hi} {module}.left {module}.right {module}.merged
    {module}.leftWithin {module}.rightWithin {module}.mergedCorrect

#print axioms {band}

end {namespace}
"""
)
