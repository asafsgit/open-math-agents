"""Split the original cell-9 proof into local transitions and certified merges."""
from pathlib import Path
import re
import sys

original, target = (Path(arg) for arg in sys.argv[1:])
source = original.read_text()
namespace = "MO463658.FrontierCounter.Twenty"
opts = """set_option autoImplicit false
set_option maxRecDepth 50000
set_option maxHeartbeats 16000000"""

def write(name, dependencies, body):
    imports = "\n".join(f"import {dep}" for dep in dependencies)
    file = target/f"{name}.lean"
    file.unlink(missing_ok=True)
    file.write_text(f"{imports}\n\n{opts}\n\nnamespace {namespace}\n{body}\nend {namespace}\n")

start = source.index("private abbrev cell")
stop = source.index("private def input00")
common = source[start:stop].replace("private abbrev cell", "abbrev stage09Cell")
common = common.replace("private def tally", "def stage09Tally")
write("FrontierStage09ShardCommon",
      ["FrontierOrderedStageRows08", "FrontierOrderedStageRows09", "FrontierRadixOrder", "Init.Data.List.Sort.Lemmas"],
      "open MO463658.FrontierCounterGeometry (certificateRectangle)\n\n" + common +
      """
def stage09Le (a b : Nat × Tally) : Bool := decide (a.1 ≤ b.1)

def stage09MergeRight (a : Nat × Tally) (as : List (Nat × Tally))
    (recurse : List (Nat × Tally) → List (Nat × Tally)) :
    List (Nat × Tally) → List (Nat × Tally)
  | [] => a :: as
  | b :: bs =>
      if stage09Le a b then a :: recurse (b :: bs)
      else b :: stage09MergeRight a as recurse bs

def stage09Merge : List (Nat × Tally) → List (Nat × Tally) → List (Nat × Tally)
  | [], bs => bs
  | a :: as, bs => stage09MergeRight a as (stage09Merge as) bs

theorem stage09Merge_perm (as bs : List (Nat × Tally)) :
    (stage09Merge as bs).Perm (as ++ bs) := by
  induction as generalizing bs with
  | nil => exact List.Perm.refl _
  | cons a as ih =>
      induction bs with
      | nil => simpa [stage09Merge, stage09MergeRight] using List.Perm.refl (a :: as)
      | cons b bs inner =>
          change (if stage09Le a b then a :: stage09Merge as (b :: bs)
                  else b :: stage09Merge (a :: as) bs).Perm ((a :: as) ++ (b :: bs))
          split
          · exact (ih (b :: bs)).cons a
          · exact (inner.cons b).trans
              (List.perm_middle (a := b) (l₁ := a :: as) (l₂ := bs)).symm

#print axioms stage09Merge_perm
""")
split = re.split(r"(?=private def input\d{2})",source[stop:source.index("private def depositsInOrder")])
parts = list(filter(None,split))
assert len(parts) == 16
levels = []
inputs, outputs, parts_names = [], [], []
def name_rows(rows):
    return ",\n  ".join(rows)
def sorted_rows(rows):
    return sorted(rows,key=lambda line:int(re.match(r"\((\d+),",line).group(1)))

for i, part in enumerate(parts):
    tag = f"{i:02}"
    assert part.startswith(f"private def input{tag}")
    out = re.search(rf"private def output{tag} :.*? := \[(.*?)\]\nprivate theorem",part,re.S).group(1)
    rows = [line.strip().removesuffix(",") for line in out.strip().splitlines()]
    assert len(rows) == 32
    part = re.sub(r"\b(input|output|part)(\d{2})\b",lambda m: "stage09"+m[1].title()+m[2],part)
    part = re.sub(r"\b(cell|tally)\b",lambda m: "stage09"+m[1].title(),part)
    part = part.replace("private def ", "def ").replace("private theorem ", "theorem ")
    rows = [re.sub(r"\btally\b","stage09Tally",line) for line in sorted_rows(rows)]
    inputs.append("stage09Input"+tag)
    outputs.append("stage09Output"+tag)
    parts_names.append("stage09Part"+tag)
    file, unsorted, ordered = f"FrontierStage09Shard{tag}", f"stage09Output{tag}", f"stage09Sorted0_{tag}"
    lemma = f"stage09Perm0_{tag}"
    write(file, ["FrontierStage09ShardCommon"], part + f"""
def {ordered} : List (Nat × Tally) := [
  {name_rows(rows)}]

theorem {lemma} : {ordered}.Perm {unsorted} := by
  have equal : {ordered} = radixOrder 35 {unsorted} := rfl
  rw [equal]
  exact radixOrder_perm _ _

#print axioms stage09Part{tag}
#print axioms {lemma}
""")
    levels.append((file,rows,unsorted,ordered,lemma))
joining = []
for level in range(1,5):
    following = []
    for i,(left,right) in enumerate(zip(levels[::2],levels[1::2])):
        left_file,left_rows,left_unsorted,left_sorted,left_lemma = left
        right_file,right_rows,right_unsorted,right_sorted,right_lemma = right
        tail = f"{level}_{i:02}"
        file, unsorted, ordered, lemma = (f"FrontierStage09Merge{tail}",f"stage09Unsorted{tail}",
                                         f"stage09Sorted{tail}",f"stage09Perm{tail}")
        rows = sorted_rows(left_rows+right_rows)
        joining.append(unsorted)
        write(file,[left_file,right_file],f"""
def {unsorted} := {left_unsorted} ++ {right_unsorted}

def {ordered} : List (Nat × Tally) := [
  {name_rows(rows)}]

theorem {lemma} : {ordered}.Perm {unsorted} := by
  have equal : {ordered} = stage09Merge {left_sorted} {right_sorted} := rfl
  rw [equal]
  exact (stage09Merge_perm _ _).trans ({left_lemma}.append {right_lemma})

#print axioms {lemma}
""")
        following.append((file,rows,unsorted,ordered,lemma))
    levels = following
file,_,unsorted,ordered,lemma = levels[0]
ins = " ++ ".join(inputs)
rules = ", ".join([*parts_names,*joining])
write("FrontierFreshStage09",[file],f"""
open MO463658.FrontierCounterGeometry (certificateRectangle)

private theorem splitInput : stageRows08.entries = {ins} := rfl

private theorem computed :
    (snapshotDeposits 13 stage09Cell stageRows08).map freshRow = {unsorted}.map some := by
  simp only [snapshotDeposits, splitInput, List.flatMap_append, List.map_append,
    List.append_assoc, {rules}]

private theorem listed : stageRows09.entries.Perm {unsorted} := by
  have equal : stageRows09.entries = {ordered} := rfl
  rw [equal]
  exact {lemma}

theorem stage09_fresh (corner : Bool) : ReplayStateEquiv stageRows09.restore
    (advanceCell 13 (cellAt (certificateRectangle corner) 8)
      stageRows08.restore.1 stageRows08.restore.2) := by
  have same : cellAt (certificateRectangle corner) 8 = stage09Cell := by cases corner <;> rfl
  rw [same]
  exact freshStep _ _ _ _ (by rfl) (by rfl) {unsorted} computed listed rfl

#print axioms stage09_fresh
""")
