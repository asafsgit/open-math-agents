# Removing growth from a certified binary word

1 December 2026. Asaf Steier directed the research. Codex derived the proof and ran the finite check. [OEIS A306514](https://oeis.org/A306514) · [Seed conjecture](https://oeis.org/A306517).

Use F, W, U and the certified class C from the previous notes. Every x in C ending in 000 is in W(C). To see that it is in the image of W on binary words of shape 10s00, observe that prefix 100 would give x < 5A/4 and R(x) < A/4 for its leading power A. Then F(x) < 3A/2, contrary to the proved prefix 11. Hence x begins 101 and has length at least six. Remove the third bit and one trailing zero to get its unique W-parent.

For closure under that inverse, suppose W(n) belongs to C and n has shape 10s00, length L and leading power A. Set a=F(n), b=F²(n), c=F³(n) and d=F⁴(n). The binary formulas of the growth proof give F(W(n))=2a+3A+3. Its prefix 11 and length L+2 force it to be at least 6A. Meanwhile a has length L and is 1 modulo 4. If a began 10, it would be at most 3A/2−3, since A is a multiple of eight. This contradicts 2a+3A+3≥6A. Therefore a has the odd phase shape 11t01, and F(W(n))=U(a).

Now F²(W(n))=F(U(a))=2b+6A. It has prefix 10 and length L+3, so it is less than 12A. Therefore b<3A. By the same length argument as in the phase-shape proof, b≥2A and its last two bits are 00 since a starts 11. Thus F²(W(n))=W(b). Apply the first-step argument to b, with leading power 2A, to obtain F³(W(n))=U(c) with c of odd phase shape. Then F⁴(W(n))=2d+12A. On the other hand W(n) is certified, so this equals W(W(n))=2W(n)+12A. Cancel to get d=W(n), proving n∈C.

Consequently every certified word has a unique repeatedly shortened ancestor ending in 100. Each inverse step removes exactly one trailing zero and decreases the word length, so the process terminates. This gives an exact reduction of the certified class to the ending-100 starts used in the finite enumeration. It does not prove that the published grammar describes those starts. The accompanying exact check found 180 inverse steps with zero failures among the 321 certified starts up to 20 million.
