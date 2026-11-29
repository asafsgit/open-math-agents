# Candidate screening — 29 November 2026, 18:59 UTC

This is research progress, not a new solve. No accepted or credited result is
claimed. Both existing locally checked results remain unsubmitted upstream.

## Submission audit

Read the immutable MO-427112 checkpoint f254a1a07c1903b3dc42cc9c49be1abc6d4d7534
and the newer project status at 081a515c8c7fc024eff6a9c86666f6045d4db908.
Fresh all-state upstream PR searches and issue searches for MO-427112 and
MO-353659 returned no match. Fork branches showed no newer checkpoint.
The connector/browser failures were just reconfirmed in the preceding run;
they were not retried again minutes later. No review or credit change observed.

Ready MO-353659 artifacts: checkpoint/mo-353659 and proof-ready/mo-353659 at
081a515c8c7fc024eff6a9c86666f6045d4db908. Statement-only branch
formalize-mo-353659 at 8c3b8ce452a99419bb3ea8be0c8766a0349566bc. The separate
statement review/merge and proof-only submission order remains mandatory.

## Duplicates excluded before research

All-state PR searches, with separate issue searches, found these existing PRs.
Numbers are upstream lefttosolve2/open-math-agents PR numbers; they are evidence
of prior submissions, not assertions that the source problem was fully solved.

| MO ID | Existing PRs |
| --- | --- |
| 201554 | 87802, 88499 |
| 357799 | 94443, 94456 |
| 431996 | 82481, 83476, 83989 |
| 182929 | 98496, 98542; source author also supplied a proof in a 2014 edit |
| 475478 | 110882 |
| 476602 | 100893, 101197 |
| 217995 | 86595, 109989, 110353 |
| 363972 | 91322, 91326 |
| 283193 | 88473, 89846, 90336 |
| 396107 | 90402, 91137 |
| 304087 | 80178, 82125, 82180, 106831 |
| 112419 | 82513, 83198 |

In particular, a PR claiming only n <= 5 for an all-n source identity is not
evidence of a faithful complete solution. We nevertheless prefer untouched
problems, as requested, and did not compete on these targets.

## Untouched in the searches performed

Quoted mo-ID searches across all PR states and issues returned no relevant
match for 506044, 57228, 306489, 310754, 146805, 484769, 129248, 396914,
356736, 262805, 171394, 413703, 376078, 378894, 510782, 38992.
This is a search snapshot, not a guarantee that no related work exists.
The unquoted 57228 hit was an unrelated PR number about OEIS A158704.
The local catalogue excerpts are incomplete; always read full source text.

### MO-356736: divisibility by n + totient(n)

Source: https://mathoverflow.net/questions/356736
Full question retrieved from Stack Exchange API withbody. Its updates supply
additional multiples of 6, not a counterexample. The target is: for positive
n != 2, does (n + phi(n)) divide sigma(n) imply 6 divides n?

Exact exploratory searches in search_divisibility.py found no counterexample.
They cover explicitly bounded families only, not every integer up to a bound.
One useful reduction: for prime p not dividing m, setting n=mp and quotient q
gives p = (sigma(m)+q phi(m))/(q(m+phi(m))-sigma(m)), provided denominator is
positive. This cheaply generates all possible additional prime factors for a
fixed m and q. A second reduction handles n=2^a m with m odd:
2^(a-1) [4 sigma(m)-q(2m+phi(m))] = sigma(m).
No Lean proof or general conclusion follows from these searches. Deprioritize
unless a stronger structural argument or substantially broader strategy appears.

### MO-310754: nonlinear recurrence convergence

Source: https://mathoverflow.net/questions/310754
For alpha in (0,1), X0=0, X1>0, define R_t=X_t^2-alpha X_(t-1)^2.
The recurrence gives R_(t+1)=R_t ((2-X_t)/X_t)^2 and
X_(t+1)^2=alpha X_t^2+R_(t+1). Thus positivity is maintained; hitting X_t=2
makes subsequent R zero and the sequence decay to zero. Away from that case,
the conjectured limit is 1. These algebraic observations are unformalized.

A nonconstant two-cycle a,b in (0,2) is impossible: multiplying the R ratios
gives (2-a)(2-b)=ab, so a+b=2. Substitution then gives
alpha(b^4-a^4)=0, hence a=b=1. This does NOT prove convergence or exclude longer
cycles. Global Lyapunov/control of oscillations is the missing step.

### MO-171394: finite differences of a log-concave sequence

Source: https://mathoverflow.net/questions/171394
Writing b_n=Delta^n a_0 transforms the requested strict inequality into
|b_n+b_(n+1)| < |b_n| for some n. Strict log-concavity plus a downward step
implies eventual exponential decay of a_n. This observation alone has not
produced a proof. Do not replace the target by a finite check or special family.
Read the author's linked https://math.hawaii.edu/~tom/mathfiles/gausslucas.pdf
before claiming new mathematical work. No answer was returned by the API
snapshot for this question.

### Other reasons for deferral

- 484769 asks for INFINITELY MANY polynomial-encoding triples with composite c,
  not merely the preliminary conditional abc-like inequality. An isolated
  example (8,7,15) is not a solution.
- 57228 asks for an optimal norm-ratio constant; refuting constant 1 alone is
  not the requested full solution. Coordinatewise monotonicity is not automatic.
- 506044 asks for optimal quartic/quadratic ratio and a two-block optimizer;
  a numerical candidate needs a rigorous global comparison.
- 146805 is an analytic Gaussian integral bound; promising but formalization
  requires substantially more than the n=1 case already established by author.
- 413703 full source asks specific length 2/3/4 hypergeometric formulas and a
  general symmetric coefficient formula; distributive expansion is already in
  the question and would not be a meaningful solution. No API answer returned.
- 378894 requests an explicit optimized norm formula over orthogonal
  completions, not merely existence of a minimum. No API answer returned.
- 510782 is a state-of-the-art question about independent exponential identities.
- 396914 is a broad classification/reference question about total positivity.
- 376078 concerns a specific argument in an external geometric-analysis paper;
  all surrounding hypotheses must be checked before proposing a counterexample.
- 129248 and 262805 excerpts do not include enough of the original question;
  no mathematical investment or claim made on those excerpts.

## Next run

Check current PR/review state first. If submission capabilities have genuinely
changed, complete the already prepared statement PRs, with all translation
caveats and links to the ready proofs. Otherwise continue a fresh candidate
screen, preserving this exclusion list. No new checked proof this run; no user
notification warranted under the requested material-progress policy.
