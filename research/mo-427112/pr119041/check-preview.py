"""Recheck the proposed declarations and proof with locally cached Mathlib imports."""
from pathlib import Path
import subprocess
import tempfile

here = Path(__file__).resolve().parent
root = here.parents[2]
statement = (here / "proposed-statement.lean").read_text()
proof = (here / "mo-427112.lean").read_text()
expected = "722475ec79f2d4754da5162e602121338d244f6f"
actual = subprocess.check_output(["git", "hash-object", "--stdin"], input=statement, text=True)
assert actual.strip() == expected, "Statement differs from PR 119041 at c3920004"
assert statement.startswith("import Mathlib\n")
assert proof.startswith("import OMAStatements.S_mo_427112\n")
imports, body = proof.split("/-", maxsplit=1)
code = (imports.removeprefix("import OMAStatements.S_mo_427112\n") +
        statement.removeprefix("import Mathlib\n") + "/-" + body +
        "\n#print axioms OMA.solution\n")
with tempfile.TemporaryDirectory() as tmp:
    preview = Path(tmp) / 'Preview.lean'
    preview.write_text(code)
    subprocess.run(["lake", "env", "lean", "-j1", "-M6000", str(preview)],
                   cwd=root/".oma"/"formal-conjectures", check=True)
