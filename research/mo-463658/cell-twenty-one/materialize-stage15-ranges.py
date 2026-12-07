"""Expose the existing checked filter output as literals for kernel tally evaluation."""
import argparse
from pathlib import Path
import re

parser = argparse.ArgumentParser(description=__doc__)
parser.add_argument("source", type=Path)
parser.add_argument("output", type=Path)
parser.add_argument("ranges", nargs="+", type=int)
args = parser.parse_args()
args.output.mkdir(exist_ok=True)

parts = {}
for filename in sorted(args.source.glob("FrontierStage15FilterPart*.lean")):
    declarations = re.findall(r"def (stage15Selected\d+_\d+) : List Deposit := \[\n(.*?)\n\ntheorem stage15Filter",
                              filename.read_text(), re.S)
    for name, body in declarations:
        assert name not in parts and body.rstrip().endswith("]")
        parts[name] = body.rstrip()[:-1].strip().rstrip(",").strip()

for index in args.ranges:
    tag = f"{index:02}"
    name = f"FrontierStage15RangeProof{tag}.lean"
    source = (args.source/name).read_text()
    identifiers = re.findall(rf"⟨stage15ExpectedPacket\d+, (stage15Selected{tag}_\d+), stage15Filter", source)
    assert len(identifiers) == 80 and len(set(identifiers)) == 80
    selected = ",\n  ".join(parts[identifier] for identifier in identifiers if parts[identifier])
    old = f"def stage15RangeSelected{tag} : List Deposit := packets.flatMap StageFilterPacket.selected"
    new = f"def stage15RangeSelected{tag} : List Deposit := [\n  {selected}]"
    assert source.count(old) == 1 and source.count("  stage15_filter_from_chunks _ packets rfl") == 1
    source = source.replace(old, new).replace("  stage15_filter_from_chunks _ packets rfl",
        f"  (stage15_filter_from_chunks _ packets rfl).trans\n    (show packets.flatMap StageFilterPacket.selected = stage15RangeSelected{tag} from rfl)")
    (args.output/name).write_text(source)
