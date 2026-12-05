"""Check structural parent merges in child-before-parent order."""
from argparse import ArgumentParser
from itertools import product
from pathlib import Path
from subprocess import run
from time import monotonic
import os
import re
import sys

p = ArgumentParser(description=__doc__)
p.add_argument("prefix")
p.add_argument("certificates", type=Path)
p.add_argument("work", type=Path)
p.add_argument("build", type=Path)
p.add_argument("converter", type=Path)
p.add_argument("--only-root", action="store_true")
args = p.parse_args()
if not re.fullmatch(r"[LR]{1,6}", args.prefix):
    raise ValueError("Expected a nonempty replay block prefix with children")
work = args.work.resolve()
build = args.build.resolve()
src = work / "src"
logs = work / "logs"
for path in (src, logs, build):
    path.mkdir(parents=True, exist_ok=True)
lean = os.environ["LEAN_BIN"]
env = dict(os.environ, LEAN_PATH=str(build))
allowed = {"propext", "Quot.sound", "Classical.choice"}

def complete(name):
    return all(
        (build / f"{name}.{suffix}").is_file() and (build / f"{name}.{suffix}").stat().st_size > 0
        for suffix in ("olean", "olean.private", "olean.server")
    )

depths = [0] if args.only_root else range(6-len(args.prefix), -1, -1)
for remaining in depths:
    for end in product("LR", repeat=remaining):
        label = args.prefix + "".join(end)
        name = "FrontierNineteenUpper" + label
        child_prefix = "FrontierNineteenPart" if len(label) == 6 else "FrontierNineteenUpper"
        if not all(complete(child_prefix + label + side) for side in "LR"):
            raise ValueError(f"Missing a checked child artifact for {name}")
        path = src / f"{name}.lean"
        run([sys.executable, str(args.converter), str(args.certificates / path.name), str(path)],
            check=True)
        audit = logs / f"{name}.log"
        start = monotonic()
        with audit.open("w") as output:
            run([lean, "-j", "1", "-M", "1950", "--root=" + str(src), "-o",
                 str(build / f"{name}.olean"), str(path)], env=env, stdout=output,
                stderr=output, check=True, timeout=240)
        report = audit.read_text()
        axiom_sets = re.findall(r"depends on axioms: \[([^\]]*)\]", report)
        if ("sorry" in report or f"target{label}_source" not in report or
            f"target{label}_checked" not in report or not axiom_sets or
            any(set(re.split(r",\s*", axioms)) - allowed for axioms in axiom_sets) or
            not complete(name)):
            raise ValueError(f"Incomplete audit for {name}")
        print(name, f"checked in {monotonic()-start:.1f}s", flush=True)
