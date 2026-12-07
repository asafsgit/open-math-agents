"""Attach the checked cell-21 input prefix to the certified cell-20 successor."""
from pathlib import Path
import sys

source = Path(sys.argv[1])
limit = int(sys.argv[2])
assert 1 <= limit <= 16
namespace = "MO463658.FrontierCounter.Twenty"
options = """set_option autoImplicit false
set_option maxRecDepth 80000
set_option maxHeartbeats 32000000"""

def write(name, imports, body):
    header = "\n".join(f"import {module}" for module in imports)
    result = f"{header}\n\n{options}\n\nnamespace {namespace}\n{body}\nend {namespace}\n"
    path = source / (name + ".lean")
    if not path.is_file() or path.read_text() != result:
        path.write_text(result)

steps = []
sequence = [("extendedRows", "nextBand", 16), ("treeExtendedRows", "treeBand", 32),
            ("wideExtendedRows", "wideBand", 32), ("finalExtendedRows", "finalBand", 32)]
parent = "TwentyOne.pilotInputs"
for kind, band, count in sequence:
    for i in range(count):
        child = f"{kind}{i:02}"
        step = f"step{len(steps):03}"
        steps.append((step, f"private theorem {step} : {parent} <+: {child} :=\n"
                      f"  List.prefix_append {parent} {band}{i:02}Rows"))
        parent = child

def chain(start):
    active = steps[start:]; assert active
    expr = active[0][0]
    for name, _ in active[1:]:
        expr = f"({expr}).trans {name}"
    return expr

write("FrontierStage21InputPrefix", ["FrontierStage20FullSnapshotChecked"], f"""
open MO463658.FrontierCounterGeometry (certificateRectangle)

{chr(10).join(s for _, s in steps)}

theorem stage21Pilot_isPrefix : TwentyOne.pilotInputs <+: stageRows20.entries :=
  {chain(0)}

theorem stage21Prefix{limit:02}_isPrefix : extendedRows{limit-1:02} <+: stageRows20.entries :=
  {chain(limit)}

theorem stage21Pilot_take : stageRows20.entries.take 1017 = TwentyOne.pilotInputs := by
  obtain ⟨rest, eq⟩ := stage21Pilot_isPrefix
  rw [← eq, List.take_append_of_le_length (by simp [TwentyOne.pilotInputs_length]),
    ← TwentyOne.pilotInputs_length, List.take_length]

theorem stage21Pilot_checked (corner : Bool) :
    (stageRows20.entries.take 1017).flatMap
      (predecessorDeposits 13 (cellAt (certificateRectangle corner) 20)) =
    TwentyOne.pilotDeposits := by
  rw [stage21Pilot_take]
  exact TwentyOne.pilotDeposits_checked corner

#print axioms stage21Pilot_isPrefix
#print axioms stage21Pilot_checked
""")

defs = ", ".join(f"extendedRows{i:02}" for i in range(limit))
rules = ", ".join(f"stage21Band{i:03}" for i in range(limit))
deposits = " ++ ".join(["TwentyOne.pilotDeposits", *(f"stage21BandDeposits{i:03}" for i in range(limit))])
local_module = f"FrontierStage21DepositPrefixLocal{limit:02}"
write(local_module,
      ["FrontierCellTwentyExtensionJoined",*(f"FrontierStage21Band{i:03}" for i in range(limit))], f"""
def stage21DepositPrefix{limit:02} := {deposits}

theorem stage21DepositPrefix{limit:02}_local :
    extendedRows{limit-1:02}.flatMap (predecessorDeposits 13 stage21Cell) =
    stage21DepositPrefix{limit:02} := by
  have pilot : TwentyOne.pilotInputs.flatMap (predecessorDeposits 13 stage21Cell) =
      TwentyOne.pilotDeposits := TwentyOne.pilotDeposits_checked false
  simp only [{defs}, List.flatMap_append, pilot, {rules}, stage21DepositPrefix{limit:02}]

#print axioms stage21DepositPrefix{limit:02}_local
""")
write(f"FrontierStage21DepositPrefix{limit:02}", ["FrontierStage21InputPrefix", local_module], f"""
open MO463658.FrontierCounterGeometry (certificateRectangle)

theorem stage21DepositPrefix{limit:02}_checked (corner : Bool) :
    (stageRows20.entries.take extendedRows{limit-1:02}.length).flatMap
      (predecessorDeposits 13 (cellAt (certificateRectangle corner) 20)) =
    stage21DepositPrefix{limit:02} := by
  obtain ⟨rest, eq⟩ := stage21Prefix{limit:02}_isPrefix
  rw [← eq, List.take_append_of_le_length (Nat.le_refl _), List.take_length, stage21CellAgreement]
  exact stage21DepositPrefix{limit:02}_local

#print axioms stage21DepositPrefix{limit:02}_checked
""")
