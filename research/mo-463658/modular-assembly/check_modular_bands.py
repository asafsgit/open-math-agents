"""Verify every terminal destination band and then assemble the data they certify."""
from argparse import ArgumentParser
from concurrent.futures import ThreadPoolExecutor
from pathlib import Path
from subprocess import run
import os
import re
import sys

parser = ArgumentParser(description=__doc__)
parser.add_argument("root", type=Path, help="source of the legacy joined replay")
parser.add_argument("bands", type=Path)
parser.add_argument("work", type=Path)
parser.add_argument("build", type=Path, help="directory of already migrated Lean support")
parser.add_argument("--jobs", type=int, default=2)
args = parser.parse_args()
root = args.root.read_text()
work = args.work.resolve()
build = args.build.resolve()
src = work / "src"
logs = work / "logs"
src.mkdir(parents=True, exist_ok=True)
logs.mkdir(parents=True, exist_ok=True)
name = re.search(r"^namespace MO463658\.FrontierCounter\.(\w+)$", root, re.M)[1]
imports = re.findall(rf"^import (Frontier{name}Band\d+)$", root, re.M)
if not imports:
    raise ValueError("The joined replay has no terminal bands")
env = dict(os.environ)
env["LEAN_PATH"] = str(build) + os.pathsep + env.get("LEAN_PATH", "")
lean = env.get("LEAN_BIN", "lean")
converter = Path(__file__).with_name("modular_band.py")

def compile_checked(file):
    output = build / f"{file.stem}.olean"
    audit = logs / f"{file.stem}.log"
    with audit.open("w") as stream:
        run([lean, "-j", "1", "-M", "1800", "--root=" + str(src), "-o", str(output), str(file)],
            env=env, stdout=stream, stderr=stream, check=True, timeout=140)
    text = audit.read_text()
    axiom_sets = re.findall(r"depends on axioms: \[([^\]]*)\]", text)
    allowed = {"propext", "Classical.choice", "Quot.sound"}
    if (not axiom_sets or "sorry" in text or output.stat().st_size == 0 or
        any(set(re.split(r",\s*", axiom_set)) - allowed for axiom_set in axiom_sets)):
        raise ValueError(f"Incomplete verification: {file.stem}")
    return file.stem, output.stat().st_size

def check_band(module):
    file = src / f"{module}.lean"
    run([sys.executable, str(converter), str(args.bands / file.name), str(file)], check=True)
    return compile_checked(file)

with ThreadPoolExecutor(max_workers=args.jobs) as executor:
    for name_of_band, size in executor.map(check_band, imports):
        print(name_of_band, size, flush=True)

type_and_value = re.search(r"^(?:private )?def rootBands : (BandedTallyMerge .*?)(?=\n\ndef )",
                           root, re.M | re.S)[1]
join = src / f"Frontier{name}ModularBands.lean"
join.write_text(
    "module\n" + "".join("public import " + module + "\n" for module in imports) +
    f"""
set_option autoImplicit false
set_option maxRecDepth 45000

namespace MO463658.FrontierCounter.{name}
open MO463658.FrontierCounter

@[expose] public def resultingBands : {type_and_value}

public theorem resultingBands_checked :
    mergeTallyGroups resultingBands.left resultingBands.right = resultingBands.merged :=
  resultingBands.verified

#print axioms resultingBands_checked

end MO463658.FrontierCounter.{name}
""")
print(*compile_checked(join), flush=True)
