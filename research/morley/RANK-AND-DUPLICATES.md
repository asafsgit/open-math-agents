# Morley Gram boundary · rank from the number of distinct normals

The argument uses the strictly signed inverse-cubic series from Lemma 3.1 of [Tran v3](https://arxiv.org/abs/2609.06553v3). It concerns closure points of the exact Gram formulation, including positive limiting scales and a normalized nonnegative kernel vector, as established in [the preceding calculation](BOUNDARY.md).

Suppose \(H\) has unit diagonal and is the Gram matrix of the four vectors \(u_i\). Let \(K=f[H]\) entrywise, where \(f\) is the inverse on \([1,2]\) of \(h(q)=(3q-q^3)/2\). Assume \(H=4KDPDK\), with \(D>0\) diagonal and \(P=I-\mathbf1\mathbf1^\mathsf T/4\). Finally, assume \(HS=0\), \(S\ge0\), and \(\mathbf1^\mathsf T S=1\).

## Invertibility on distinct normals

Let \(v_1,\dots,v_m\) be the distinct unit vectors among the \(u_i\), and \(B=(f(v_i\cdot v_j))\) their collapsed matrix. Tran's series \(f(t)=\sqrt3-\sum_{n\ge1} c_n t^n\) has \(c_n>0\) and absolute convergence on \([-1,1]\). For \(z\perp\mathbf1\) in \(\mathbb R^m\),
\[
 z^\mathsf T Bz=-\sum_{n\ge1} c_n
        \Big\|\sum_{j=1}^m z_j v_j^{\otimes n}\Big\|^2.
\]
Choose \(w\) for which the real numbers \(v_j\cdot w\) are distinct. The forbidden choices are a finite union of proper hyperplanes. If the displayed quadratic form vanishes, pairing each tensor with \(w^{\otimes n}\) gives the moments \(\sum_j z_j(v_j\cdot w)^n=0\) for \(1\le n\le m-1\). The zeroth moment vanishes by hypothesis. Vandermonde invertibility gives \(z=0\). Therefore \(B\) is strictly negative on the sum-zero subspace, and its quadratic form on \(\mathbf1\) is positive since all entries are positive. The spectral theorem gives exactly one positive and \(m-1\) negative eigenvalues. This also covers \(m=1\).

The proof uses higher tensor powers to obtain strictness even when the ordinary Gram term is singular. Its strictness holds with antipodal normals as long as they are distinct.

## Exact rank identity

Let \(E\) be the \(4\times m\) membership matrix of the distinct direction classes. Then \(K=EBE^\mathsf T\), so \(\operatorname{rank}K=m\) because \(E\) has full column rank and \(B\) is invertible. Thus \(DK\) has rank \(m\). From \(HS=0\) and \(H=4(PDK)^\mathsf T(PDK)\) we get \(PDKS=0\). Each component of \(DKS\) is strictly positive, so \(DKS\) is a nonzero element of \(\operatorname{im}(DK)\cap\ker P\). As \(\ker P=\mathbb R\mathbf1\), projection reduces the rank by exactly one. Consequently
\[
                  \operatorname{rank}H=\operatorname{rank}(PDK)=m-1.
\]

Therefore the rank-two part of the boundary consists only of configurations with three distinct directions, hence exactly one repeated pair. In the notation of the statement, precisely one \(q_{ij}=1\). Since the preceding endpoint calculation excludes any second endpoint entry for a limit of strict solutions, the other five entries are strictly between 1 and 2. The collapsed three directions admit a strictly positive convex relation: a zero component would express zero using only two unit vectors, which would be antipodal and create a second endpoint. Rank-three closure points can have no repeated pair, so a boundary endpoint there must be a single \(q_{ij}=2\).

The remaining feasibility problems are the three-direction repeated-face case and the four-direction case with one antipodal pair. The interior four-cross-edge conjecture is still open. The tensor-series input belongs to Tran. This supporting argument was developed by Codex under Asaf Steier's direction and has not yet been verified in Lean.
