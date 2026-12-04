"""Compare the cell-20 candidate with the independent C++ rectangle counter."""
from argparse import ArgumentParser
from hashlib import sha256
from pathlib import Path
import re
from subprocess import run
from tempfile import TemporaryDirectory

from pack_leaf import parse_row

parser = ArgumentParser(description=__doc__)
parser.add_argument("counter", type=Path)
parser.add_argument("root", type=Path, help="generated FrontierStep020Root.lean")
args = parser.parse_args()
expected = re.search(
    r"^def target_value : BatchSummary := ⟨⟨(\d+), (\d+)⟩, \[(.*?)\]⟩$",
    args.root.read_text(), re.M | re.S,
)
if expected is None:
    raise ValueError("Missing candidate snapshot")
lines = [f"finished {expected[1]} {expected[2]}"]
for row in expected[3].splitlines():
    fields = parse_row("input", row.strip().removesuffix(","))
    lines.append(" ".join(map(str, fields)))
expected_dump = "\n".join(lines) + "\n"

source = args.counter.read_text().replace("#include <unordered_map>",
                                           "#include <unordered_map>\n#include <vector>")
marker = "        active.swap(next);"
if source.count(marker) != 1:
    raise ValueError("Expected one state update in the counter")
source = source.replace(marker, marker + """
        if (index + 1 == 20) {
            std::cout << "finished " << finished[0] << ' ' << finished[1] << '\\n';
            std::vector<U> keys;
            keys.reserve(active.size());
            for (const auto& entry : active) keys.push_back(entry.first);
            std::sort(keys.begin(), keys.end());
            for (U key : keys) {
                const Tally& tally = active.at(key);
                std::cout << key << ' ' << tally.ways;
                for (int lane = 0; lane < labels_limit; ++lane) {
                    const Pair& score = tally.contacts[lane];
                    if (score[0] || score[1])
                        std::cout << ' ' << lane << ' ' << score[0] << ' ' << score[1];
                }
                std::cout << '\\n';
            }
            return 0;
        }
""")
with TemporaryDirectory(prefix="mo-463658-snapshot-") as work:
    source_path = Path(work) / "counter.cpp"
    executable = Path(work) / "counter"
    source_path.write_text(source)
    run(["g++", "-std=c++20", "-O3", "-Wall", "-Wextra", "-Werror", str(source_path),
         "-o", str(executable)], check=True)
    for flag in ("0", "1"):
        result = run([str(executable), "13", "37", "4", flag], check=True,
                     capture_output=True, text=True)
        if result.stdout != expected_dump:
            raise ValueError(f"State or tally mismatch for blocked pattern {flag}")
        print(f"Pattern {flag}: all {len(lines)-1:,} states, live scores and finished totals match.")
print("Canonical state and tallies SHA-256", sha256(expected_dump.encode()).hexdigest())
