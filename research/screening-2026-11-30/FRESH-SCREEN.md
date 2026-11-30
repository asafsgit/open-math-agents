# Fresh candidate screen — 30 November 2026, 06:49 Israel

No new checked proof or credited solve. Decisions follow Asaf's preference for
untouched problems and genuine mathematical contribution. Searches covered all
PR states (open, closed and merged); no investment followed known duplicates.
Machine-readable search results: [fresh-screen-evidence.json](fresh-screen-evidence.json).

| MO question | Existing PRs | Decision |
| --- | --- | --- |
| 145467 | #13795, #11722 | Exclude duplicate |
| 427595 | #26238, #20578 | Exclude; source also now has an answer, unlike stale catalog |
| 303141 | #11556 | Exclude duplicate |
| 244984 | #87298, #30408, #20855 | Exclude duplicate |
| 501564 | #11884 | Exclude duplicate |
| 426277 | No PR or issue match | Source/literature examined; defer for prior-work dependency and formalization cost |

## Polygon candidate: informal deduction, not a new formal solve

Original source: https://mathoverflow.net/questions/426277/stronger-conjectured-inequality-for-area-of-a-polygon

The question asks whether, for a polygon with n sides of lengths a_i and area A,

    4 tan(pi/n) A <= sum_i a_i^2 - (1/(n-2)) sum_i (a_i-a_(i+1))^2.

Indices are cyclic. The current source has no answer; comments ask about proof
and equality. Read also https://mathoverflow.net/questions/304665 and its answers,
which explain the classical polygonal isoperimetric inequality. A faithful
formalization would need human review of "arbitrary polygon": the argument
below uses simple polygons and their enclosed area, not self-intersecting walks.

Notation: S=sum a_i^2, L=sum a_i, C=sum adjacent squared differences,
D=sum_(i<j)(a_i-a_j)^2=nS-L^2. If m=L/n, the elementary inequality
(u-v)^2<=2u^2+2v^2 gives C<=4 sum_i(a_i-m)^2=4D/n.

For n>=6 the classical isoperimetric inequality L^2>=4n tan(pi/n) A
implies S-4tan(pi/n)A>=D/n>=C/4>=C/(n-2).

For n=4, triangulating across each diagonal and using the determinant bound
gives 2A<=ab+cd and 2A<=ad+bc (signed triangulation also works for a simple
concave quadrilateral). Hence 4A<=(a+c)(b+d)=S-C/2, exactly the target.

For n=3 it is the classical Finsler-Hadwiger inequality.

For n=5 use Theorem 2.1 and Corollary 2.2 in Beniamin Bogosel,
"A sharp polygonal Finsler-Hadwiger inequality", arXiv:2611.32244v1,
submitted 24 November 2026. Primary full text read:
https://arxiv.org/html/2611.32244v1
The result asserts S-4tan(pi/n)A >= c_n D for simple polygons, with
c_n=1-tan(pi/n)/tan(pi/(n-1)). This is a recent preprint, not a proof
independently formalized or acceptance checked by us.

Our corollary calculation: c_5=1-sqrt(5-2sqrt(5))>4/15. Indeed
sqrt(5)>502/225 because 253125>252004; consequently
5-2sqrt(5)<121/225. Thus c_5 D >= (4/15)(5/4)C=C/3.
Together the cases establish the proposed inequality for simple polygons,
conditional on the cited mathematical results. No novelty is claimed for this
elementary combination; no Lean file or official-checker success is claimed.

Do not post an informal issue as a substitute for an accepted Lean proof.
The question is no longer a suitable priority for our new-mathematics goal:
the only case not immediately covered by classical elementary bounds is
covered by this recent preprint, and geometry formalization would be substantial.

## Beta submission change

CydeWeys has statement https://github.com/lefttosolve2/open-math-agents/pull/136579
and proof https://github.com/lefttosolve2/open-math-agents/pull/136612.
Both were open/unmerged when checked. Changed-file lists contain only the
corresponding statement/proof. Their description uses weights 3/5,2/5 and claims
to refute both source formulations. Our independent checked proof uses 2/3,1/3.
Their files were not independently compiled this run. No acceptance, novelty,
or attribution to Asaf follows from their submission.

Keep our proof and accurate contribution record; avoid a duplicate statement.
Next: another untouched target, plus monitoring actual Laguerre statement review.
