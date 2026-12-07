"""Use the already-checked sparse evaluator for untouched cell-16 packets."""
from pathlib import Path
from tempfile import NamedTemporaryFile
import argparse
import re

parser = argparse.ArgumentParser(description=__doc__)
parser.add_argument("source", type=Path)
parser.add_argument("build", type=Path)
parser.add_argument("--from-packet", type=int, default=16)
options = parser.parse_args()
assert (options.source / "FrontierSparsePlan.lean").is_file()
assert (options.build / "FrontierSparsePlan.olean").is_file()
changes = []
for path in sorted(options.source.glob("FrontierStage16Packet*.lean")):
    match = re.fullmatch(r"FrontierStage16Packet(\d+)\.lean", path.name)
    if match is None or int(match[1]) < options.from_packet:
        continue
    if (options.build / f"{path.stem}.log").exists() or (options.build / f"{path.stem}.olean").exists():
        continue
    source = path.read_text()
    if "import FrontierSparsePlan" in source:
        continue
    packet = match[1]
    assert source.count("import FrontierOrderedEarlyScan") == 1
    assert source.count("  checked := rfl") == 1
    assert f"inputs := stage16Inputs{packet}" in source
    assert f"deposits := stage16Deposits{packet}" in source
    source = source.replace("import FrontierOrderedEarlyScan", "import FrontierOrderedEarlyScan\nimport FrontierSparsePlan")
    proof = f"""  checked := by
    calc
      _ = evaluatePreparedBatch (cellAt (certificateRectangle false) 15)
          (stage16Inputs{packet}.map fun row =>
            preparePredecessorSparse 13 (cellAt (certificateRectangle false) 15) row.1)
          (stage16Inputs{packet}.map Prod.snd) := (evaluateSparseBatch_entries _ _ _).symm
      _ = stage16Deposits{packet} := rfl"""
    changes.append((path, source.replace("  checked := rfl", proof)))

for path, source in changes:
    # Replace atomically because historical source trees share hard links.
    assert not (options.build / f"{path.stem}.log").exists()
    with NamedTemporaryFile(mode="w", dir=path.parent, delete=False) as stream:
        stream.write(source)
        temporary = Path(stream.name)
    temporary.replace(path)
print("Updated", len(changes), "untouched cell-16 packet sources.")
