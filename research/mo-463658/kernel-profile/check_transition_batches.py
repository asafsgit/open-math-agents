"""Check transition batches against the separately verified input lists."""
from argparse import ArgumentParser
from pathlib import Path
from subprocess import CalledProcessError, TimeoutExpired, run
from time import monotonic
import hashlib
import os
import re
import sys

p = ArgumentParser(description=__doc__)
p.add_argument("leaves", type=Path)
p.add_argument("structural_converter", type=Path)
p.add_argument("work", type=Path)
p.add_argument("build", type=Path)
p.add_argument("--start", type=int, default=0)
p.add_argument("--limit", type=int)
p.add_argument("--kernel-rfl", choices=("inputs", "all"))
args = p.parse_args()
work = args.work.resolve()
src = work / "src"
structural = work / "structural"
audits = work / "logs"
build = args.build.resolve()
for folder in (src, structural, audits):
    folder.mkdir(parents=True, exist_ok=True)
source_files = sorted(args.leaves.glob("FrontierNineteenPart*.lean"))
if len(source_files) != 128 or not (0 <= args.start <= len(source_files)):
    raise ValueError("Expected 128 cell-19 batches and a valid starting index")
end = None if args.limit is None else args.start + args.limit
converter = Path(__file__).with_name("modular_leaf.py")
lean = os.environ.get("LEAN_BIN", "lean")
env = dict(os.environ, LEAN_PATH=str(build))
version = run([lean, "--version"], capture_output=True, check=True).stdout
allowed = {"propext", "Classical.choice", "Quot.sound"}
failures = []

def audit_passed(path, module):
    report = path.read_text()
    label = module.removeprefix("FrontierNineteenPart")
    expected = {f"target{label}_source", f"target{label}_checked"}
    names = set(re.findall(r"\.(target[LR]+_(?:source|checked))' ", report))
    sets = re.findall(r"depends on axioms: \[([^\]]*)\]", report)
    return ("sorry" not in report and names == expected and len(sets) == len(expected)
            and all(not set(re.split(r",\s*", used)) - allowed for used in sets))

for file in source_files[args.start:end]:
    started = monotonic()
    intermediate = structural / file.name
    source = src / file.name
    log = audits / f"{file.stem}.log"
    stamp = audits / f"{file.stem}.sha256"
    output = build / f"{file.stem}.olean"
    companions = [output, output.with_suffix(".olean.private"), output.with_suffix(".olean.server")]
    try:
        run([sys.executable, str(args.structural_converter), str(file), str(intermediate)], check=True)
        run([sys.executable, str(converter), "--reuse-input-data", str(intermediate), str(source)],
            check=True)
        if args.kernel_rfl:
            transformed = structural / f"kernel-{file.name}"
            transform = [
                sys.executable, str(Path(__file__).with_name("use_kernel_rfl.py")),
                str(source), str(transformed),
            ]
            if args.kernel_rfl == "all":
                transform.append("--include-tallies")
            with (audits / f"{file.stem}.transform.log").open("w") as sink:
                run(transform, stdout=sink, stderr=sink, check=True)
            source.write_bytes(transformed.read_bytes())
        imports = re.findall(r"^(?:public )?import (\w+)$", source.read_text(), re.M)
        fingerprint = hashlib.sha256(version + source.read_bytes())
        for name in imports:
            fingerprint.update((build / f"{name}.olean").read_bytes())
        key = fingerprint.hexdigest()
        if (stamp.is_file() and stamp.read_text() == key and log.is_file()
            and audit_passed(log, file.stem)
            and all(x.is_file() and x.stat().st_size > 0 for x in companions)):
            print(file.stem, "already audited", flush=True)
            continue
        with log.open("w") as sink:
            run([lean, "-j", "1", "-M", "1850", "--root=" + str(src), "-o", str(output), str(source)],
                env=env, stdout=sink, stderr=sink, check=True, timeout=300)
        if (not audit_passed(log, file.stem)
            or not all(x.is_file() and x.stat().st_size > 0 for x in companions)):
            raise ValueError(f"Incomplete proof audit in {file.stem}")
        stamp.write_text(key)
        print(file.stem, f"checked in {monotonic()-started:.1f}s", flush=True)
    except (CalledProcessError, TimeoutExpired, OSError, ValueError) as error:
        failures.append(file.stem)
        print(file.stem, "needs review:", error, flush=True)

if failures:
    raise SystemExit(f"{len(failures)} batches need review")
