# A306517 growth under reverse-and-add

1 December 2026. Asaf Steier directed the research. Codex derived the identities and ran the finite checks. [Related OEIS sequence](https://oeis.org/A306514) · [Seeds](https://oeis.org/A306516).

Let F be binary reverse-and-add on positive integers, R the integer value of the reversed canonical digits, and A=2^(L−1) for an input of bit length L. On an even phase with binary shape 10s00, let W insert a 1 after 10 and append a 0. On an odd phase 11t01, let U insert a 0 after 11 and a 1 before the final 01. Direct binary positional arithmetic gives

| Operation | New value | Reversed new value | Increase in bit length |
| --- | --- | --- | --- |
| W | 2n+3A | 2R(n)+3 | 2 |
| U | 2n+3A+3 | 2R(n)+3A−3 | 2 |

For example, the reversed words are 000 rev(s) 101 and 101 rev(t) 011. Positional lengths include those leading zeroes.

Consequently F(W(n))=U(F(n)) if n has the even shape and F(n) has the odd shape with the same bit length. Also F(U(n))=W(F(n)) if n has the odd shape and F(n) has the even shape with bit length one larger. In the second identity the leading power of two at F(n) is 2A.

Suppose x, F(x), F²(x), F³(x), F⁴(x) have the alternating shapes with lengths L,L,L+1,L+1,L+2, and F⁴(x)=W(x). The two identities show that starting at W(x) reproduces the same shape and length pattern shifted by two bits, and the fourth iterate is W(W(x)). By induction this proves growth forever under those finite shape hypotheses. Even phases end in 00. Odd phases start in 11 and end in 01. These conditions rule out palindromes throughout.

The only strictly later term in this trajectory that could end in 100 is F²(x). Odd phases end in 01. All later even phases after step 3 have had W applied to an even word ending in 00, so they end in 000. This justifies the two-step pruning rule among shape-certified starts ending in 100.

The accompanying C++ program checks all starts with prefix 10 and suffix 00 through 20,000,000. Among 321 with F⁴(x)=W(x) and no palindrome in the first four phases, every start satisfies the finite shape hypotheses. A remaining proof obligation is deriving those hypotheses from F⁴(x)=W(x) and non-palindromicity, or otherwise establishing the intended seed predicate and grammar. No result about the entire conjecture or Lean verification is claimed.
