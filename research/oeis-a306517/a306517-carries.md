# A finite-state test for the four-step equation

1 December 2026. Asaf Steier directed the research. Codex derived the equal-width test. [Original conjecture](https://oeis.org/A306517).

For a word of length L, let Q=2^L, A=Q/2, and let r_L reverse exactly L bits, retaining padding. For x of shape 10s00, the four-step certificate is equivalent to the existence of L-bit tracks a,B,C satisfying

    a = x + r_L(x)
    Q + B = a + r_L(a)
    C = B + 2 r_L(B) + 1
    C + 2 r_L(C) + 1 = 2x + A.

To derive these equations, write the second and third iterates as Q+B and Q+C. They have length L+1 by the phase-shape lemma. Reversing Q+Z gives 2 r_L(Z)+1. Substitution into the last two iterations and the identity W(x)=2x+3A gives the displayed equations. Conversely, the first three equations force the actual first, second and third iterates to be a, Q+B and Q+C. The last sets the fourth iterate equal to W(x). Each witness is then unique.

These equations give a finite-state characterization using symbols that carry the next low and high bits together. For an even word length, read pairs (bit i, bit L−1−i) from the outside to the center. For odd lengths use a single final middle symbol. At each pair guess the low and high bits of a,B,C and the adjacent carries of each equation. Reversal now exchanges the two bits in each pair. A doubled track uses the preceding column's bit. The automaton stores the immediately preceding low bits and defers the high column's doubled-bit check until the next pair, which supplies its neighbor. A middle symbol supplies its own mirrored bit, and at a center gap the pending constraint uses the two neighboring bits already read. The endpoints enforce the bits of the constants 1 and A and the output carry Q. Carries are bounded, since every column contains a fixed number of signed unit coefficients. For example, writing each column as signed bit sum plus incoming carry equal to twice the outgoing carry bounds the next carry by half the largest possible bit sum plus half the prior bound. The construction therefore uses finite memory independent of L. It accepts exactly the outside-to-center encodings of the certified words. This does not assert regularity in ordinary left-to-right binary order.

The next construction task is to include the predecessor restriction and extract an explicit grammar or verifiable automaton. Equivalence with the source author's intended comparison class and Lean verification remain open.
