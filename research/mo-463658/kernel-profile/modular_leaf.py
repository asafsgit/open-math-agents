"""Retain the checked leaf's telescope while exposing its portable inputs."""
from argparse import ArgumentParser
from pathlib import Path
import re

p = ArgumentParser(description=__doc__)
p.add_argument("source", type=Path)
p.add_argument("destination", type=Path)
p.add_argument("--reuse-input-data", action="store_true")
args = p.parse_args()
source = args.source.read_text()
if not source.startswith("import FrontierKernelLeaf\n"):
    raise ValueError("Expected the structural certificate leaf")
header, body = source.split("set_option autoImplicit", 1)
module = "module\n" + header.replace("import ", "public import ")
if args.reuse_input_data:
    label = args.source.stem.removeprefix("FrontierNineteenPart")
    module += f"public import FrontierNineteenInputData{label}\n"
    body, count = re.subn(r"^private def input\d+ : List \(Nat × Tally\) := .*?(?=\nprivate def output)", "",
                          body, flags=re.M | re.S)
    if count != 16:
        raise ValueError("Expected sixteen input literals")
    body, count = re.subn(rf"^def target{label}_inputs : List \(Nat × Tally\) := .*?$",
                          f"abbrev target{label}_inputs := InputData.target{label}_inputs",
                          body, flags=re.M)
    if count != 1:
        raise ValueError("Expected one input aggregation")
    body = re.sub(r"\binput\d+\b", lambda m: "InputData." + m[0], body)

module += "import all Init.Data.Array.Basic\n\n@[expose] public section\n\n"
body = re.sub(r"^private def ", "def ", body, flags=re.M)
for shared in ("sparseTally", "rectangle"):
    body = re.sub(rf"\b{shared}\b", f"{args.source.stem}_{shared}", body)
args.destination.write_text(module + "set_option autoImplicit" + body)
