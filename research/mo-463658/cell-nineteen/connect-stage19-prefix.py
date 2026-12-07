"""Attach a verified leading span of cell-19 routes to the incoming snapshot."""
from pathlib import Path
import sys

source = Path(sys.argv[1])
last = int(sys.argv[2])
assert 0 < last < 140 and (last + 1) % 5 == 0
tag = f'{last:03}'
prefix = f'stage19PrefixRows{tag}'
tail = range(last + 1, 141)
prior = prefix
steps = []
for i in tail:
    row = f'Stage18Output.rows{i:03}'
    step = f'(List.prefix_append {prior} {row})'
    steps.append(step)
    # Use local aliases so the proof remains linear in the number of bands.
    prior = f'span{i:02}'
names = []
for i, step in zip(tail, steps):
    row = f'Stage18Output.rows{i:03}'
    previous = prefix if i == last + 1 else f'span{i-1:02}'
    names.append(f'  let span{i:02} := {previous} ++ {row}')
    names.append(f'  have add{i:02} : {previous} <+: span{i:02} := {step}')
proof = f'add{last+1:02}'
for i in range(last+2, 141):
    proof = f'({proof}).trans add{i:02}'
steps_text = '\n'.join(names)
(source / f'FrontierStage19PrefixConnect{tag}.lean').write_text(f'''import FrontierStage19InputConnect
import FrontierStage19RoutedPrefix{tag}

set_option autoImplicit false
set_option maxRecDepth 75000
set_option maxHeartbeats 32000000

namespace MO463658.FrontierCounter.Twenty

private theorem prefix_mem{tag} : {prefix} <+: stage19SavedInput := by
{steps_text}
  exact {proof}

theorem stage19PrefixTake{tag} :
    stageRows18.entries.take {prefix}.length = {prefix} := by
  rw [stage19SavedInput_eq]
  obtain ⟨tail, eq⟩ := prefix_mem{tag}
  rw [← eq, List.take_append_of_le_length (Nat.le_refl _), List.take_length]

theorem stage19PrefixAttached{tag} :
    (stageRows18.entries.take {prefix}.length).flatMap (predecessorDeposits 13 stage19Cell) =
      stage19PrefixRoutes{tag}.flatMap RoutedDepositPacket.source := by
  rw [stage19PrefixTake{tag}]
  exact stage19PrefixSource{tag}

#print axioms stage19PrefixAttached{tag}

end MO463658.FrontierCounter.Twenty
''')
