"""Expose the common subdivisions and verify alignment with a modular predecessor band."""
from argparse import ArgumentParser
from pathlib import Path
import re

p = ArgumentParser(description=__doc__)
p.add_argument("source", type=Path)
p.add_argument("destination", type=Path)
args = p.parse_args()
original = args.source.read_text()
header = re.match(r"^import (Frontier\w+Band\d+)\n", original)
if not header:
    raise ValueError("Expected a link with one predecessor band import")
name = args.source.stem
module = "module\npublic import " + header[1] + "\n\n@[expose] public section\n" + original[header.end():]
for helper in ("sparseTally", "mergeTally"):
    module = re.sub(rf"\b{helper}\b", name + "_" + helper, module)
module = re.sub(r"^private def ", "def ", module, flags=re.M)
args.destination.write_text(module)
