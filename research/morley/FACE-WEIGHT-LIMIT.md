# Limits with a vanishing face weight

With the endpoint limits excluded, every closure point has four distinct nonantipodal unit normals and Gram rank three. A normalized nonnegative kernel vector cannot have support one or two. This follows from unit length and the absence of antipodal pairs. If it has any zero component, relabel it as \(S=(S_0,S_1,S_2,0)\) with \(S_0,S_1,S_2>0\).

The first three normals span a plane \(L\). With the same \(M_i=P e_i\) and signed distances as in [the repeated-normal calculation](REPEATED-NORMAL.md), their side lines in \(L\) enclose a triangle and the projections \(N_0,N_1,N_2\) of the first three \(M_i\) form its planar Morley triangle. Their projected squared side lengths are equal. All three original squared distances are 2, so the squared height differences of the three \(M_i\) above \(L\) are equal. Three real heights with equal pairwise distance are equal. The triangle \(M_0 M_1 M_2\) is therefore parallel to \(L\). Since \(\sum_i M_i=0\) and \(M_3\) is on the perpendicular through the center of the first three, the projection of \(M_3\) is the centroid \(C\) of the Morley triangle. Use a translated coordinate system with \(C=0\), and orient the perpendicular towards \(M_3\), whose height is \(2/\sqrt3\).

This reduces the consistency test to two planar triangle angles. For any candidate base triangle, scale its Morley triangle to side length \(\sqrt2\). Denote the three inward normals by \(u_j\), the corresponding signed distances by \(\ell_j\), and the positive weights in the planar equilibrium by \(S_j\), normalized to sum 1. Set \(d_j=\ell_j(N_j)/2\) and \(L_j=\ell_j(C)\) for \(j=0,1,2\). The unknown top scale is determined by the equilibrium:
\[
 h_j=\frac{3q_j-q_j^3}{2},\quad q_j=\frac{L_j}{2d_3},\quad
 \sum_{j=0}^2 S_j h_j=0
 \quad\Longrightarrow\quad
 d_3^2=\frac{\sum_j S_j L_j^3}{12\sum_j S_j L_j}.
\]
The in-plane component \(v\) of the top normal is uniquely determined by \(u_j\cdot v=h_j\), since the \(u_j\) span \(L\) and the displayed equilibrium is their only linear relation. The in-plane signed distances to the top face are \(\ell_3(N_j)=2 d_j q_j\). Since \(C\) is the centroid, their mean is \(\ell_3(C)\). Thus the remaining equations are
\[
 v\cdot(N_j-C)=2d_j q_j - \frac23\sum_{k=0}^2 d_k q_k,\qquad
 \eta=\sqrt3\left(d_3-\tfrac13\sum_{k=0}^2 d_k q_k\right),\qquad
 \|v\|^2+\eta^2=1,
\]
where the top normal is \(v+\eta n\) and \(n\) is the upward unit normal. These equations, \(1<q_j<2\), and \(\eta\ne0\) are necessary for a zero-weight limit. They are also sufficient for a closure-system candidate with nonnegative weights: the constructed top face realizes the required signed-distance matrix at the four regular vertices and obeys the cubic normal Gram relation. Whether such a candidate is an actual limit of strict solutions is a separate question.

## Equilateral base has no candidate

For an equilateral base, \(a=q_{01}=q_{02}=q_{12}=2\cos(\pi/9)\), all \(d_0=d_1=d_2=d\), and symmetry gives \(q_j=\sqrt3\) and \(v=0\). The side normal norm, from \(2PDK e_j\), is \(\sqrt{8/3}\,d(a-1)\). The top normal norm is \(2d(4-a)/3\), because \(d_3=d(1+2a)/(3\sqrt3)\). Both norms would be 1, implying \(\sqrt6(a-1)=4-a\). Squaring leads to \(5a^2-4a-10=0\). But \(a^3-3a-1=0\), from \(h(a)=-1/2\), and these two rational polynomials are coprime. The [exact polynomial check](check-face-weight.py) verifies the contradiction. A nonsymmetric base remains to be tested.

Prepared by Codex under Asaf Steier's direction, using Tran's Gram setup and classical planar Morley. This is a paper reduction and an exact special-case calculation, with Lean verification pending.
