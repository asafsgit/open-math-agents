"""Use structural verification for an emitted upper merge or destination band."""
from argparse import ArgumentParser
from pathlib import Path
import re

from pack_leaf import packed


TALLIES = re.compile(r"^(private def (?:left|right|merged) : List \(Nat × Tally\) := )\[(.*?)\]$", re.M | re.S)
SUMMARY = re.compile(r"(⟨⟨\d+, \d+⟩, )\[(.*?)\]⟩", re.S)


def normalize_aliases(rows: str) -> str:
    # Both emitted names have the identical sparse tally definition.
    return rows.replace("mergeTally", "sparseTally")


def band(source: str, packed_rows: bool = False) -> str:
    pattern = "(by cbv) (by cbv) (by cbv <;> rfl)"
    if source.count(pattern) != 1:
        raise ValueError("Expected exactly one emitted band check")
    head = "import FrontierKernelMerge\n"
    if packed_rows:
        source, count = TALLIES.subn(lambda m: m[1] + packed("input", normalize_aliases(m[2])), source)
        if count != 3:
            raise ValueError("Expected three emitted band row lists")
        head += "import FrontierWordCodec\n"
    return head + source.replace(
        pattern, "(by rfl) (by rfl)\n    (tally_merge_of_kernel_check _ _ _ (by rfl))")


def upper(source: str, packed_rows: bool = False) -> str:
    pattern = "  cbv <;> rfl\n"
    if source.count(pattern) != 1 or "  change combineSummaries " not in source:
        raise ValueError("Expected exactly one emitted summary check on literal children")
    head = "import FrontierKernelMerge\n"
    if packed_rows:
        source, count = SUMMARY.subn(lambda m: m[1] + packed("input", normalize_aliases(m[2])) + "⟩", source)
        if count != 3:
            raise ValueError("Expected one target summary and two literal child summaries")
        head += "import FrontierWordCodec\n"
    return head + source.replace(pattern, "  exact combine_of_kernel_check _ _ _ (by rfl)\n")


if __name__ == "__main__":
    parser = ArgumentParser(description=__doc__)
    parser.add_argument("kind", choices=("band", "upper"))
    parser.add_argument("input", type=Path)
    parser.add_argument("output", type=Path)
    parser.add_argument("--packed", action="store_true")
    args = parser.parse_args()
    convert = band if args.kind == "band" else upper
    args.output.write_text(convert(args.input.read_text(), args.packed))
