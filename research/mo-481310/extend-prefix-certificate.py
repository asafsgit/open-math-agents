"""Generate a Lean certificate from a separately computed TSV prefix."""
import argparse
import csv
from itertools import islice
from pathlib import Path

parser = argparse.ArgumentParser()
parser.add_argument('prefix', type=Path)
parser.add_argument('length', type=int)
parser.add_argument('out', type=Path)
parser.add_argument('--batch', type=int, default=25)
args = parser.parse_args()
with args.prefix.open() as source:
    rows = list(islice(csv.reader(source, delimiter='\t'), args.length))
assert [int(row[0]) for row in rows] == list(range(1, args.length + 1))
terms = [int(row[1]) for row in rows]
assert terms[0] == 1
coverage = next(number - 1 for number in range(1, args.length + 2) if number not in terms)
used = {1}
steps = []
for term in terms[1:]:
    steps.append((term, sorted(set(range(term)) - used)))
    used.add(term)
chunks = [steps[i:i+args.batch] for i in range(0, len(steps), args.batch)]

def literal(xs):
    return '[' + ',\n   '.join(', '.join(map(str, xs[i:i+16]))
                                for i in range(0, len(xs), 16)) + ']'

lines = [
    'import FastGreedy', '',
    'set_option autoImplicit false',
    'set_option maxRecDepth 30000',
    'set_option exponentiation.threshold 12000',
    'set_option maxHeartbeats 0', '',
    'namespace MO481310.Indexed', '',
    'theorem valid_append {h xs ys : List Nat} (left : ValidExtension h xs)',
    '    (right : ValidExtension (xs.reverse ++ h) ys) : ValidExtension h (xs ++ ys) := by',
    '  induction xs generalizing h with',
    '  | nil => simpa using right',
    '  | cons x xs ih =>',
    '    refine ⟨left.1, ih left.2 ?_⟩',
    '    simpa only [List.reverse_cons, List.append_assoc, List.singleton_append] using right',
    ''
]
for i, chunk in enumerate(chunks):
    lines.extend([
        f'def steps{i} : List (Nat × List Nat) :=',
        '  [' + ',\n   '.join(f'({term}, {literal(holes)})' for term, holes in chunk) + ']',
        f'def chunk{i} : List Nat := steps{i}.map Prod.fst',
    ])
    if i == 0:
        lines.append('def history0 : List Nat := [1]')
    else:
        lines.append(f'def history{i} : List Nat := chunk{i-1}.reverse ++ history{i-1}')
    lines.extend([
        f'theorem check{i} : ValidExtension history{i} chunk{i} :=',
        f'  fastChecks_sound history{i} steps{i} (by rfl)', ''
    ])
lines.extend([
    'def certifiedChoices : List Nat :=', '  ' + ' ++\n  '.join(f'chunk{i}' for i in range(len(chunks))),
    '', 'theorem certifiedChoices_valid : ValidExtension [1] certifiedChoices := by',
    '  unfold certifiedChoices',
    '  simpa only [history0, List.append_assoc] using',
    f'    ({("valid_append check{} (" * (len(chunks)-1)).format(*range(len(chunks)-1))}check{len(chunks)-1}{")" * (len(chunks)-1)})',
    '',
    f'theorem certified_coverage {{a : Nat → Nat}} (initial : a 1 = 1)',
    '    (steps : ∀ n, 1 ≤ n → IndexedStep a n) {m : Nat} (positive : 0 < m)',
    f'    (small : m ≤ {coverage}) : ∃ i, 1 ≤ i ∧ i ≤ {args.length} ∧ a i = m := by',
    '  have start : history a 1 = [1] := by simp [history, initial]',
    '  have valid : ValidExtension (history a 1) certifiedChoices := by',
    '    rw [start]',
    '    exact certifiedChoices_valid',
    '  have replay := indexed_prefix steps (by decide : 1 ≤ 1) valid',
    f'  have covered : (List.range {coverage}).all',
    '      (fun n => (usedMask (1 :: certifiedChoices)).testBit (n + 1)) = true := by rfl',
    f'  have index : m - 1 < {coverage} := by omega',
    '  have member := List.all_eq_true.mp covered (m - 1) (List.mem_range.mpr index)',
    '  rw [show m - 1 + 1 = m by omega] at member',
    '  rcases List.mem_cons.mp ((testBit_usedMask _ _).mp member) with eq | inside',
    '  · exact ⟨1, by decide, by decide, initial.trans eq.symm⟩',
    '  · rw [← replay, List.mem_map] at inside',
    '    obtain ⟨i, atIndex, eq⟩ := inside',
    "    obtain ⟨j, below, loc⟩ := List.mem_range'.mp atIndex",
    f'    have count : certifiedChoices.length = {args.length-1} := by rfl',
    '    rw [count] at below',
    '    exact ⟨i, by omega, by omega, eq⟩',
    '',
    '#print axioms valid_append',
    '#print axioms certifiedChoices_valid',
    '#print axioms certified_coverage',
    '', 'end MO481310.Indexed', '',
])
args.out.write_text('\n'.join(lines))
print(f'{args.length} terms, complete through {coverage}, {len(chunks)} chunks')
