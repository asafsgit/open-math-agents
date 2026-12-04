"""Generate and check cell 20 of the rectangle replay from the checked prefix."""
from argparse import ArgumentParser
from concurrent.futures import FIRST_COMPLETED, ThreadPoolExecutor, wait
from datetime import datetime, timezone
from itertools import product
import os
from pathlib import Path
import re
from subprocess import CalledProcessError, TimeoutExpired, run

from band_root import main as write_bands
from split_step_020 import split
from pack_leaf import convert as pack_leaf, parse_row
from structural_leaf import structural as structural_leaf
from structural_merge import band as structural_band, upper as structural_upper


def write_predecessor_rows(checked_source, output):
    root = checked_source.read_text()
    value = re.search(
        r"^def target_value : BatchSummary := ⟨⟨[0-9, ]+⟩, \[(.*?)\]⟩$",
        root, re.M | re.S,
    )
    if value is None:
        raise ValueError("Expected the checked predecessor summary in the previous root source")
    with output.open("w") as sink:
        for line in value[1].splitlines():
            row = parse_row("input", line.strip().removesuffix(","))
            print(*row, file=sink)


def check_all(lean, source, work, jobs, mode, predecessor_source=None):
    generated = work / "generated"
    band_dir = work / "bands"
    build = work / "build"
    logs = work / "logs"
    for folder in (generated, band_dir, build, logs):
        folder.mkdir(parents=True, exist_ok=True)

    env = dict(os.environ)
    env["LEAN_PATH"] = str(build.resolve()) + os.pathsep + env.get("LEAN_PATH", "")

    def validate_file(path, optimized=False):
        module = path.stem
        out = build / (module + ".olean")
        log = logs / (module + ".log")
        with log.open("w") as sink:
            if module in {"FrontierStep020Join", "FrontierStep020Root"}:
                memory = "8200"
            elif module.startswith("FrontierStep020Upper") and len(module.removeprefix("FrontierStep020Upper")) <= 3:
                memory = "4200"
            else:
                memory = "1900"
            run([lean, "-j", "1", "-M", memory, "--root=" + str(path.parent.resolve()), "-o", str(out), str(path.resolve())],
                env=env, stdout=sink, stderr=sink, check=True, timeout=600 if module.endswith("Root") else (300 if optimized else 220))
        if not healthy(log.read_text()):
            raise RuntimeError(f"{module}: unexpected axiom or warning")
        return module

    prepared = work / "structural"
    prepared.mkdir(exist_ok=True)

    def check_file(path):
        module = path.stem
        out = build / (module + ".olean")
        log = logs / (module + ".log")
        if out.is_file() and log.is_file() and healthy(log.read_text()):
            return module
        is_part = module.startswith("FrontierStep020Part")
        is_band = module.startswith("FrontierStep020Band")
        is_unbanded_merge = module.startswith("FrontierStep020Upper") and path.parent == generated
        if mode != "original" and (is_part or is_band or is_unbanded_merge):
            text = path.read_text()
            packed_rows = mode == "packed" or (mode == "packed-leaves" and is_part)
            try:
                if is_part:
                    if packed_rows:
                        text = pack_leaf(text, pack_summaries=True)
                    text = structural_leaf(text)
                elif is_band:
                    text = structural_band(text, packed_rows)
                else:
                    text = structural_upper(text, packed_rows)
                optimized = prepared / path.name
                optimized.write_text(text)
                return validate_file(optimized, optimized=True)
            except (ValueError, CalledProcessError, TimeoutExpired, RuntimeError) as err:
                if log.is_file():
                    log.replace(logs / (module + ".structural.log"))
                print(f"{module}: structural check returned {type(err).__name__}; using the original checker", flush=True)
        return validate_file(path)

    if mode != "original":
        for name in ("FrontierKernelMerge", "FrontierKernelLeaf"):
            check_file(source.parent / (name + ".lean"))
        if mode in {"packed", "packed-leaves"}:
            # The source equality binds decoded inputs to the actual predecessor list.
            codec = source.parent / "FrontierWordCodec.lean"
            run([lean, "--root=" + str(codec.parent.resolve()), "-o", str(build / "FrontierWordCodec.olean"), str(codec)],
                env=env, check=True, timeout=120)
    data = generated / "Step020Data.txt"
    if not data.exists():
        if predecessor_source is None:
            raise ValueError("Pass --predecessor-source with the generated, checked cell 19 root source")
        tape = generated / "predecessor-rows.txt"
        temporary = generated / "Step020Data.tmp"
        write_predecessor_rows(predecessor_source, tape)
        with (logs / "generator.log").open("w") as sink:
            run([lean, "-j", "1", "-M", "7200", str(source / "GenerateStagedTargetStep020.lean")],
                env=dict(env, MO_FRONTIER_OUTPUT=str(temporary), MO_FRONTIER_PREDECESSORS=str(tape)),
                stdout=sink, stderr=sink, check=True, timeout=240)
        temporary.replace(data)
    split(data, generated)
    for label in ("", "L", "R", *map("".join, product("LR", repeat=2))):
        name = f"FrontierStep020Upper{label}" if label else "FrontierStep020Root"
        write_bands(data, generated / (name + ".lean"), band_dir, 384, label)
    modules = {p.stem: p for p in generated.glob("*.lean")}
    modules.update({p.stem: p for p in band_dir.glob("*.lean")})
    join = source.parent / "FrontierStep020Join.lean"
    modules[join.stem] = join
    modules.pop("FrontierStep020Root")
    print("Generated cell 20 candidate and checking all component modules", flush=True)
    upstream = {}
    for module, path in modules.items():
        imports = (line.split()[1] for line in path.read_text().splitlines() if line.startswith("import "))
        upstream[module] = {name for name in imports if name in modules}

    def priority(module):
        # Check bands during leaf checking so each merge can start as soon as its two children finish.
        if "Band" in module:
            return 1, module
        if "Part" in module:
            return 2, module
        return 0, module

    eligible = set(modules)
    completed = set()
    active = {}
    with ThreadPoolExecutor(max_workers=jobs) as pool:
        while eligible or active:
            ready = sorted((m for m in eligible if upstream[m] <= completed), key=priority)
            for module in ready[:jobs-len(active)]:
                eligible.remove(module)
                active[pool.submit(check_file, modules[module])] = module
            assert active, "Cyclic module dependencies"
            for future in wait(active, return_when=FIRST_COMPLETED).done:
                module = active.pop(future)
                try:
                    completed.add(future.result())
                except Exception:
                    print(f"Failed {module}. See {logs / (module + '.log')}", flush=True)
                    raise
                print(datetime.now(timezone.utc).strftime("%H:%M:%S"), module, "checked", flush=True)


def healthy(log):
    if "error:" in log or "sorry" in log or "depends on axioms" not in log:
        return False
    endings = log.split("depends on axioms: [")[1:]
    allowed = {"propext", "Classical.choice", "Quot.sound"}
    return all(set(part.split("]", 1)[0].replace(" ", "").replace("\n", "").split(",")) <= allowed
               for part in endings)


if __name__ == "__main__":
    parser = ArgumentParser(description=__doc__)
    parser.add_argument("work", type=Path)
    parser.add_argument("--jobs", type=int, default=6)
    parser.add_argument("--lean", default=os.environ.get("LEAN_BIN", "lean"))
    parser.add_argument("--mode", choices=("original", "structural", "packed-leaves", "packed"), default="original")
    parser.add_argument("--predecessor-source", type=Path,
                        help="generated and checked FrontierNineteenRoot.lean")
    args = parser.parse_args()
    check_all(args.lean, Path(__file__).resolve().parent, args.work.resolve(), args.jobs, args.mode,
              args.predecessor_source)
