"""Restore the saved cell-20 proof rules beside the detached scan."""
from pathlib import Path
import re
import sys

original, target = (Path(value) for value in sys.argv[1:])
ns = "MO463658.FrontierCounter.Twenty"
header = re.compile(r"^(?:private )?(?:theorem|def|abbrev) (\w+)|^#print axioms \w+|^end ", re.M)

def get_declarations(module, names):
    source = (original / (module + ".lean")).read_text()
    locations = list(header.finditer(source))
    found = {}
    for first, next_ in zip(locations, locations[1:]):
        name = first[1]
        if name in names:
            declaration = source[first.start():next_.start()].strip()
            # Remove an outer doc comment for the following declaration.
            declaration = re.sub(r"\n\n/--(?:(?!-/).)*-/\s*$","",declaration,flags=re.S)
            found[name] = declaration
    assert set(found) == set(names), (module, found.keys())
    return [found[name] for name in names]

def install(name, text):
    file = target / (name + ".lean")
    if not file.exists() or file.read_text() != text:
        file.unlink(missing_ok=True)
        file.write_text(text)

def assemble(module, imports, blocks, audit):
    declarations = "\n\n".join(declaration
                               for src, names in blocks for declaration in get_declarations(src, names))
    deps = "".join(f"import {name}\n" for name in imports)
    axioms = "".join(f"#print axioms {name}\n" for name in audit)
    install(module,f"""{deps}
set_option autoImplicit false
set_option maxRecDepth 100000
set_option maxHeartbeats 40000000

namespace {ns}
open MO463658.FrontierCounterGeometry (certificateRectangle)

{declarations}

{axioms}
end {ns}
""")

core = "FrontierCellTwentyLegacyReplayRules"
assemble(core, ["FrontierCellTwentyKeys", "FrontierCellTwentyOnePass"], [
    ("FrontierCellTwentySnapshot", [
        "cellTwentySnapshot_depositPermutation", "cellTwentySnapshot_ways",
        "cellTwentySuccessor", "cellTwentySuccessor_matches",
        "cellTwentySnapshot_contact", "deposit_no_retirement",
        "cellTwentyFinished_unchanged", "cellTwentyExtendsPrefix",
    ]),
    ("FrontierCellTwentyBandTally", [
        "sum_filter_zero", "band_ways", "band_contact", "landsAt",
        "at_key_ways", "at_key_contact", "band_tally_correct", "band_rows_match",
    ]),
    ("FrontierCellTwentyBandSupport", ["liveKey_mem","band_support_correct"]),
    ("FrontierCellTwentyOnePass", ["one_pass_rows_match"]),
], ["cellTwentyExtendsPrefix", "band_tally_correct", "band_support_correct",
    "one_pass_rows_match"])

prefix = "FrontierCellTwentyLegacyPrefixRules"
assemble(prefix, ["FrontierCellTwentyPilotCoverage", "FrontierCellTwentyPrefixJoin"], [
    ("FrontierCellTwentyPrefixJoin", ["checkedSuccessorTable","firstPilotComplete"]),
], ["firstPilotComplete"])

for name in ("FrontierCellTwentyPilotFilter", "FrontierCellTwentyBandsBounds",
             "FrontierCellTwentyBandsJoined", "FrontierCellTwentyExtensionBounds"):
    source = (original/(name + ".lean")).read_text()
    install(name, f"import {core}\n" + source)
source = (original/"FrontierCellTwentyExtensionJoined.lean").read_text()
install("FrontierCellTwentyExtensionJoined", f"import {prefix}\n" + source)

install("FrontierStage20ReplayChecked", """import FrontierStage20InputTableEquality
import FrontierCellTwentyLegacyReplayRules

set_option autoImplicit false

namespace MO463658.FrontierCounter.Twenty

open MO463658.FrontierCounterGeometry (certificateRectangle)

theorem stage20_deposits_from_saved (corner : Bool) :
    snapshotDeposits 13 (cellAt (certificateRectangle corner) 19) stageRows19 =
      allCellTwentyDeposits := by
  exact (congrArg (fun rows =>
    rows.flatMap (predecessorDeposits 13 (cellAt (certificateRectangle corner) 19)))
    stage20InputTableEquality).trans (allCellTwenty_deposits_checked corner)

theorem stage20_replay_from_prefix (corner : Bool)
    (prior : ReplayStateEquiv stageRows16.restore
      (replayCells 13 ((List.range 16).map (cellAt (certificateRectangle corner))) (initial, {}))) :
    ReplayStateEquiv (cellTwentySuccessor stageRows19)
      (replayCells 13 ((List.range 20).map (cellAt (certificateRectangle corner))) (initial, {})) :=
  cellTwentyExtendsPrefix corner stageRows19 stage20InputTableEquality
    (stage19_correct_from_prefix corner prior)

#print axioms stage20_deposits_from_saved
#print axioms stage20_replay_from_prefix

end MO463658.FrontierCounter.Twenty
""")

install("FrontierStage20FullSnapshotChecked", """import FrontierStage20ReplayChecked
import FrontierCellTwentyWholeSnapshot

set_option autoImplicit false

namespace MO463658.FrontierCounter.Twenty

open MO463658.FrontierCounterGeometry (certificateRectangle)

def stageRows20 := wholeCellTwentySnapshot stageRows19.finished

theorem stage20_correct_from_prefix (corner : Bool)
    (prior : ReplayStateEquiv stageRows16.restore
      (replayCells 13 ((List.range 16).map (cellAt (certificateRectangle corner))) (initial, {}))) :
    ReplayStateEquiv stageRows20.restore
      (replayCells 13 ((List.range 20).map (cellAt (certificateRectangle corner))) (initial, {})) :=
  wholeCellTwenty_from_initial corner stageRows19 stage20InputTableEquality
    (stage19_correct_from_prefix corner prior)

#print axioms stage20_correct_from_prefix

end MO463658.FrontierCounter.Twenty
""")
