"""Check the same terminal-band assembly under legacy and modular imports."""
from argparse import ArgumentParser
from pathlib import Path
from time import monotonic
import os

p = ArgumentParser(description=__doc__)
p.add_argument("work", type=Path)
p.add_argument("build", type=Path)
args = p.parse_args()
src = (args.work / "src").resolve()
modular = src / "FrontierNineteenModularBands.lean"
count = src / "FrontierNineteenModularCount.lean"
legacy = src / "FrontierNineteenLegacyBands.lean"
legacy_body = modular.read_text().replace("module\n", "", 1)
legacy_body = legacy_body.replace("public import ", "import ").replace("@[expose] public def ", "def ")
legacy_body = legacy_body.replace("public theorem ", "theorem ")
count_body = count.read_text().split("namespace MO463658.FrontierCounter.Nineteen\n", 1)[1]
count_body = count_body.rsplit("end MO463658.FrontierCounter.Nineteen", 1)[0]
legacy.write_text(legacy_body.replace("end MO463658.FrontierCounter.Nineteen",
    count_body.replace("public theorem ", "theorem ") + "\nend MO463658.FrontierCounter.Nineteen"))
lean = os.environ["LEAN_BIN"]
for variant, file, path in (
    ("modular", count, str(args.build.resolve())),
    ("legacy", legacy, os.environ["LEAN_PATH"]),
):
    print(variant, flush=True)
    start = monotonic()
    command = ["timeout", "150", lean, "-j", "1", "-M", "2700", "--root=" + str(src), str(file)]
    pid = os.posix_spawnp(command[0], command, dict(os.environ, LEAN_PATH=path))
    _, status, usage = os.wait4(pid, 0)
    code = os.waitstatus_to_exitcode(status)
    print(f"{variant}: status {code}, {monotonic()-start:.2f}s, {usage.ru_maxrss} KiB peak RSS", flush=True)
    if code:
        raise SystemExit(code)
