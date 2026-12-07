"""Prepare a single Lean tree for connecting the cell-16 scan to its saved snapshot.

Usage: connect-stage16-chronology.py EARLY DETACHED OVERLAY
Only the new source files and files with changed imports are written to OVERLAY.
"""
from pathlib import Path
import re
import subprocess
import sys

early, detached, overlay = (Path(arg).resolve() for arg in sys.argv[1:])
overlay.mkdir(parents=True, exist_ok=True)
imports = re.compile(r"^(import\s+)(\w+)", re.M)
band = r"FrontierStage16(?:Prefix|Full)Band\d{2}"
snapshot = re.compile(r"\bstageRows16\b")
literal = re.compile(r"private def rowTally .*?(?=\n\n)|def stage16\w+BandRows\d{2} .*?\](?=\n\n)", re.S)
prior = ["FrontierStage17PriorRows" + str(i) for i in (27, 49, 59, 69, 79, 89, 99)]

def closure(root, targets):
    modules = set()
    def visit(name):
        file = root / (name + ".lean")
        if name in modules or not file.is_file():
            return
        modules.add(name)
        for _, dependency in imports.findall(file.read_text()):
            visit(dependency)
    for target in targets:
        visit(target)
    return modules

def install(name, file, source):
    dest = overlay / (name + ".lean")
    dest.unlink(missing_ok=True)
    if source == file.read_text():
        dest.hardlink_to(file)
    else:
        dest.write_text(source)

early_modules = closure(early, ["FrontierVerifiedSixteen", *prior])
late_modules = closure(detached, ["FrontierVerifiedEighteen"])
bands = {name for name in early_modules & late_modules if re.fullmatch(band, name)}
assert len(bands) == 100
for name in sorted(late_modules):
    file = detached / (name + ".lean")
    install(name, file, file.read_text())
for name in sorted(early_modules):
    file = early / (name + ".lean")
    source = file.read_text()
    if name == "FrontierStage17Data":
        # The earlier projection only requires the chronological cell-16 theorem.
        continue
    if name in bands:
        late_literal = literal.findall((detached / file.name).read_text())
        assert literal.findall(source) == late_literal and len(late_literal) == 2, name
        source, removed = literal.subn("", source)
        assert removed == 2, name
    def rewrite_import(match):
        prefix, dependency = match.groups()
        if dependency == "FrontierStage17Data":
            return prefix + "FrontierVerifiedSixteen"
        return prefix + dependency + ("Proof" if dependency in bands else "")
    if name in late_modules and name not in bands:
        assert source == (detached / file.name).read_text(), name
        continue
    if name == "FrontierFreshComposed12Bands":
        assert source.count("by rw [terminal]; exact .nil") == 1
        source = source.replace("by rw [terminal]; exact .nil", "by rw [terminal]")
    source = snapshot.sub("stageRows16Chronological", imports.sub(rewrite_import, source))
    if name in bands:
        source = f"import {name}\n" + source
    install(name + ("Proof" if name in bands else ""), file, source)

subprocess.run([sys.executable,str(Path(__file__).with_name("split-stage09.py")),
                str(early/"FrontierFreshStage09.lean"),str(overlay)],check=True)

file = early / "FrontierStage17SourcePartition.lean"
projection = snapshot.sub("stageRows16Chronological", file.read_text())
projection = re.sub(r"\bstage17SourceRows_eq\b", "stage17ChronologicalRows_eq", projection)
projection = "import FrontierVerifiedEighteen\n" + projection
lemma = '''
theorem stageRows16Chronological_eq : stageRows16Chronological = stageRows16 := by
  have h : stageRows16Chronological.entries = stageRows16.entries :=
    stage17ChronologicalRows_eq.trans stage17SourceRows_eq.symm
  change stage16VerifiedThrough99.rows = stageRows16.entries at h
  exact congrArg (fun rows => ReplaySnapshot.mk rows ⟨0, 0⟩) h

theorem stage18_correct_chronological (corner : Bool) :
    ReplayStateEquiv stageRows18.restore
      (replayCells 13 ((List.range 18).map (cellAt (certificateRectangle corner))) (initial, {})) := by
  apply stage18_correct_from_prefix corner
  rw [← stageRows16Chronological_eq]
  exact stage16_correct corner

#print axioms stageRows16Chronological_eq
#print axioms stage18_correct_chronological

'''
marker = "end MO463658.FrontierCounter.Twenty"
assert projection.count(marker) == 1
install("FrontierStage16ChronologicalConnection", file, projection.replace(marker, lemma + marker))
print("Verified exact source equality of the 100 shared row bands and prepared the Lean join.")
