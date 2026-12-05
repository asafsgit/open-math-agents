"""Pass each emitted reflexivity witness to Lean's ordinary kernel check."""
from argparse import ArgumentParser
from pathlib import Path
import re

p = ArgumentParser(description=__doc__)
p.add_argument("source", type=Path)
p.add_argument("destination", type=Path)
p.add_argument("--include-tallies", action="store_true")
args = p.parse_args()
source = args.source.read_text()
if not source.startswith("module\n"):
    raise ValueError("Expected a modular Lean certificate")
if args.include_tallies:
    source, count = re.subn(r"\bby rfl\b", "by kernel_rfl", source)
else:
    source, count = re.subn(r"^(private theorem checked\d+ .+? := by) rfl$",
                            r"\1 kernel_rfl", source, flags=re.M)
if count < 16:
    raise ValueError(f"Expected at least 16 reflexivity witnesses, found {count}")
args.destination.write_text(source.replace("module\n", "module\nimport KernelRfl\n", 1))
print(count, "reflexivity witnesses")
