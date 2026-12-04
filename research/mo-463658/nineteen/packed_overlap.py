"""Build a Lean radix check for a cell-19 merge record with two predecessors."""
from argparse import ArgumentParser
from pathlib import Path
import re

parser = ArgumentParser(description=__doc__)
parser.add_argument("bands", type=Path)
parser.add_argument("output", type=Path)
args = parser.parse_args()

def tallies(text, part):
    raw = re.search(rf"^private def {part} : List \(Nat × Tally\) := \[(.*?)\]$",
                    text, re.M | re.S)[1]
    parsed = {}
    for row in raw.splitlines():
        if not row:
            continue
        numbers = [int(number) for number in re.findall(r"\d+", row)]
        key, ways, *lanes = numbers
        digits = [ways] + [0] * 34
        for lane, side, corner in zip(lanes[::3], lanes[1::3], lanes[2::3]):
            digits[1 + 2 * lane] = side
            digits[2 + 2 * lane] = corner
        parsed[key] = digits
    return parsed

best = None
for file in sorted(args.bands.glob("FrontierNineteenBand*[0-9][0-9].lean")):
    text = file.read_text()
    left, right, merged = (tallies(text, part) for part in ("left", "right", "merged"))
    for key in left.keys() & right.keys():
        balance = sum(x > 0 and y > 0 for x, y in zip(left[key], right[key]))
        if best is None or balance > best[0]:
            best = balance, file.name, key, left[key], right[key], merged[key]
assert best is not None
_, filename, key, left, right, merged = best
assert [x + y for x, y in zip(left, right)] == merged
base = 1 << max(1, max(merged).bit_length())
word = sum(digit * base**i for i, digit in enumerate(merged))
lean = f"""import FrontierRadixAddition

namespace MO463658.FrontierCounter.RadixAddition

-- Cell-19 destination band {filename}, key {key}.
def overlapBase : Nat := {base}
def overlapLeft : List Nat := {left}
def overlapRight : List Nat := {right}
def overlapMerged : List Nat := {merged}

theorem genuine_overlap :
    decode overlapBase 35 (encode overlapBase overlapLeft + encode overlapBase overlapRight)
      = overlapMerged := by
  have noCarry : ∀ d ∈ List.zipWith (· + ·) overlapLeft overlapRight, d < overlapBase := by
    change ∀ d ∈ {merged}, d < overlapBase
    simp only [List.mem_cons, List.not_mem_nil, or_false, overlapBase]
    intro d member
    omega
  exact decode_add overlapBase (by decide) overlapLeft overlapRight rfl noCarry

theorem overlap_packed_add :
    encode overlapBase overlapLeft + encode overlapBase overlapRight = {word} := by decide

#print axioms genuine_overlap
#print axioms overlap_packed_add

end MO463658.FrontierCounter.RadixAddition
"""
args.output.write_text(lean)
print(f"{filename}: key {key}, {best[0]} overlapping nonzero lanes, highest digit {max(merged)}")
