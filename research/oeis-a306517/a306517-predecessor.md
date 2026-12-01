# Recognizing the first certified start in a four-phase orbit

1 December 2026. Asaf Steier directed the research. Codex derived the predecessor equations and ran the exhaustive check. [Published conjecture](https://oeis.org/A306517).

Consider the proposed class of canonical binary words with prefix 10 and suffix 100 that satisfy F⁴(x)=W(x). Here F is binary reverse-and-add and W sends 10s00 to 101s000. By the phase and orbit lemmas, a word in this class is first among certified starts in its orbit exactly when no other word of the class reaches it in two steps. In particular, the earlier word, if it exists, has length one less than the input.

For input x of length L, set Q′=2^(L−1) and A′=Q′/2. Let r_L denote reversal of exactly L bits. A predecessor exists precisely when there are L-bit tracks m,a,B,C each below Q′, where m has canonical length L−1, prefix 10 and suffix 100, satisfying

    2a = 2m + r_L(m)
    2(Q′ + B) = 2a + r_L(a)
    C = B + r_L(B) + 1
    C + r_L(C) + 1 = 2m + A′
    x = Q′ + B.

Indeed, a word Z below Q′ padded on the left to width L satisfies r_L(Z)=2r_(L−1)(Z). Apply the equal-width four-step equations at width L−1 and substitute this identity. Conversely the first equation gives a=F(m), the second gives Q′+B=F²(m), and the third gives Q′+C=F³(m). The fourth gives F⁴(m)=2m+3A′. This proves both directions, including the rejection of leading zeros in the canonical word m.

The equations have the same finite carry checks as the test for the four-step equation itself. Reading mirrored bit pairs puts each reversed digit in the same symbol as its source digit, while a factor of two requires only an adjacent digit. The constants now mark the first and second highest bits and the lowest bit. The shape of m is a condition on fixed leading and trailing positions. One can therefore recognize and project out the four witness tracks by a finite automaton on the paired encoding. Determinize the resulting predecessor test, complement it within valid encodings, and intersect with the certified-start test. The resulting language is exactly the proposed set of first certified starts. Words of width below six can be checked separately because no predecessor can have length below five.

The accompanying script checked 65,535 possible predecessor words, with output widths 6 through 21, against direct canonical iteration. It found 43 certified predecessor pairs, including 24 whose later word also has the seed shape, with no discrepancy. This is a check of the equations and proposed comparison class. Identifying the language with the published grammar, implementing the full automaton and checking a Lean formalization remain open.
