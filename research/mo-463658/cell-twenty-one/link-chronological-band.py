"""Move the generic proof of a chronological link out of its concrete range."""
from pathlib import Path
import re
import sys

source = Path(sys.argv[1])
first, last = map(int, sys.argv[2:])
for index in range(first, last + 1):
    suffix = f"{index:02}"
    path = source / f"FrontierStage15RangeLink{suffix}.lean"
    text = path.read_text()
    if "import FrontierCheckedBandLink" in text:
        continue
    first_line = re.search(r"  have selected := .*", text)[0]
    lo, hi = re.search(r"keepBand (\d+) (\d+)", first_line).groups()
    start = text.index("  have valid :=")
    stop = text.index("\n\n#print axioms", start)
    generic = f"""  exact StagePrefix.withCheckedDeposits 13 stage15Cell stageRows14 stage15_inputDistinct
    {lo} {hi} prior (by decide) stage15RangeSelected{suffix} stage15RangeRows{suffix}
    selected stage15_rangeIn{suffix} stage15_rangeValues{suffix}
    stage15_rangeSupport{suffix} stage15_rangeOrdered{suffix}"""
    path.write_text("import FrontierCheckedBandLink\n" + text[:start] + generic + text[stop:])
