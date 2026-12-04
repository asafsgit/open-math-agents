"""Build Lean's module-system form of the rectangle certificate support."""
from argparse import ArgumentParser
from collections import deque
from pathlib import Path
from subprocess import run
import os
import re

parser = ArgumentParser(description=__doc__)
parser.add_argument("--lean", default=os.environ.get("LEAN_BIN", "lean"))
parser.add_argument("--work", type=Path, required=True)
parser.add_argument("--source", type=Path, action="append", required=True)
parser.add_argument("modules", nargs="+")
args = parser.parse_args()
source = (args.work / "src").resolve()
build = (args.work / "build").resolve()
source.mkdir(parents=True, exist_ok=True)
build.mkdir(parents=True, exist_ok=True)
imports = re.compile(r"^import ([\w.]+)$", re.MULTILINE)

def locate(module):
    relative = Path(*module.split(".")).with_suffix(".lean")
    return next((root / relative for root in args.source if (root / relative).is_file()), None)

pending = deque(args.modules)
built = set()
env = dict(os.environ)
env["LEAN_PATH"] = str(build) + os.pathsep + env.get("LEAN_PATH", "")
while pending:
    name = pending[0]
    input_file = locate(name)
    if input_file is None:
        raise ValueError(f"Missing source for {name}")
    original = input_file.read_text()
    if name == "FrontierMergeGroups":
        original = original.replace("private abbrev TallyRow", "abbrev TallyRow", 1)
    exposed_helpers = {
        "FrontierCounter": ("parsePattern",),
        "FrontierGroupedReplay": ("addGroupDeposit",),
        "FrontierKernelMerge": ("fuseTallies", "coalesceStep"),
        "FrontierGroupSort": ("groupKey", "collect", "groupSorted", "retired", "ranked",
                              "liveSorted"),
        "FrontierMergeGroups": ("insertSortedGroup", "coalesceGroups", "byKey", "addTallies",
                                "insertTallyGroup", "byTallyKey", "retiredTotal"),
    }
    for helper in exposed_helpers.get(name, ()):
        original = re.sub(rf"^private def {helper}\b", f"def {helper}", original, flags=re.MULTILINE)
    dependencies = [name for name in imports.findall(original) if locate(name) is not None]
    missing = [dep for dep in dependencies if dep not in built]
    if missing:
        pending.extendleft(reversed(missing))
        continue
    pending.popleft()
    if name in built:
        continue
    # Each import remains visible while the reusable support layer is migrated.
    converted = "module\n" + imports.sub(r"public import \1", original)
    last_import = list(re.finditer(r"^public import .*?$", converted, re.MULTILINE))[-1].end()
    converted = converted[:last_import] + "\n\n@[expose] public section\n" + converted[last_import:]
    module_file = source / f"{name}.lean"
    output = build / f"{name}.olean"
    source_unchanged = module_file.is_file() and module_file.read_text() == converted
    if source_unchanged and output.is_file() and output.stat().st_size > 0:
        stamp = output.stat().st_mtime_ns
        if stamp >= module_file.stat().st_mtime_ns and all(
            stamp >= (build / f"{dep}.olean").stat().st_mtime_ns for dep in dependencies
        ):
            built.add(name)
            print(f"{name} reused", flush=True)
            continue
    module_file.write_text(converted)
    run([args.lean, "-j", "1", "-M", "1900", "--root=" + str(source),
         "-o", str(build / f"{name}.olean"), str(module_file)],
        env=env, check=True, timeout=120)
    if output.stat().st_size == 0:
        raise OSError(f"Empty output for {name}")
    built.add(name)
    print(f"{name} checked", flush=True)
