"""Use the structurally computed sort and merge certificates in generated leaves."""
from argparse import ArgumentParser
from pathlib import Path
import re

BATCH = re.compile(r"^private def (target[LR]+) : DepositBatches := \.batch (output\d+)$", re.M)
CHECK = re.compile(r"^((?:private )?theorem (target[LR]+)_checked : \2\.summary = \2_value :=) by cbv <;> rfl$", re.M)
MERGE = re.compile(r"^(private theorem target[LR]+_merge : combineSummaries .* :=) by cbv <;> rfl$", re.M)


def structural(source: str) -> str:
    batches = dict(BATCH.findall(source))
    output, leaves = CHECK.subn(lambda m: m[1] +
        f"\n  leaf_of_kernel_check {batches[m[2]]} _ (by rfl)", source)
    output, joins = MERGE.subn(lambda m: m[1] +
        "\n  combine_of_kernel_check _ _ _ (by rfl)", output)
    if leaves != len(batches) or joins != leaves - 1:
        raise ValueError("The emitted leaf does not have the expected binary certificate tree")
    if "import FrontierWordCodec" in output:
        return "import FrontierKernelLeaf\n" + output
    return output.replace("import FrontierSummaryCertificates", "import FrontierKernelLeaf", 1)


if __name__ == "__main__":
    parser = ArgumentParser(description=__doc__)
    parser.add_argument("input", type=Path)
    parser.add_argument("output", type=Path)
    args = parser.parse_args()
    args.output.write_text(structural(args.input.read_text()))
