"""Check large parent merges by bounded key intervals in the module build."""
from argparse import ArgumentParser
from concurrent.futures import ThreadPoolExecutor
from pathlib import Path
from subprocess import run
from time import monotonic
import os
import re
import sys

p = ArgumentParser(description=__doc__)
p.add_argument("raw", type=Path)
p.add_argument("work", type=Path)
p.add_argument("build", type=Path)
p.add_argument("band_converter", type=Path)
p.add_argument("labels", nargs="+")
p.add_argument("--jobs", type=int, choices=(1, 2), default=2)
args = p.parse_args()
src = (args.work / "src").resolve()
audit = (args.work / "logs").resolve()
build = args.build.resolve()
for folder in (src, audit):
    folder.mkdir(parents=True, exist_ok=True)
env = dict(os.environ, LEAN_PATH=str(build))
lean = os.environ["LEAN_BIN"]
allowed = {"propext", "Quot.sound", "Classical.choice"}

def check(file):
    started = monotonic()
    out = build / f"{file.stem}.olean"
    log = audit / f"{file.stem}.log"
    with log.open("w") as sink:
        run([lean, "-j", "1", "-M", "1600", "--root=" + str(src), "-o", str(out), str(file)],
            env=env, stdout=sink, stderr=sink, check=True, timeout=135)
    report = log.read_text()
    sets = re.findall(r"depends on axioms: \[([^\]]*)\]", report)
    if "sorry" in report or not sets or any(set(re.split(r",\s*", a))-allowed for a in sets):
        raise ValueError(f"Unexpected proof dependencies in {file.name}")
    if not all((build/f"{file.stem}.{suffix}").stat().st_size > 0
               for suffix in ("olean", "olean.private", "olean.server")):
        raise ValueError(f"Incomplete artifacts for {file.name}")
    return f"{file.stem} checked in {monotonic()-started:.1f}s"

def check_band(file):
    dest = src / file.name
    run([sys.executable, str(args.band_converter), str(file), str(dest)], check=True)
    return check(dest)

for label in args.labels:
    name = f"FrontierNineteenUpper{label}"
    raw = (args.raw / f"{name}.lean").read_text()
    bands = re.findall(rf"^import (FrontierNineteenBand{label}\d+)$", raw, re.M)
    if not bands:
        raise ValueError(f"No destination bands for {label}")
    with ThreadPoolExecutor(max_workers=args.jobs) as workers:
        for result in workers.map(check_band, (args.raw / (band+".lean") for band in bands)):
            print(result, flush=True)
    header, body = raw.split("set_option autoImplicit", 1)
    header = re.sub(r"^import ", "public import ", header, flags=re.M)
    for helper in ("sparseTally", "mergeTally", "rectangle", "rootBands"):
        body = re.sub(rf"\b{helper}\b", f"{name}_{helper}", body)
    body = re.sub(r"^private def ", "def ", body, flags=re.M)
    out = src / f"{name}.lean"
    out.write_text("module\n" + header + "\n@[expose] public section\n\nset_option autoImplicit" + body)
    print(check(out), flush=True)
