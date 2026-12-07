"""Join a bounded list of checked cell-15 key ranges."""
import argparse
from pathlib import Path
import re

parser = argparse.ArgumentParser(description=__doc__)
parser.add_argument("source", type=Path)
parser.add_argument("previous", type=int)
parser.add_argument("end", type=int)
args = parser.parse_args()
assert 0 <= args.previous < args.end <= 87
band_numbers = range(args.previous + 1, args.end + 1)
previous = f"FrontierStage15LinkedThrough{args.previous:02}"
suffix = f"{args.end:02}"
last_link = (args.source / f"FrontierStage15RangeLink{suffix}.lean").read_text()
upper = re.search(r"\) (\d+) := by", last_link)[1]
imports = "".join(f"import FrontierStage15RangeLink{i:02}\n" for i in band_numbers)
steps = "".join(f"\n    |> stage15Advance{i:02} stage15_stageExpected" for i in band_numbers)
path = args.source / f"FrontierStage15LinkedThrough{suffix}.lean"
assert not path.exists()
path.write_text(f"""import {previous}
{imports}
set_option autoImplicit false

namespace MO463658.FrontierCounter.Twenty

def stage15LinkedThrough{suffix} : StagePrefix (StageTable 13 stage15Cell stageRows14) {upper} :=
  stage15LinkedThrough{args.previous:02}{steps}

#print axioms stage15LinkedThrough{suffix}

end MO463658.FrontierCounter.Twenty
""")
