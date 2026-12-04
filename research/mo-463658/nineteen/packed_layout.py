"""Compare the stored Lean objects for sparse and radix-packed cell-19 tally literals."""
from argparse import ArgumentParser
from pathlib import Path
import re

parser = ArgumentParser(description=__doc__)
parser.add_argument("band", type=Path)
parser.add_argument("out", type=Path)
args = parser.parse_args()

source = args.band.read_text()
merged = re.search(r"^private def merged : List \(Nat × Tally\) := \[(.*?)\]$",
                   source, re.M | re.S)[1]
sparse_rows = merged.splitlines()
rows = []
for line in sparse_rows:
    key, ways, *entries = [int(x) for x in re.findall(r"\d+", line)]
    digits = [ways] + [0] * 34
    for lane, side, corner in zip(entries[::3], entries[1::3], entries[2::3]):
        digits[1 + 2 * lane] = side
        digits[2 + 2 * lane] = corner
    rows.append((key, digits))
base = 1 << max(max(digits) for _, digits in rows).bit_length()
radix_rows = [
    (key, sum(digit * base**index for index, digit in enumerate(digits)))
    for key, digits in rows
]
header = "import Std\nset_option maxRecDepth 45000\n"
sparse_header = """
structure Scores where
  side : Nat := 0
  corner : Nat := 0

structure Tally where
  ways : Nat
  scores : Array Scores := Array.replicate 17 {}

def sparseTally (ways : Nat) (lanes : List (Nat × Scores)) : Tally :=
  ⟨ways, lanes.foldl (fun scores (lane, score) => scores.setIfInBounds lane score) (Array.replicate 17 {})⟩

def mergeTally := sparseTally
"""
(args.out / "SparseLayout.lean").write_text(
    header + sparse_header + "\ndef rows : List (Nat × Tally) := [" + merged + "]\n"
)
(args.out / "PackedLayout.lean").write_text(
    header + "def rows : List (Nat × Nat) := [" + ",\n".join(
        f"({key}, {word})" for key, word in radix_rows
    ) + "]\n"
)
print(f"{args.band.name}, {len(rows)} rows, {base.bit_length()-1} radix bits")
