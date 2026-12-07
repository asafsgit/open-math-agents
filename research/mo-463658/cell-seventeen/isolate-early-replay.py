"""Make the early-scan rebuild independent of the later cell-20 data."""
from pathlib import Path
from shutil import copytree
import re
import sys

source = Path(sys.argv[1]).resolve()
overlay = Path(sys.argv[2]).resolve()
copytree(source, overlay, dirs_exist_ok=True, ignore=lambda _, names: [name for name in names if not name.endswith(".lean")])

rules = {
    "FrontierCellTwentySnapshot": (
        ["FrontierNumericalReplay"],
        {"cellTwentySnapshot_depositPermutation", "cellTwentySnapshot_ways", "cellTwentySuccessor",
         "cellTwentySuccessor_matches", "cellTwentySnapshot_contact", "deposit_no_retirement",
         "cellTwentyFinished_unchanged", "cellTwentyExtendsPrefix"},
    ),
    "FrontierCellTwentyBandTally": (
        ["FrontierNumericalReplay"], {"band_ways", "band_contact", "band_tally_correct", "band_rows_match"},
    ),
    "FrontierCellTwentyBandSupport": (
        ["FrontierCellTwentyBandTally"], {"band_support_correct"},
    ),
    "FrontierCellTwentyOnePass": (
        ["FrontierCellTwentyBandTally", "FrontierCellTwentyBandSupport"], {"one_pass_rows_match"},
    ),
    "FrontierCellTwentyPrefixJoin": (
        ["FrontierNumericalReplay"], {"checkedSuccessorTable", "firstPilotComplete"},
    ),
    "FrontierOrderedEarlyScan": (
        ["FrontierOrderedSnapshot"], {"cellTwenty_from_orderedPrefix", "cellTwenty_from_checked_bool"},
    ),
}

header = re.compile(r"^(?:private )?(?:theorem|def|abbrev|structure) (\w+)|^#print axioms (\w+)|^end ", re.M)
for module, (imports, excluded) in rules.items():
    path = overlay / (module + ".lean")
    text = path.read_text()
    text = re.sub(r"\A(?:import [^\n]+\n)+", "".join(f"import {name}\n" for name in imports), text)
    parts = list(header.finditer(text))
    kept = [text[:parts[0].start()]]
    removed = set()
    for i, match in enumerate(parts):
        name = match[1] or match[2]
        start = match.start()
        stop = parts[i+1].start() if i+1 < len(parts) else len(text)
        if name in excluded:
            removed.add(name)
            continue
        # Comments are kept with a declaration only when that declaration survives.
        section = text[start:stop]
        if i+1 < len(parts) and parts[i+1][1] in excluded:
            section = re.sub(r"(?s)\n/--[^/]*?-/\s*\Z", "\n", section)
        kept.append(section)
    assert removed == excluded, (module, excluded - removed)
    body = "".join(kept)
    path.write_text(body)
