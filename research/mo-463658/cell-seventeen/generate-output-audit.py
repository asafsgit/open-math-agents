"""Check cell-17 output tables against the archived exact deposit stream in Lean."""
from bisect import bisect_right
from collections import defaultdict
from pathlib import Path
import re
import sys

topic = Path(sys.argv[1]).resolve()
output = Path(sys.argv[2]).resolve()
stream = []
keys = set()
source = topic / "stage17-deposits.tsv"
for line in source.read_text().splitlines():
    action, key, ways, side, corner, lanes = line.split("\t")
    assert action == "live" and side == "0" and corner == "0"
    scores = [tuple(map(int, lane.split(","))) for lane in lanes.split(";") if lane]
    assert len(scores) == len({row[0] for row in scores})
    assert all(0 <= row[0] < 17 for row in scores)
    contacts = ", ".join(f"({i}, ⟨{s}, {c}⟩)" for i, s, c in scores)
    stream.append((int(key), f"  .live {key} {ways} ⟨0, 0⟩ [{contacts}]"))
    keys.add(int(key))
assert len(stream) == 25600
keys = sorted(keys)
assert len(keys) == 15104
cuts = keys[128::128]
deposits = defaultdict(list)
for key, record in stream:
    deposits[bisect_right(cuts, key)].append(record)

header = """import FrontierCellTwentyTreeTally

set_option autoImplicit false
set_option maxRecDepth 25000
set_option maxHeartbeats 10000000

namespace MO463658.FrontierCounter.Twenty.Stage17OutputAudit

private def rowTally (ways : Nat) (lanes : List (Nat × Scores)) : Tally :=
  ⟨ways, lanes.foldl (fun scores (i,s) => scores.setIfInBounds i s) (Array.replicate 17 {})⟩
"""
row_pattern = re.compile(r"def stage17Rows\d+ : List \(Nat × Tally\) := \[\n(.*?)\]\n\ntheorem ", re.S)
for band in range(118):
    tag = f"{band:02}"
    band_keys = keys[128 * band:128 * (band + 1)]
    band_deposits = ",\n".join(deposits[band])
    original = (topic / "replay" / f"FrontierStage17Band{tag}.lean").read_text()
    row_code = row_pattern.search(original)
    assert row_code, band
    # The old and new check targets use exactly the same output table.
    source_keys = [int(key) for key in re.findall(r"^  \((\d+), rowTally ", row_code[1], re.M)]
    assert source_keys == band_keys, band
    code = f"""
def deposits{tag} : List Deposit := [
{band_deposits}]

def rows{tag} : List (Nat × Tally) := [
{row_code[1]}]

theorem band{tag}_values : prefixValuesAgree deposits{tag} rows{tag} = true := rfl

theorem band{tag}_support :
    sameDestinationKeys (liveDestinationKeys deposits{tag}) (rows{tag}.map Prod.fst) = true := rfl

#print axioms band{tag}_values
#print axioms band{tag}_support
"""
    file = output / f"FrontierStage17OutputAudit{tag}.lean"
    file.write_text(header + code + "\nend MO463658.FrontierCounter.Twenty.Stage17OutputAudit\n")
