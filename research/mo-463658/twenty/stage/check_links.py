"""Compile the old-band to new-input links as their independently checked inputs arrive."""
from argparse import ArgumentParser
from concurrent.futures import FIRST_COMPLETED, ThreadPoolExecutor, wait
from pathlib import Path
from subprocess import run
import os
import re
import time

from check_step_020 import healthy

parser = ArgumentParser(description=__doc__)
parser.add_argument("work", type=Path)
parser.add_argument("--jobs", type=int, default=3)
parser.add_argument("--timeout", type=int, default=2400)
parser.add_argument("--skip-root", action="store_true",
                    help="check input links without assembling the full stage")
args = parser.parse_args()
root = (args.work/"links").resolve()
build = (args.work/"build").resolve()
logs = (args.work/"logs").resolve()
env = dict(os.environ)
env["LEAN_PATH"] = str(build) + os.pathsep + env["LEAN_PATH"]
modules = {path.stem:path for path in root.glob("*.lean")
           if not (args.skip_root and path.stem == "FrontierStep020Root")}
deps = {name:re.findall(r"^import (FrontierStep020\w+)$", path.read_text(),re.M)
        for name,path in modules.items()}


def valid(name):
    path = logs/(name+".log")
    return (build/(name+".olean")).is_file() and path.is_file() and healthy(path.read_text())


def compile_link(name):
    module = modules[name]
    is_root = name.endswith("Root")
    target = build
    if is_root:
        # Do not race the separate checker which may already be verifying the ordinary root.
        target = args.work/"linked"
        target.mkdir(exist_ok=True)
    audit = logs/(name+(".linked.log" if is_root else ".log"))
    with audit.open("w") as sink:
        run([env["LEAN_BIN"], "-j", "1", "--root="+str(root), "-M",
             "8200" if is_root else "2600", "-o", str(target/(name+".olean")), str(module)],
            env=env, stdout=sink, stderr=sink, timeout=300 if is_root else 140, check=True)
    if not healthy(audit.read_text()):
        raise RuntimeError("Unexpected axioms in "+name)
    print(name, "checked", flush=True)


remaining = set(modules)
timeout = time.monotonic() + args.timeout
active = {}
with ThreadPoolExecutor(max_workers=args.jobs) as pool:
    while remaining or active:
        if time.monotonic() >= timeout:
            raise TimeoutError("Waiting for the inputs to finish their checker")
        candidates = sorted(remaining, key=lambda n: (0 if "OldLink" in n else 1, n))
        for name in candidates:
            if len(active) == args.jobs:
                break
            if all(valid(dep) for dep in deps[name]):
                remaining.remove(name)
                if not valid(name):
                    active[pool.submit(compile_link,name)] = name
        if active:
            for future in wait(active, timeout=2,return_when=FIRST_COMPLETED).done:
                name = active.pop(future)
                try:
                    future.result()
                except Exception:
                    print("Failed",name,flush=True)
                    raise
        elif remaining:
            time.sleep(2)
