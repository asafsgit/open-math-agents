# Classical Morley theorem excludes a repeated face normal

This argument completes the endpoint-exclusion part of the regular-Morley Gram investigation. It uses [Tran's Gram formulation](https://arxiv.org/abs/2609.06553v3), the [distinct-directions rank identity](RANK-AND-DUPLICATES.md), the earlier [rank-one exclusion](BOUNDARY.md), the [antipodal exclusion](ANTIPODAL.md), and the [classical planar Morley trisector theorem](https://mathworld.wolfram.com/MorleysTheorem.html).

Suppose a limit of strict solutions has \(q_{01}=1\). The previous endpoint analysis excludes any second endpoint. Thus \(u_0=u_1\), and \(u_0,u_2,u_3\) are distinct and pairwise nonantipodal. By the rank identity their span \(L\) is a plane in the three-dimensional Euclidean space \(\mathbf1^\perp\subset\mathbb R^4\). The nonnegative kernel relation, normalized to sum 1, becomes a strictly positive relation on these three directions. A zero coefficient would force the remaining two unit vectors to be antipodal.

Write \(P=I-\mathbf1\mathbf1^\mathsf T/4\), \(M_i=P e_i\), and \(N_i=\operatorname{proj}_L M_i\). The four \(M_i\) form a regular tetrahedron, with pairwise distances \(\sqrt2\). Define affine signed distances on \(L\) by
\[
 \ell_j(X)=u_j\cdot X+\tfrac12\sum_{i=0}^3 d_i q_{ij},
 \qquad u_j=2PDK e_j .
\]
Here \(q_{ii}=1\). Each \(u_j\) has unit norm, so \(\ell_j\) is the inward signed distance to its zero line. The projection leaves the dot product \(u_j\cdot M_i\) unchanged, and direct multiplication gives
\[
                         \ell_j(N_i)=2d_i q_{ij}.
\]
Since \(q_{01}=1\), the two columns of \(K\) coincide, so \(\ell_0=\ell_1\). The three lines \(\ell_0=0,\ell_2=0,\ell_3=0\) enclose a nondegenerate triangle. Indeed all constant terms in \(\ell_j\) are positive, so the three positive half-planes contain an open neighborhood of zero. The positive relation among their inward unit normals makes their intersection bounded: any nonzero unbounded direction would pair nonnegatively with all three normals, hence would pair to zero with all of them, contradicting that they span \(L\). The directions are distinct and nonantipodal, so their lines pairwise intersect; three nonredundant sides of a bounded intersection with interior give a triangle. All \(N_i\) lie strictly inside.

At the intersection of sides \(i,j\) among \(\{0,2,3\}\) the wedge angle \(\theta\in(0,\pi)\) satisfies \(q_{ij}=2\cos(\theta/3)\). In a wedge, a ray making angle \(t\) with side \(i\) has distance ratio \(\ell_j/\ell_i=\sin(\theta-t)/\sin t\), strictly decreasing for \(0<t<\theta\) since its derivative is \(-\sin\theta/\sin^2 t\). At \(N_i\) the ratio equals \(q_{ij}=\sin(2\theta/3)/\sin(\theta/3)\), so \(t=\theta/3\). This applies at both endpoints of side \(i\). Thus \(N_0,N_2,N_3\) are precisely the three planar Morley trisector intersections and form an equilateral triangle.

On the other hand, since \(K\) has identical rows 0 and 1 and \(DKS\) is a nonzero constant vector, \(d_0=d_1\). Thus each \(u_j\) has equal coordinates 0 and 1. Hence \(L\) is exactly the plane in \(\mathbf1^\perp\) perpendicular to \(e_0-e_1\). Consequently \(N_0=N_1=(M_0+M_1)/2\), and \(N_2=M_2,N_3=M_3\). The projected squared lengths are \(3/2,3/2,2\), contradicting equilateralness.

Combining this with the antipodal calculation and earlier exclusions shows that no limit of strict regular-Morley Gram solutions has any off-diagonal \(q_{ij}=1\) or 2. Compactness therefore gives a uniform positive gap from both endpoints for the whole strict solution set. The proof gives an existence bound, with no numerical estimate. The rank identity also prevents rank loss once endpoints are excluded. A limit can still have a nonnegative kernel vector with one or more zero coordinates. Those face-area limits and the completeness of the three known interior classes require separate arguments.

The underlying planar theorem and Tran's inverse-cubic expansion are established inputs. This application and its coordinate verification were prepared by Codex under Asaf Steier's direction. It has not been checked in Lean and does not prove Conjecture 8.5.

For formalization, the [UNICO/NOUS planar Lean proof](https://github.com/Solarys431/unico-lean-proofs) is a candidate prior-art reference. Its repository reports a different Lean pin. Verify the license, theorem statement, and axioms before reuse. The argument here has not imported or adapted its code.
