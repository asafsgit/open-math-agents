# The four-step equation forces the phase shapes

1 December 2026. Asaf Steier directed the research. Codex derived the proof. [Related OEIS cycle catalog](https://oeis.org/A306514) · [Seed conjecture](https://oeis.org/A306517).

Let F(n) be n plus its binary digit reversal. Suppose x has canonical binary form 10s00, with bit length L, and let A=2^(L−1). Let a,b,c,d be its next four iterates. Assume d=W(x)=2x+3A. Then the four-phase shape conditions in [the growth proof](a306517-growth.md) follow from this equation alone.

1. Since A ≤ x < 3A/2 and the reversal of x is less than A/2, a has length L. Its last two bits are 01 because the reversal ends in the reverse of the leading 10. The reversal of a therefore starts 10. Hence 2A ≤ b < 7A/2 and b has length L+1.
2. Binary reverse-and-add alternates parity on positive integers because a reversal always ends in 1. In particular c is odd. If c ≥ 4A, its reversal has the same bit length and is also at least 4A. This would give d ≥ 8A, contradicting 5A ≤ d < 6A. As c ≥ b ≥ 2A, c has length L+1.
3. The value d is divisible by four. For an odd c starting 10 this forces c ≡ 3 modulo 4. For an odd c starting 11 it forces c ≡ 1 modulo 4. This follows because its reversal ends 01 or 11, respectively. Because a ends 01, b is 2 modulo 4 if a starts 10 and 0 modulo 4 if a starts 11.
4. If b starts 11, then b ≥ 3A. If b ≡ 2 modulo 4, its reversal, padded to L+1 bits, starts 01, so c ≥ 4A, already excluded. If b ≡ 0 modulo 4, then c ≡ 3 modulo 4 since the reversal ends 11. This contradicts c ≥ b ≥ 3A, which gives prefix 11. Thus b starts 10.
5. If b ≡ 2 modulo 4 with prefix 10, then c ≡ 3 modulo 4 since the reversal ends 01. Its reversal starts 01 when padded, so c ≥ 3A, again a contradiction. Therefore b ends 00 and a starts 11. Now c ≡ 1 modulo 4 and starts 11.

The resulting shapes and lengths are precisely those used by the growth proof, so F⁴(x)=W(x) by itself certifies the infinite four-phase trajectory for such an x. Explicitly filtering out palindromes is redundant. Among starts certified by this equation and ending in 100, only a phase-2 successor can duplicate an earlier certified trajectory in the sense of being reached from an earlier certified start. This addresses the finite four-step predicate. The equivalence to the full source grammar and the scope of the published minimum condition still need justification. Lean verification is pending.
