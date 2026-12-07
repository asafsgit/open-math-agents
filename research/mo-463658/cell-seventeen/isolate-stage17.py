"""Recheck cell 17 from the exact saved cell-16 rows, without replaying cells 1–16."""
from pathlib import Path
from shutil import copytree
import re
import sys

source, output = (Path(x).resolve() for x in sys.argv[1:])
copytree(source, output, dirs_exist_ok=True,
         ignore=lambda _, names: [name for name in names if not name.endswith(".lean")])

def update(name, transform):
    p = output / f"{name}.lean"
    before = p.read_text()
    after = transform(before)
    assert before != after, name
    p.write_text(after)

options = """set_option autoImplicit false
set_option maxRecDepth 100000
set_option maxHeartbeats 40000000
"""
ns = "MO463658.FrontierCounter.Twenty"

for i in range(100):
    tag = f"{i:02}"
    label = "PrefixBand" if i < 50 else "FullBand"
    name = f"FrontierStage16{label}{tag}"
    p = output / f"{name}.lean"
    old = p.read_text()
    row = re.search(rf"(def stage16{label}Rows{tag} : List \(Nat × Tally\) := \[\n.*?\])\n\ntheorem ", old, re.S)
    row_tally = re.search(r"(private def rowTally .*?)\n\ndef ", old, re.S)
    assert row and row_tally
    assert len(re.findall(r"^  \(\d+, rowTally ", row[1], re.M)) == 128
    p.write_text(f"import FrontierNumericalReplay\n\n{options}\nnamespace {ns}\n\n"
                 f"{row_tally[1]}\n\n{row[1]}\n\nend {ns}\n")

update("FrontierStage17Data", lambda t: t.replace("import FrontierVerifiedSixteen", "import FrontierOrderedStaging"))
imports = "".join(f"import FrontierStage16{'PrefixBand' if i < 50 else 'FullBand'}{i:02}\n" for i in range(100))
update("FrontierStage17SourceBlocks", lambda t: t.replace("import FrontierStage17Data\n",
       "import FrontierStage17Data\n" + imports))
blocks = " ++\n    ".join(f"stage17SourceRows{i:02}" for i in range(0, 100, 5))
p = output / "FrontierStage17SourcePartition.lean"
p.write_text(f"""import FrontierStage17SourceBlocks

{options}
namespace {ns}

def stageRows16 : ReplaySnapshot := ⟨
    {blocks},
    ⟨0, 0⟩⟩

theorem stage17SourceRows_eq : stageRows16.entries =
    {blocks} := rfl

theorem stage17Detached_input_keys :
    stageRows16.entries.Pairwise (fun a b => (a.1 == b.1) = false) := by
  have sorted := increasingKeys_sound (keys := stageRows16.entries.map Prod.fst) rfl
  exact (List.pairwise_map.mp sorted).imp (fun lt =>
    beq_eq_false_iff_ne.mpr (Nat.ne_of_lt lt))

#print axioms stage17Detached_input_keys

end {ns}
""")

update("FrontierStage17FullAdvance", lambda t:
       (t.replace("import FrontierStage17BoundsRule", "import FrontierStage17BoundsRule\nimport FrontierStage17SourcePartition")
        .replace("stage16VerifiedThrough99.distinct", "stage17Detached_input_keys")))
update("FrontierStage17Bounds", lambda t: t.replace("stage16VerifiedThrough99.distinct", "stage17Detached_input_keys"))
for i in range(118):
    tag = f"{i:02}"
    def use_audit(t):
        t = f"import FrontierStage17OutputAudit{tag}\n" + t
        pos = f"theorem stage17Band_values{tag}"
        idx = t.index(pos)
        proof = f"""
theorem stage17Band_literalDeposits{tag} :
    stage17Selected{tag} = Stage17OutputAudit.deposits{tag} := rfl

theorem stage17Band_literalRows{tag} :
    stage17Rows{tag} = Stage17OutputAudit.rows{tag} := rfl

"""
        t = t[:idx] + proof + t[idx:]
        t = re.sub(rf"(prefixValuesAgree stage17Selected{tag} stage17Rows{tag} = true) := rfl",
                   rf"\1 := by\n  rw [stage17Band_literalDeposits{tag}, stage17Band_literalRows{tag}]\n"
                   rf"  exact Stage17OutputAudit.band{tag}_values", t)
        t = t.replace(f"true := rfl\n\n#print axioms stage17Band_filter{tag}",
                      f"true := by\n  rw [stage17Band_literalDeposits{tag}, stage17Band_literalRows{tag}]\n"
                      f"  exact Stage17OutputAudit.band{tag}_support\n\n#print axioms stage17Band_filter{tag}")
        assert f"exact Stage17OutputAudit.band{tag}_values" in t
        assert f"exact Stage17OutputAudit.band{tag}_support" in t
        return t
    update(f"FrontierStage17Band{tag}", use_audit)

def use_prefix_assumption(t):
    t = t.replace("theorem stage17_correct (corner : Bool) :",
                  """theorem stage17_correct_from_prefix (corner : Bool)
    (priorCorrect : ReplayStateEquiv stageRows16.restore
      (replayCells 13 ((List.range 16).map (cellAt (certificateRectangle corner))) (initial, {}))) :""")
    return t.replace("(stage16_correct corner)", "priorCorrect").replace("#print axioms stage17_correct", "#print axioms stage17_correct_from_prefix")

update("FrontierVerifiedSeventeen", use_prefix_assumption)
