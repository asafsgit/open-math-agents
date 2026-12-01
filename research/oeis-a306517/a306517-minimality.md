# A306517 and the scope of seed minimality

1 December 2026. Asaf Steier directed the research. Codex tested the seed definition against the listed sequence. [Binary sequence](https://oeis.org/A306517) · [Decimal sequence](https://oeis.org/A306516) · [Related cycle catalog](https://oeis.org/A306514).

The decimal companion explicitly lists 84 among its seeds, yet the literal minimum over all positive integers fails. Binary reversal sends 35 (100011) to 49 (110001), so the first reverse-and-add step reaches 84 (1010100). The seed 84 is the n=0 member of the family whose infinite trajectory was proved in the previous note.

Restricting the comparison to all smaller integers with the given binary prefix and suffix still does not match the published list. The decimal companion lists 10836, but 1144 has canonical digits 10001111000, also begins with 10 and ends with 00, and reaches 10836 in four steps:

    1144 → 1385 → 2590 → 4515 → 10836.

The same phenomenon occurs starting at 1240 or 1264. These are exact checks of the reverse-and-add operation. They leave open a comparison class restricted to pre-existing four-phase cycles or certain grammar seeds. A306514 describes unique trajectories relative to earlier cyclic trajectories, which points towards such a restriction, but does not give a precise membership predicate for this purpose. Resolve that predicate against the source before writing a full Lean statement. The four-phase identity itself is independent of this ambiguity. No counterexample to the intended full conjecture is claimed.
