"""Check one range's key ordering separately from the chronological scan."""
from pathlib import Path
import sys

source = Path(sys.argv[1])
first, last = map(int, sys.argv[2:])
for index in range(first, last + 1):
    suffix = f"{index:02}"
    link = source / f"FrontierStage15RangeLink{suffix}.lean"
    name = f"FrontierStage15RangeOrder{suffix}"
    content = link.read_text()
    old = f"  have order : increasingKeys (stage15RangeRows{suffix}.map Prod.fst) = true := rfl"
    if old not in content:
        assert f"import {name}" in content
        continue
    (source / (name + ".lean")).write_text(f"""import FrontierStage15RangeProof{suffix}
import FrontierTreeKeys

set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 36000000

namespace MO463658.FrontierCounter.Twenty

theorem stage15_rangeOrdered{suffix} :
    increasingKeys (stage15RangeRows{suffix}.map Prod.fst) = true := rfl

#print axioms stage15_rangeOrdered{suffix}

end MO463658.FrontierCounter.Twenty
""")
    link.write_text(content
        .replace(f"import FrontierStage15RangeProof{suffix}", f"import {name}")
        .replace(old, f"  have order := stage15_rangeOrdered{suffix}"))
