"""Retain the checked leaf's telescope while exposing its portable inputs."""
from argparse import ArgumentParser
from pathlib import Path
import re

p = ArgumentParser(description=__doc__)
p.add_argument("source", type=Path)
p.add_argument("destination", type=Path)
args = p.parse_args()
source = args.source.read_text()
if not source.startswith("import FrontierKernelLeaf\nimport FrontierWordCodec\n"):
    raise ValueError("Expected the packed structural certificate leaf")
header, body = source.split("set_option autoImplicit", 1)
module = "module\n" + header.replace("import ", "public import ")
module += "import all Init.Data.Array.Basic\n\n@[expose] public section\n\n"
body = re.sub(r"^private def ", "def ", body, flags=re.M)
for shared in ("sparseTally", "rectangle"):
    body = re.sub(rf"\b{shared}\b", f"{args.source.stem}_{shared}", body)
args.destination.write_text(module + "set_option autoImplicit" + body)
