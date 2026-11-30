# Structural route checked; general convolution target deferred

30 November 2026. Codex research for Asaf Steier.

Write S=sum(x), T=sum(x^3), Q=sum(x^2), so F(x)=ST-Q^2.
The tensor product w=(x_i y_j) satisfies the exact identity

F(w)=F(x)F(y)+F(x)Q_y^2+F(y)Q_x^2.

Thus F(w)>=F(x)F(y) for nonnegative inputs. However convolution merges the
entries on each index diagonal, and F is not monotone under these merges.
For x=y=(1,2), the tensor entries are (1,2,2,4), with F=104, while the
ordinary convolution is (1,4,4), with F=72. The input defects are both2.
The intended source inequality remains true in this example, since72>=4.
It is ONLY the stronger intermediate assertion F(convolution)>=F(tensor)
that fails. TensorObstruction.lean checks the scalar identity, its bound
under nonnegative defects, and the exact decrease. Three axiom reports are
standard-only; exit0. No source solve or novelty is claimed.

Decision: the proposed general proof shortcut is invalid, and no replacement
structural argument was obtained in this bounded attempt. Preserve the two
previous partial Lean results and the uniform-constant upper-bound note.
Defer the full MO-512339 target unless a specific new mechanism emerges;
do not spend successive runs merely enumerating finite degrees.

## Bounded Erdos screen

Candidate128: finite triangle-free graph counterexample search was a plausible
computational route. The all-state PR search returned55 submissions/reductions
(latest query), including136215 and closed35127; exclude as crowded.
Candidate326: minimal additive basis with quadratic growth might admit an
explicit construction, but minimality plus asymptotics has no immediate route;
9 prior PRs including101160 and closed4542, plus2 issues. Exclude.
Candidate872: primitive-set game suggests minimax computations and strategy
certificates, but asymptotic claims need more than finite data;6 prior PRs,
including118363 and closed71486, plus1 issue. Exclude.

Pinned primary formal statements were read from FormalConjectures at
9097e2f90e66d2f6244209cb1c07f7120d17ec53. The872 formalization explicitly
fixes Prolonger-first; this convention would need checking against current
source discussion before any investment. The live Erdos site returned a
non-retryable robots denial. We did not bypass it or treat old indexed extracts
as verified current status. This is preliminary screening, not a complete
literature review or a claim that any candidate is solved. Full all-state
search results and separate issue searches are in structural-review.json.

Next: select a fresh finite algebra/combinatorial source problem, check its
full statement, answers, literature and all PR/issue history, then invest only
if a complete-proof route is concrete. Monitor existing statement review.
All seven tracked PRs remain open/unmerged and belong to other contributors.
No upstream submission or credited solve this run.
