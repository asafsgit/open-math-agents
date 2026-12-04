"""Split the finite computation certificate into independently checked Lean modules."""
from pathlib import Path
import re
import sys

def split(source, output, strict_root=False):
    text = source.read_text()
    parts = dict((m[1],m.start()) for m in re.finditer(r"^private def input(\d+) :", text,re.M))
    leaves = list(re.finditer(r"^private def target[LR]+ : DepositBatches := .batch",text,re.M))
    assert len(parts) == len(leaves) == 2048
    first_leaf = leaves[0].start()
    declarations = list(re.finditer(r"^private def (target[LR]*) : DepositBatches",text,re.M))
    end = text.index("private theorem target_source")
    chunks = {}
    for i, node in enumerate(declarations):
        limit = declarations[i+1].start() if i+1<len(declarations) else end
        chunks[node[1][6:]] = text[node.start():limit]
    head = text[:parts['0']].split("set_option autoImplicit",1)[1]
    head = "set_option autoImplicit" + head
    head = head.replace("namespace MO463658.FrontierCounter","namespace MO463658.FrontierCounter.Step020\nopen MO463658.FrontierCounter")
    tail = "\nend MO463658.FrontierCounter.Step020\n"
    imports = "import FrontierSummaryCertificates\n"

    def public(block, label):
        for suffix in ("", "_value", "_inputs","_source","_checked"):
            block = block.replace(f"private def target{label}{suffix} :", f"def target{label}{suffix} :")
            block = block.replace(f"private theorem target{label}{suffix} :", f"theorem target{label}{suffix} :")
        return block

    def write(name, block):
        (output/(name+".lean")).write_text(block)

    labels = [format(i,"07b").translate(str.maketrans("01","LR")) for i in range(128)]
    for i, label in enumerate(labels):
        start = parts[str(16*i)]
        stop = parts[str(16*(i+1))] if i+1<len(labels) else first_leaf
        subtree = "".join(chunks[p] for p in chunks if p.startswith(label))
        assert subtree.count(" : DepositBatches :=")==31
        indices = range(16*i,16*(i+1))
        ins, outs, checks = (", ".join(f"{tag}{j}" for j in indices) for tag in ("input","output","checked"))
        source_check = f"""
def target{label}_inputs : List (Nat × Tally) := [{ins}].flatten
theorem target{label}_source :
    target{label}_inputs.flatMap (predecessorDeposits 13 (cellAt (rectangle false) 19))
      = target{label}.deposits := by
  rw [DepositBatches.deposits_eq_flatten_leaves]
  change [{ins}].flatten.flatMap _ = [{outs}].flatten
  rw [flatMap_flatten_batches]
  simp only [List.map_cons, List.map_nil, {checks}]
#print axioms target{label}_source
#print axioms target{label}_checked
"""
        write("FrontierStep020Part"+label, imports+head+text[start:stop]+public(subtree,label)+source_check+tail)

    state_count = len(re.findall(r"^\s*\(\d+,", chunks[""], re.M)) + 1
    values = {}
    keys = {}
    for label, block in chunks.items():
        match = re.search(rf"^private def target{label}_value : BatchSummary := (.*?)⟩$", block, re.M|re.S)
        assert match is not None
        values[label] = match[1] + "⟩"
        keys[label] = {int(x) for x in re.findall(r"(?:\[|^\s*)\((\d+),", values[label], re.M)}

    def local_summary(label, collisions):
        def reveal(match):
            return match[0].replace("sparseTally", "mergeTally") if int(match[1]) in collisions else match[0]
        return re.sub(r"(?:\[|^\s*)\((\d+),[^\n]*", reveal, values[label], flags=re.M)

    def upper(label):
        l,r=(label+b for b in "LR")
        block=chunks[label]
        collisions = keys[l] & keys[r]
        marker=re.search(r"^private def target\w* : DepositBatches := .combine .+\n",block,re.M)
        insert=f"""
private def target{label}_inputs : List (Nat × Tally) := target{l}_inputs ++ target{r}_inputs
private theorem target{label}_source :
    target{label}_inputs.flatMap (predecessorDeposits 13 (cellAt (rectangle false) 19))
      = target{label}.deposits :=
  DepositBatches.source_of_children target{l}_source target{r}_source
"""
        block=block[:marker.end()]+insert+block[marker.end():]
        block=block.replace(f"private theorem target{label}_merge", f"set_option cbv.maxSteps 1200000 in\nprivate theorem target{label}_merge")
        block=block.replace(":= by cbv <;> rfl",":= by\n  change combineSummaries "+local_summary(l, collisions)+" "+local_summary(r, collisions)+f" = target{label}_value\n  cbv <;> rfl")
        if len(label) <= 1 and strict_root and not collisions:
            start = block.index("set_option cbv.maxSteps")
            end = block.index(f"private theorem target{label}_checked",start)
            block = block[:start] + f"""
private def rootLeft : BatchSummary := {local_summary(l, collisions)}
private def rootRight : BatchSummary := {local_summary(r, collisions)}

set_option cbv.maxSteps 1200000 in
private theorem mergeRootRows :
    rootLeft.2.merge rootRight.2 (fun a b => decide (a.1 ≤ b.1)) = target{label}_value.2 := by
  cbv <;> rfl

set_option cbv.maxSteps 1200000 in
private theorem rootOrdered : strictTallyKeys target{label}_value.2 = true := by cbv

private theorem target{label}_merge : combineSummaries target{l}_value target{r}_value = target{label}_value := by
  change combineSummaries rootLeft rootRight = target{label}_value
  exact Prod.ext rfl (mergeTallyGroups_of_checked_distinct_merge mergeRootRows rootOrdered)
""" + block[end:]
        return public(block,label)

    for depth in range(6, -1, -1):
        for label in dict.fromkeys(x[:depth] for x in labels):
            f="FrontierStep020Upper"+label if label else "FrontierStep020Root"
            child_module = "FrontierStep020Part" if depth==6 else "FrontierStep020Upper"
            header="".join(f"import {child_module+label+b}\n" for b in "LR")
            if not label:
                header+="import FrontierStep020Join\nimport FrontierNineteenRoot\n"
            alias = "private def mergeTally (ways : Nat) (lanes : List (Nat × Scores)) : Tally :=\n"
            alias += "  ⟨ways, lanes.foldl (fun scores (lane, score) => scores.setIfInBounds lane score) (Array.replicate 17 {})⟩\n"
            upper_head=head.replace("private def rectangle",
                                    alias + "attribute [local cbv_opaque] sparseTally\nprivate def rectangle")
            if not label:
                upper_head = upper_head.replace("open MO463658.FrontierCounter",
                                                "open MO463658.FrontierCounter MO463658.FrontierCounter.Nineteen")
            block = upper(label)
            if label:
                end="#print axioms target"+label+"_source\n#print axioms target"+label+"_checked\n"
            else:
                end="""
private theorem checkedDeposits :
    snapshotDeposits 13 (cellAt (certificateRectangle false) 19) certificateStagedNineteen =
      target.deposits := by
  have eq : certificateStagedNineteen.entries = target_inputs := by rfl
  rw [snapshotDeposits,eq]
  exact target_source

def certificateStagedStep020 : ReplaySnapshot :=
  ⟨target_value.2, certificateStagedNineteen.finished.add target_value.1⟩

theorem certificate_staged_first_step_020_cells (corner : Bool) :
    ReplayStateEquiv certificateStagedStep020.restore
      (replayCells 13 ((rectangleCells (certificateRectangle corner)).take 20)
        initialSnapshot.restore) :=
  certificate_first_step_020_of_summary corner certificate_staged_nineteen_distinct
    (certificate_staged_first_nineteen_cells corner) checkedDeposits target_checked

theorem certificate_staged_step_020_distinct : certificateStagedStep020.Distinct :=
  certificate_summary_distinct target_checked _

theorem certificate_staged_step_020_state_count :
    certificateStagedStep020.entries.length = STATE_COUNT := by rfl

#print axioms certificate_staged_first_step_020_cells
#print axioms certificate_staged_step_020_distinct
#print axioms certificate_staged_step_020_state_count
"""
            write(f,header+upper_head+block+end.replace("STATE_COUNT", str(state_count))+tail)

if __name__=="__main__":
    arguments = sys.argv[1:]
    source, output = map(Path, (arg for arg in arguments if arg != "--strict-root"))
    split(source, output, "--strict-root" in arguments)
