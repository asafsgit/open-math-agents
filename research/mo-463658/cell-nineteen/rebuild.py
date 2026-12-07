"""Rebuild the selected Lean dependency closure, checking every source."""
from concurrent.futures import ThreadPoolExecutor, wait, FIRST_COMPLETED
from pathlib import Path
import os, re, subprocess, sys, time

root = Path(sys.argv[1]).resolve()
build = Path(sys.argv[2]).resolve()
lean = Path(sys.argv[3]).resolve()
workers = int(sys.argv[4])
build.mkdir(parents=True, exist_ok=True)
imports = {}
dependents = {}
pattern = re.compile(r"^\s*(?:public )?import\s+([^\n]+)", re.M)

def index(name):
    if name in imports:
        return
    source = root / (name + ".lean")
    if not source.exists():
        if name.split(".")[0] in ("Init", "Lean", "Std"):
            return
        raise FileNotFoundError(source)
    dependencies = {
        module for text in pattern.findall(source.read_text())
        for module in text.split("--", 1)[0].split()
        if (root / (module + ".lean")).is_file()
        or module.split(".")[0] not in ("Init", "Lean", "Std")
    }
    imports[name] = dependencies
    for dep in dependencies:
        dependents.setdefault(dep, set()).add(name)
        index(dep)

for target in sys.argv[5:]:
    index(target)

remaining_dependents = {name: len(dependents.get(name, ())) for name in imports}
scores = dict.fromkeys(imports, 1)
leaves = [name for name, count in remaining_dependents.items() if count == 0]
visited = 0
while leaves:
    child = leaves.pop()
    visited += 1
    for dependency in imports[child]:
        scores[dependency] = max(scores[dependency], scores[child] + 1)
        remaining_dependents[dependency] -= 1
        if remaining_dependents[dependency] == 0:
            leaves.append(dependency)
if visited != len(imports):
    raise ValueError("The selected Lean dependency graph contains a cycle")

saved = {n for n in imports if (build / (n + ".olean")).is_file()}
unbuilt = set(imports) - saved
ready = {n for n in unbuilt if imports[n] <= saved}
environment = dict(os.environ, LEAN_PATH=str(build))

def compile_one(name):
    log = build / (name + ".log")
    before = time.monotonic()
    with log.open("w") as stream:
        run = subprocess.run(
            [str(lean), "-j1", "-o", str(build / (name + ".olean")), name + ".lean"],
            cwd=root, env=environment, stdout=stream, stderr=subprocess.STDOUT,
        )
    if run.returncode:
        (build / (name + ".olean")).unlink(missing_ok=True)
        raise RuntimeError(f"{name} failed ({run.returncode}). See {log}")
    return name, time.monotonic() - before

print(f"Selected {len(imports)} modules, {len(saved)} already built", flush=True)
with ThreadPoolExecutor(max_workers=workers) as pool:
    active = set()
    while ready or active:
        while ready and len(active) < workers:
            n = min(ready, key=lambda n: (-scores[n], n))
            ready.remove(n)
            active.add(pool.submit(compile_one, n))
        done, active = wait(active, return_when=FIRST_COMPLETED)
        for f in done:
            n, seconds = f.result()
            saved.add(n)
            unbuilt.remove(n)
            if len(saved) % 15 == 0 or n in sys.argv[5:]:
                print(f"{len(saved)}/{len(imports)}  {n}  {seconds:.2f}s", flush=True)
            for child in dependents.get(n, []):
                if child in unbuilt and imports[child] <= saved:
                    ready.add(child)
if unbuilt:
    raise RuntimeError(f"Unfinished: {sorted(unbuilt)}")
