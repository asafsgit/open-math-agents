"""Finish or resume the cell-19 proof after packet and output replay."""
from pathlib import Path
import subprocess
import sys
import time

work = Path('current').resolve()
source = work / 'stage17-detached'
build = work / 'lean-stage17-detached'
lean = work / 'toolchain/lean-4.33.1-linux/bin/lean'
deadline = time.monotonic() + 1300

def ready(name):
    obj = build / (name + ".olean")
    return obj.is_file() and time.time() - obj.stat().st_mtime >= 2

def wait_for(names):
    for name in names:
        while not ready(name):
            if time.monotonic() > deadline:
                raise SystemExit(f"Waiting on {name}.")
            time.sleep(2)

def check(workers, *names):
    subprocess.run([sys.executable, str(work / "rebuild.py"), str(source),
                    str(build), str(lean), str(workers), *names], check=True)

wait_for(f"FrontierStage19InputPacket{i:03}" for i in range(4, 564))
for low in range(0, 141, 5):
    chunk = f"FrontierStage19RouteChunk{low:03}"
    if not ready(chunk):
        check(2, chunk)
check(2, "FrontierStage19FullRouting", "FrontierStage19BoundsPrefix140")
wait_for(f"FrontierStage19Output{i:03}" for i in range(170))
check(5, "FrontierVerifiedNineteen")
