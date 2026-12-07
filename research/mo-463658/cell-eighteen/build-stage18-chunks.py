"""Check routing chunks as soon as the four-input-packet proofs are ready."""
from pathlib import Path
import subprocess
import sys
import time

work = Path('current').resolve()
source = work / 'stage17-detached'
build = work / 'lean-stage17-detached'
lean = work / 'toolchain/lean-4.33.1-linux/bin/lean'
deadline = time.monotonic() + 480
for low in range(0, 118, 5):
    hi = min(118, low + 5)
    for packet in range(max(4, 4 * low), 4 * hi):
        target = build / f'FrontierStage18InputPacket{packet:03}.olean'
        while not target.is_file() or time.time() - target.stat().st_mtime < 1:
            if time.monotonic() > deadline:
                raise SystemExit(f'Waiting on packet {packet:03}.')
            time.sleep(2)
    name = f'FrontierStage18RouteChunk{low:03}'
    subprocess.run([sys.executable, str(work / 'rebuild.py'), str(source), str(build), str(lean),
                    '1', name], check=True)
