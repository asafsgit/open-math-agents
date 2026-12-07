# Zero face weight is incompatible with the regular-Morley equations

This is an exact arithmetic continuation of [the zero-weight reduction](FACE-WEIGHT-LIMIT.md) for [Tran's Conjecture 8.5](https://arxiv.org/abs/2609.06553v3). It eliminates the entire zero-weight boundary after the [endpoint cases](REPEATED-NORMAL.md). It leaves the interior classification of regular-Morley tetrahedra open.

Let the first three normals be the planar triple of the zero-weight reduction, with positive equilibrium weights \(S_j\); the fourth has weight zero. Let \(A,B,C\) be one-third of the planar triangle angles opposite sides \(0,1,2\). Then \(A+B+C=\pi/3\). Relabel so \(A\le B\le C\). In the base \(3\times 3\) block \(B_0\) of \(K\), the diagonal is 1 and the opposite off-diagonal entries are \(2\cos A,2\cos B,2\cos C\). The weights \(S_j\) are proportional to \(\sin(3A),\sin(3B),\sin(3C)\) by the sine rule (equivalently the planar normal equilibrium).

Put \(r_i=1/(B_0S)_i\), \(i=0,1,2\). From \(PDKS=0\), the base scales are \(d_i=s r_i\) for some \(s>0\). Define
\[
 z_{ij}=r_i(B_0)_{ij},\qquad m_j=\tfrac13\sum_{i=0}^2 z_{ij},
 \qquad V_0=\sum_{i=0}^2(z_{i0}-m_0)^2 .
\]
The barycenter calculation from the previous note gives \(d_3 q_{j3}=s m_j\). Therefore \(u_j\) has coordinates \(2s(z_{0j}-m_j,z_{1j}-m_j,z_{2j}-m_j,0)\). In particular \(4s^2V_0=1\).

By the cubic Gram relation and the zero-weight equilibrium, the fourth scale \(d_3=s\sqrt D\) satisfies
\[
 D=\frac{\sum_j S_j m_j^3}{3\sum_j S_jm_j}>0.
\]
Indeed \(\sum_j S_j h(m_j/\sqrt D)=0\) with \(h(q)=(3q-q^3)/2\). For \(v=(r_0m_0,r_1m_1,r_2m_2,D)\), the actual formula for the fourth normal is \(u_3=2sPv/\sqrt D\), where \(P\) projects perpendicular to the constant vector in \(\mathbb R^4\). Thus its unit norm would require
\[
                  \Delta := 4D V_0-4\sum_i v_i^2+\left(\sum_i v_i\right)^2=0 .
\]
The certificate below gives \(\Delta>0\), which is equivalent to \(\|u_3\|<1\) once the first normal has unit norm.

## Rational factorization

Take \(x=\sqrt3\tan(A/2)\), \(y=\sqrt3\tan(B/2)\), and \(z=\sqrt3\tan(C/2)=(3-3x-3y-xy)/(3+x+y-xy)\). Then for each \(t=x,y,z\), \(\cos A_t=(3-t^2)/(3+t^2)\) and \(\sin(3A_t)/\sqrt3=2t(4\cos^2 A_t-1)/(3+t^2)\), where \(A_x=A\), \(A_y=B\), \(A_z=C\). Substitution makes the residual rational over \(\mathbb Q(x,y)\). [The factorization script](symbolic-residual.py) constructs it directly using \(S_j=\sin(3A_j)/\sqrt3\), then factors numerator and denominator. The numerator is
\((x^2+3)^{12}(y^2+3)^{12}F(x,y)\) and [the denominator](zero-weight-den.txt) is a positive constant times fourth powers of nonzero factors. The explicit [polynomial coefficient data](zero-weight-num.txt) give \(F\) of bidegree \((8,8)\). All denominator factors are nonzero for \(x,y\in(0,1)\) and \(3x+3y+xy<3\).

As a separate check, [the integer-polynomial route](bernstein-bound.py) uses common denominators and normalizes the scales by \(r_2\). This positive rescaling multiplies \(\Delta\) by a positive fourth power. Its cleared numerator recovers the same \((8,8)\) factor with a positive coefficient and only even powers of remaining factors. This calculation does not use the floating-point mesh.

## Exact sign

Because \(A\le\pi/9\) and \(B\le\pi/6\), \(0<x\le1/3\) and \(0<y\le1/2\). The conservative bounds follow from \(4(13/14)^3-3(13/14)<1/2\), and \(11/13<\sqrt3/2\), respectively, using the monotonicity of cosine (and of tangent for the half-angles).

On \(0\le x\le1/3\), \(0\le y\le5/16\), the least tensor-product Bernstein coefficient of \(F\), after affine transfer to the unit square, is \(65536/27>0\). On \(0\le x\le1/3\), \(5/16\le y\le1/2\), apply the same check to \(G=(F(x,y)-F(0,y))/x\). Its least coefficient is \(18604321830048175/3131031158784>0\), and the boundary polynomial is
\[
 F(0,y)=243(y-3)^2(y+1)^2(y^2+6y-3)^2\ge0 .
\]
Since \(x>0\), the second check implies \(F=F(0,y)+xG>0\) even when the boundary polynomial vanishes. These are exact rational inequalities. [Verifier](check-norm-positive.py) · [results](check-norm-positive.log). For power coefficients \(a_{ij}\) of degree at most \(n,m\), the Bernstein coefficient at \((k,l)\) is
\[
 \sum_{i\le k,j\le l}a_{ij}\binom{k}{i}\binom{l}{j}/\bigl(\binom{n}{i}\binom{m}{j}\bigr).
\]
Nonnegative Bernstein basis functions sum to 1, so the exact minima bound the polynomial on the whole rectangle.

Thus no zero-weight limit exists. Together with the positive scale bounds, endpoint exclusion and rank identity, the regular-Morley solution set stays uniformly away from the degeneracies of the normalized Gram problem. This argument gives no quantitative separation from the boundary. A complete interior exclusion or classification is the remaining mathematical problem. The planar Morley theorem and the inverse-cubic expansion are established inputs. The reduction and computations here were developed by Codex under Asaf Steier's direction.

The two Bernstein coefficient lower bounds were also checked by [Lean 4.33.1](MorleyNormBernstein.lean). The Lean file takes the explicit integer coefficient table and uses only integer arithmetic, clearing positive affine and factorial denominators before kernel reduction. Both declarations depend only on propext. This checks the coefficient arithmetic. The geometric reduction, factorization identities, and the Bernstein-to-sign argument above have separate written or symbolic verification and are still to be formalized in Lean.
