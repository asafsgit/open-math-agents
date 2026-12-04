"""Emit independently checked key intervals for a frontier merge."""
from pathlib import Path
import bisect
import re
import sys


def read_rows(source, label):
    match = re.search(rf"^private def target{label}_value : BatchSummary := ⟨⟨\d+, \d+⟩, \[(.*?)\]⟩$",
                      source, re.M | re.S)
    rows = [line.strip().rstrip(",") for line in match[1].splitlines() if line.strip()]
    return [(int(re.match(r"\((\d+),", row)[1]), row) for row in rows]


def write_band(output, label, i, lo, hi, left, right, result):
    top = """import BandedTallyMerge

set_option autoImplicit false
set_option maxRecDepth 45000
set_option maxHeartbeats 12000000
set_option cbv.maxSteps 200000

namespace MO463658.FrontierCounter.Fourteen

open MO463658.FrontierCounter

private def sparseTally (ways : Nat) (lanes : List (Nat × Scores)) : Tally :=
  ⟨ways, lanes.foldl (fun scores (lane, score) => scores.setIfInBounds lane score) (Array.replicate 17 {})⟩

private def mergeTally (ways : Nat) (lanes : List (Nat × Scores)) : Tally :=
  ⟨ways, lanes.foldl (fun scores (lane, score) => scores.setIfInBounds lane score) (Array.replicate 17 {})⟩

attribute [local cbv_opaque] sparseTally Nat.add
"""
    collisions = {k for k, _ in left} & {k for k, _ in right}
    definitions = []
    for name, rows in (("left", left), ("right", right), ("merged", result)):
        literal = ",\n  ".join(row.replace("sparseTally","mergeTally") if k in collisions and name != "merged" else row for k, row in rows)
        definitions.append(f"private def {name} : List (Nat × Tally) := [{literal}]\n")
    theorem = f"""
def band{label}{i} : BandedTallyMerge {lo} {hi} :=
  BandedTallyMerge.ofChecks {lo} {hi} left right merged
    (by cbv) (by cbv) (by cbv <;> rfl)

#print axioms band{label}{i}

end MO463658.FrontierCounter.Fourteen
"""
    (output / f"FrontierFourteenBand{label}{i:02}.lean").write_text(top+"\n".join(definitions)+theorem)


def main(source, main_module, output, limit, label):
    original = source.read_text()
    root = main_module.read_text()
    left, right, result = [read_rows(original, label+s) for s in ("L", "R", "")]
    keys = [k for k, _ in result]
    assert keys and keys == sorted(set(keys))
    assert limit > 0
    cuts = [keys[0], *keys[limit::limit], keys[-1]+1]
    left_keys = [k for k, _ in left]
    right_keys = [k for k, _ in right]

    def pick(rows, keys, low, high):
        return rows[bisect.bisect_left(keys, low):bisect.bisect_left(keys, high)]

    for i, (lo, hi) in enumerate(zip(cuts, cuts[1:])):
        write_band(output, label, i, lo, hi, pick(left, left_keys, lo, hi),
                   pick(right, right_keys, lo, hi), result[i*limit:(i+1)*limit])

    def expression(start, stop):
        if start+1 == stop:
            return f"band{label}{start}"
        split = (start+stop)//2
        return f"BandedTallyMerge.append (by decide) (by decide) ({expression(start, split)}) ({expression(split, stop)})"

    head = "".join(f"import FrontierFourteenBand{label}{i:02}\n" for i in range(len(cuts)-1))
    stored_value = root.index(f"def target{label}_value :")
    start = stored_value
    scores = re.search(rf"^def target{label}_value : BatchSummary := ⟨(⟨\d+, \d+⟩),", root, re.M)[1]
    stop = root.index(f"theorem target{label}_checked", start)
    assembly = f"""private def rootBands : BandedTallyMerge {cuts[0]} {cuts[-1]} :=
  {expression(0,len(cuts)-1)}

def target{label}_value : BatchSummary := ⟨{scores}, rootBands.merged⟩

private theorem target{label}_merge : combineSummaries target{label}L_value target{label}R_value = target{label}_value := by
  apply Prod.ext
  · rfl
  · exact rootBands.verified

"""
    (output / (f"FrontierFourteenUpper{label}.lean" if label else "FrontierFourteenRoot.lean")).write_text(head+root[:stored_value]+assembly+root[stop:])


if __name__ == "__main__":
    source, main_module, output, limit, *labels = sys.argv[1:]
    main(Path(source), Path(main_module), Path(output), int(limit), labels[0] if labels else "")
