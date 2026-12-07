"""Replace a large cell-14 kernel check with equivalent checks on input slices."""
from pathlib import Path
import argparse
import re

parser = argparse.ArgumentParser(description=__doc__)
parser.add_argument("source", type=Path)
parser.add_argument("overlay", type=Path)
parser.add_argument("packets", nargs="+", type=int)
options = parser.parse_args()

for packet in options.packets:
    tag = f"{packet:02}"
    module = f"FrontierStage14Packet{tag}"
    original = (options.source / (module + ".lean")).read_text()
    match = re.search(
        rf"def stage14Deposits{tag} : List Deposit := \[(.*?)\]\n\n"
        rf"def stage14Packet{tag}[^\n]*\n  inputs := \(stage13Band(\d+)\.drop (\d+)\)\.take (\d+)\n"
        rf"  deposits := stage14Deposits{tag}\n  checked := rfl",
        original, re.S)
    assert match, module
    body, band, offset, length = match.groups()
    offset, length = int(offset), int(length)
    rows = [line.strip().removesuffix(",") for line in body.splitlines() if line.strip()]
    assert len(rows) == 2 * length and all(row.startswith(".live ") for row in rows)
    names = []
    for start in range(0, length, 16):
        count = min(16, length - start)
        leaf = f"{tag}_{start // 16:02}"
        name = f"FrontierStage14PacketSlice{leaf}"
        names.append(name)
        copies = ",\n  ".join(rows[2 * start:2 * (start + count)])
        header = original[:match.start()]
        generated = f"""{header}def stage14SliceInputs{leaf} : List (Nat × Tally) :=
  (stage13Band{band}.drop {offset + start}).take {count}

def stage14SliceDeposits{leaf} : List Deposit := [
  {copies}]

theorem stage14SliceCheck{leaf} :
    (stage14SliceInputs{leaf}.flatMap (predecessorDeposits 13 stage14Cell)) =
      stage14SliceDeposits{leaf} := rfl

#print axioms stage14SliceCheck{leaf}
end MO463658.FrontierCounter.Twenty
"""
        (options.overlay / (name + ".lean")).write_text(generated)
    leaves = [name.removeprefix("FrontierStage14PacketSlice") for name in names]
    inputs = " ++ ".join(f"stage14SliceInputs{leaf}" for leaf in leaves)
    deposits = " ++ ".join(f"stage14SliceDeposits{leaf}" for leaf in leaves)
    checks = ", ".join(f"stage14SliceCheck{leaf}" for leaf in leaves)
    imports = "".join(f"import {name}\n" for name in names)
    if packet == 10:
        # Retain the already checked packet-10 proof and recover its cache exactly.
        replacement = f"""  checked := by
    have inputs : (stage13Band{band}.drop {offset}).take {length} = {inputs} := rfl
    have deposits : stage14Deposits{tag} = {deposits} := rfl
    rw [inputs, deposits]
    simp only [List.flatMap_append, {checks}]"""
        text = imports + original.replace("  checked := rfl", replacement)
    else:
        # Composition by construction avoids comparing two large literal lists
        # during each packet. The covering band proves the full input match.
        pieces = ",\n  ".join(
            f"⟨stage14SliceInputs{leaf}, stage14SliceDeposits{leaf}, stage14SliceCheck{leaf}⟩"
            for leaf in leaves)
        replacement = f"""private def slices : List (StageDepositPacket 13 stage14Cell) := [
  {pieces}]

def stage14Deposits{tag} : List Deposit := stagePacketDeposits slices

def stage14Packet{tag} : StageDepositPacket 13 stage14Cell :=
  ⟨stagePacketInputs slices, stage14Deposits{tag}, stagePacket_compose slices⟩"""
        text = imports + original[:match.start()] + replacement + original[match.end():]
    destination = options.overlay / (module + ".lean")
    if not destination.is_file() or destination.read_text() != text:
        destination.unlink(missing_ok=True)
        destination.write_text(text)
