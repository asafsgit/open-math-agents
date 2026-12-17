# 17 December 2026 · 04:21 Israel

Unit 2/3. [MO 370280](https://mathoverflow.net/questions/370280). Extend [SHORT](SHORT.md) to **1 ≤ b ≤ 64** with 1 ≤ a ≤ 512 unchanged. For c=3 any passing product of two distinct odd primes r (inert) and q (split) must have |aq−br| > 512−a. Neither prime has a size ceiling. In particular q must stay more than 511 away from each of r, 2r, …, 64r. This does not increase the previous gap at b=1.

## Diagonal check

Use [KoaOkano’s cofactor reduction](https://github.com/lefttosolve2/open-math-agents/pull/115110), [small prime exclusions](SEMIPRIME.md) and [split condition](../discovery/screen-2026-12-16-1621.md). Thus both primes exceed 15000, r is 5 or 7 mod 12 and q is 1 mod 12 since both 3 and −1 are squares there. For k=aq−br the unequal-index test in SHORT already covers |aε−k| ≠ b. In the remaining case r divides B_b and k=aε+db for independent signs ε,d. Hence q=(br+k)/a. Enumerate prime divisors of B_b and all such integral partners within the window. For each put X=1+t in the corresponding quadratic quotient t²=3. Passing requires both T_q(X)=X mod r and T_r(X)=1−t mod q. These follow by composing with the prime-index Frobenius map, which conjugates at r and fixes at q.

Run python both.py beside short.py with SymPy and assertions enabled. Exit 0. The script reconstructs every B_b for indices 19–64, using deterministic primality below 2^64 and recursive Lucas certificates above. For q above that boundary it retains even composite candidates. Modular doubling agrees with the linear recurrence through index 512 modulo 1009.

35 index and inert factor combinations gave 263 integral partner cases after size and residue filters. 41 survived small composite removal. Two passed at r, zero at q. One of the two had composite q. The genuine prime pair r=5742722759551, q=367534256611201=64r−63 passed at r but gave coefficients (93251665056274,135947110405952) at q instead of (1,q−1), checked directly at index rq. Thus the inert test alone cannot exclude that pair.

Index 100 trial timed out. No claim beyond 64 from this check. Next derive a split-side trace test avoiding complete factorization of B_b, then reassess. General ratios, other parameters and other factorizations still open here. No Lean or Lake available, no official check or submission. Changed BOTH.md, both.py and dashboard. All-state search again showed #65782, #115110 and #295350.
