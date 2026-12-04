"""Verify and assemble the old-band half of a replay's input equality."""
from argparse import ArgumentParser
from concurrent.futures import ThreadPoolExecutor
from pathlib import Path
from subprocess import run
import os
import re
import sys

p = ArgumentParser(description=__doc__)
p.add_argument("links", type=Path)
p.add_argument("work", type=Path)
p.add_argument("build", type=Path)
p.add_argument("--jobs", type=int, default=2)
args = p.parse_args()
src = (args.work / "src").resolve()
src.mkdir(parents=True, exist_ok=True)
logs = (args.work / "logs").resolve()
logs.mkdir(parents=True, exist_ok=True)
build = args.build.resolve()
env = dict(os.environ, LEAN_PATH=str(build))
lean = env.get("LEAN_BIN", "lean")
converter = Path(__file__).with_name("modular_old_link.py")
files = sorted(args.links.glob("FrontierNineteenOldLink*.lean"))
if not files:
    raise RuntimeError("Missing the checked predecessor link source")
common = [int(i) for file in files for i in re.findall(r"^def common(\d+) ", file.read_text(), re.M)]
if common != list(range(len(common))):
    raise ValueError("The common subdivisions must be contiguous and in order")

def check(file):
    path = build / f"{file.stem}.olean"
    log = logs / f"{file.stem}.log"
    with log.open("w") as stdout:
        run([lean, "-j", "1", "-M", "1600", "--root=" + str(src), "-o", str(path), str(file)],
            env=env, stdout=stdout, stderr=stdout, timeout=140, check=True)
    audit = log.read_text()
    sets = re.findall(r"depends on axioms: \[([^\]]*)\]", audit)
    if (not sets or "sorry" in audit or path.stat().st_size == 0 or
        any(set(re.split(r",\s*", axioms)) - {"propext", "Quot.sound", "Classical.choice"} for axioms in sets)):
        raise ValueError(f"Incomplete audit in {file.name}")
    return file.stem

def convert(file):
    output = src / file.name
    run([sys.executable, str(converter), str(file), str(output)], check=True)
    return check(output)

with ThreadPoolExecutor(max_workers=args.jobs) as pool:
    for result in pool.map(convert, files):
        print(result, flush=True)

legacy = (args.links / "FrontierNineteenInputLink.lean").read_text()
old_bands = re.search(r"^theorem exact_input_link : (.+?) = ", legacy, re.M)[1]
common_names = ", ".join(f"common{i}" for i in common)
old_links = ", ".join(f"oldLink{i}" for i in range(len(files)))
joined = src / "FrontierNineteenModularOldTape.lean"
joined.write_text("module\npublic import FrontierEighteenModularBands\n" +
    "".join(f"public import {file.stem}\n" for file in files) + f"""
set_option autoImplicit false
set_option maxRecDepth 45000
set_option maxHeartbeats 18000000

namespace MO463658.FrontierCounter.Nineteen
open MO463658.FrontierCounter

@[expose] public def predecessorTape : List (Nat × Tally) :=
  [{common_names}].flatten

public theorem oldBandsMatchPredecessorTape :
    Eighteen.resultingBands.merged = predecessorTape := by
  change {old_bands} = predecessorTape
  simp only [predecessorTape, List.flatten_cons, List.flatten_nil, List.append_nil,
    List.append_assoc, {old_links}]

#print axioms oldBandsMatchPredecessorTape

end MO463658.FrontierCounter.Nineteen
""")
print(check(joined), f"{len(common)} exact subdivisions", flush=True)
