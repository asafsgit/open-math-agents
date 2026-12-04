"""Pack explicit precursor and deposit literals in one emitted Lean leaf module."""
from argparse import ArgumentParser
from pathlib import Path
import re

WORD_BITS = 64
CHUNK_WORDS = 128
TALLY = re.compile(r"\((\d+), \{ ways := (\d+) \}\)|\((\d+), sparseTally (\d+) \[(.*)\]\)")
DEPOSIT = re.compile(r"\.finished ⟨(\d+), (\d+)⟩|\.live (\d+) (\d+) ⟨(\d+), (\d+)⟩ \[(.*)\]")
LANE = re.compile(r"\((\d+), ⟨(\d+), (\d+)⟩\)")
LITERAL = re.compile(r"^(private def (input|output)\d+ : .*? := )\[(.*?)\]$", re.M | re.S)
SUMMARY = re.compile(r"^((?:private )?def target[LR]+_value : BatchSummary := ⟨⟨\d+, \d+⟩, )\[(.*?)\]⟩$", re.M | re.S)


def lanes(value: str):
    matches = list(LANE.finditer(value))
    if ", ".join(match[0] for match in matches) != value:
        raise ValueError(f"Malformed contact lane list: {value}")
    return [int(n) for m in matches for n in m.groups()]


def parse_row(kind: str, row: str):
    if kind == "input":
        m = TALLY.fullmatch(row)
        if not m:
            raise ValueError(f"Malformed tally row: {row}")
        return list(map(int, m.group(1, 2))) if m[1] else [int(m[3]), int(m[4]), *lanes(m[5])]
    m = DEPOSIT.fullmatch(row)
    if not m:
        raise ValueError(f"Malformed deposit row: {row}")
    if m[1]:
        return [0, int(m[1]), int(m[2])]
    return [1, *map(int, m.group(3, 4, 5, 6)), *lanes(m[7])]


def packed(kind: str, rows: str):
    values = [parse_row(kind, row.strip().removesuffix(",")) for row in rows.splitlines() if row.strip()]
    words = [word for row in values for word in [len(row), *row]]
    if any(x >= 1 << WORD_BITS for x in words):
        raise ValueError("A certificate field exceeds its 64-bit word")
    name = "chunkEntries" if kind == "input" else "chunkDeposits"
    chunks = []
    for offset in range(0, len(words), CHUNK_WORDS):
        chunk = words[offset:offset + CHUNK_WORDS]
        number = sum(word << (WORD_BITS * k) for k, word in enumerate(chunk))
        chunks.append(f"({len(chunk)}, 0x{number:x})")
    return f"WordCodec.{name} {len(values)} [{', '.join(chunks)}]"


def convert(source: str, pack_summaries: bool = False):
    output, n = LITERAL.subn(lambda m: m[1] + packed(m[2], m[3]), source)
    if n == 0:
        raise ValueError("No batch literals were found")
    if pack_summaries:
        output = SUMMARY.sub(lambda m: m[1] + packed("input", m[2]) + "⟩", output)
    return output.replace("import FrontierSummaryCertificates", "import FrontierWordCodec", 1)


if __name__ == "__main__":
    parser = ArgumentParser(description=__doc__)
    parser.add_argument("input", type=Path)
    parser.add_argument("output", type=Path)
    parser.add_argument("--summaries", action="store_true")
    args = parser.parse_args()
    args.output.write_text(convert(args.input.read_text(), args.summaries))
