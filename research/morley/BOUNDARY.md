# Opposite endpoint pairs in the Morley Gram equations

This is an exact calculation for the closed interval version of Tran's Gram equations in Conjecture 8.5 of [v3](https://arxiv.org/abs/2609.06553v3). The original conjecture uses the open interval.

Write \(K_{ii}=1\), \(K_{ij}=q_{ij}=q_{ji}\in[1,2]\) for \(i\ne j\), \(h(t)=(3t-t^3)/2\), and \(H_{ij}=h(K_{ij})\). Assume \(H=KD(4I-\mathbf{1}\mathbf{1}^{\mathsf T})DK\) for positive diagonal \(D=\operatorname{diag}(d_i)\). Set \(v_i=DK e_i\) and \(P=I-\mathbf{1}\mathbf{1}^{\mathsf T}/4\). Then \(H_{ij}=4(Pv_i)\cdot(Pv_j)\), and \(2Pv_i\) are unit vectors.

- If \(q_{ij}=1\), then \(H_{ij}=1\) gives \(Pv_i=Pv_j\). Thus \(v_i-v_j\) is constant. Its coordinates at \(i,j\) are zero, so the two columns of \(K\) agree.
- If \(q_{ij}=2\), then \(H_{ij}=-1\) gives \(Pv_i=-Pv_j\). The vector \(v_i+v_j\) is constant, so \(d_i=d_j=s\) and \(d_k(q_{ki}+q_{kj})=3s\) for each \(k\notin\{i,j\}\). The identity \(H_{ik}+H_{jk}=0\) gives \(a^2-ab+b^2=3\) for \(a=q_{ik}\), \(b=q_{jk}\), after dividing \(h(a)+h(b)=0\) by \((a+b)/2\). Since \((a-1)(b-1)\ge0\), one has \(3=(a+b)^2-3ab\le(a+b)^2-3(a+b)+3\), hence \(a+b\ge3\). Equality forces \((a,b)=(1,2)\) or \((2,1)\).
- If the opposite pair \(q_{kl}=2\) as well, write \(d_k=d_l=t\). The two row sums of the \(2\times2\) block \(K_{\{i,j\},\{k,l\}}\) equal \(3t/s\) and its two column sums equal \(3s/t\). Each sum is at least 3 by the preceding point. Consequently \(s=t\), every sum is 3, and the block is a checkerboard of 1 and 2. The diagonal equations give \(4s^2=1\). Both checkerboards satisfy the equations with \(s=1/2\) and \(H\) of rank one. In particular these have a different rank from the tetrahedra in the conjecture.

This calculation controls the case of two disjoint endpoint entries equal to 2. The full boundary with just one endpoint pair, and the exclusion or existence of an asymmetric interior branch near a singular point, remain open in this investigation. The matrix formulation is Tran's, and the venue already has reductions by other contributors. This note and the numerical search were developed with Codex under Asaf Steier's direction.

## All rank-one solutions in the closure with a positive kernel vector

When \(H\) has rank one and diagonal 1, it equals \(\epsilon\epsilon^{\mathsf T}\) for signs \(\epsilon_i\in\{-1,1\}\). A positive vector in its kernel forces both signs. The cubic \(h\) is strictly decreasing on \([1,2]\), with \(h(1)=1\) and \(h(2)=-1\), so \(q_{ij}=1\) within a sign class and 2 across classes. The opposite-vector argument above applied to each cross pair makes all scales equal to a common \(s\). If the class sizes are \(m\) and \(4-m\), the squared norm of \(2Pv_i\) is \(m(4-m)s^2\), giving \(s=1/\sqrt{m(4-m)}\). Conversely either class-size split gives this rank-one solution by direct substitution. Thus up to permutation, there are two such boundary points: the \(2+2\) point above and a \(1+3\) point.

## Rank-three tetrahedra cannot accumulate at a rank-one solution

Suppose a sequence of solutions to the strict Gram equations converges in \((K,D)\) to a rank-one solution with both sign classes. Put \(u_i=2PDK e_i\) along the sequence and retain the notation \(s\) for the common limiting scale. Choose distinct indices \(i,j\) in the same limiting sign class; at least one class has two members. Let \(a=q_{ij}-1>0\) and \(\Delta=\|u_i-u_j\|\). The cubic yields the exact identity
\[
\Delta^2=2-2h(1+a)=a^2(3+a).
\]

For an index \(k\) in the opposite class, use
\[
h(q_{ik})-h(q_{jk})=(u_i-u_j)\cdot(u_k+u_i)-\tfrac12\Delta^2=o(\Delta),
\]
because \(u_k+u_i\to0\). Since \(h'(2)=-9/2\), this gives \(q_{ik}-q_{jk}=o(a)\).

In a \(2+2\) split, normalize \(K e_i-K e_j\) by \(a\). It tends to \(z=-e_i+e_j\) since both other indices are in the opposite class. Using \(u_i-u_j=2PD(K e_i-K e_j)\) gives \(3=4s^2\|Pz\|^2=2\), a contradiction.

For the \(1+3\) split take the maximum of the three within-class gaps as the common normalization. For each pair the difference in the opposing coordinate is little-o of that pair's gap, hence little-o of the maximum. Pass to a subsequence and write \(x,y,z\) for the limits of the three nonnegative gaps divided by their maximum, with \(\max(x,y,z)=1\). For the pair whose relative gap is \(x\), the limiting column difference after normalization by the maximum has two coordinates \(-x,x\), third coordinate \(y-z\), and opposite coordinate zero. The other two pairs give cyclic permutations of the same expression. Hence
\[
 (y-z)^2=x^2/3,\qquad (z-x)^2=y^2/3,\qquad(x-y)^2=z^2/3.
\]
Order the labels so \(x\le y\le z=1\). Adding the two equations \(y-x=z/\sqrt3\) and \(z-y=x/\sqrt3\) gives \(z-x=(z+x)/\sqrt3\). The third requires \(z-x=y/\sqrt3\), so \(y=z+x\). The ordering forces \(x=0\), \(y=z\), and then \(y-x=z/\sqrt3\) contradicts \(z=1\). Thus the \(1+3\) point is also excluded.

For genuine tetrahedron solutions the limiting scales can be assumed positive. Normalize the positive kernel vector \(S\) by \(\sum S_i=1\). Then \(PDKS=0\), so \(d_i(KS)_i\) is constant, and \(1\le(KS)_i\le2\) gives \(d_i/d_j\in[1/2,2]\). If all limiting scales vanished, the Gram diagonal could not stay 1. For boundedness, \(HS=0\), \(S_i>0\), and \(H_{ii}=1\) give a pair \(i,j\) with \(h(q_{ij})<0\), hence \(q_{ij}>\sqrt3\). The difference between coordinates \(i\) and \(j\) of \(v_i-v_j\) has magnitude \((q_{ij}-1)(d_i+d_j)\). It is also that of \(P(v_i-v_j)\), whose norm is at most 1. By Cauchy–Schwarz and the scale ratio bound, \((\sqrt3-1)\max_k d_k\le\sqrt2\). A subsequence therefore has positive limiting scales and a nonnegative kernel vector summing to 1. This still forces both signs in a rank-one limit. So every accumulation point of the strict solutions has Gram rank at least two.

This calculation leaves the rank-two boundary and possible asymmetric interior solutions open.

In particular, the second-largest Gram eigenvalue has a positive lower bound over all strict solutions. Otherwise a sequence with that eigenvalue tending to zero would have a convergent subsequence by the compactness argument. Continuity and trace 4 would make its limiting Gram matrix rank one, which the calculation excludes. This argument does not give a numerical lower bound.

The included [exact arithmetic check](check-boundary.py) verifies both rank-one matrices and independently eliminates the normalized three-variable tangent system. These computations cover the algebraic identities above. The limiting argument has not yet been checked in Lean.

## Disjoint endpoint pairs at opposite ends of the interval

The closure also has no new rank-two point with \(q_{ij}=2\) and \(q_{kl}=1\) on the opposite edge. Indeed the columns \(k,l\) agree, so the four cross entries are \(q_{ik}=q_{il}=a\) and \(q_{jk}=q_{jl}=b\). Put \(p=a+b\) and \(\delta=a-b\). The opposite-vector condition gives scales \(d_i=d_j=s\), \(d_k=d_l=t=3s/p\), and \(3\delta^2=12-p^2\).

In coordinate order \(i,j,k,l\), the unit vector \(u_i\) equals \(P(v_i-v_j)=P(-s,s,t\delta,t\delta)\), and \(u_k=2P(sa,sb,t,t)\). Their squared norms are
\[
\begin{aligned}
 \|u_i\|^2 &=2s^2+t^2\delta^2=s^2(36/p^2-1),\\
 \|u_k\|^2 &=(sp-2t)^2+2s^2\delta^2=s^2(p^2/3-4+36/p^2).
\end{aligned}
\]
Equating the norms forces \(p=3\), so one of \(a,b\) equals 1 and the other equals 2. This is the \(1+3\) rank-one point already excluded as a limit. Thus opposite edges at the endpoints reduce to rank one whenever one of the two entries is 2.

Two entries equal to 1, whether sharing an index or disjoint, leave at most two distinct unit vectors because each such entry identifies its endpoint vectors. A nonnegative kernel vector with total mass 1 means the origin is their convex combination. Two unit vectors have this property only if they are antipodal, so the Gram matrix is rank one. In particular, a limit with two disjoint endpoint pairs is impossible for all three combinations of 1 and 2.

## Two endpoint entries sharing an index

Suppose \(q_{ij}=q_{ik}=2\). Then \(u_j=u_k\), so \(q_{jk}=1\) and columns \(j,k\) agree. Write \(a=q_{il}\), \(b=q_{jl}=q_{kl}\) and use \(p=a+b\), \(\delta=a-b\) as above. The scales \(d_i,d_j,d_k\) all equal \(s\), and \(d_l=3s/p\). In coordinate order \(i,j,k,l\), the two unit vectors of interest satisfy
\[
 u_i/s=P(-1,1,1,3\delta/p),\qquad
 u_l/s=2P(a,b,b,3/p).
\]
Expanding the difference of the squared norms and substituting \(3\delta^2=12-p^2\) gives
\[
 0=\frac{\|u_i\|^2-\|u_l\|^2}{s^2}
   =\frac{(p+3\delta)(p^2-9)}{6p}.
\]
Either factor forces \(p=3\): if \(\delta=-p/3\), substituting into \(p^2+3\delta^2=12\) also gives \(p^2=9\). The equality case for the cross entries makes \(a,b\) equal 1 and 2 in some order. All entries of \(H\) then belong to \(\{-1,1\}\), so \(H\) has rank one.

If \(q_{ij}=1\) and \(q_{ik}=2\), identical columns likewise give \(q_{jk}=2\), reducing to the preceding case. Combined with the disjoint cases and the two-1 case, no limit of strict solutions can have two entries at the endpoints, counting each undirected pair once. The boundary analysis that remains includes the rank-two locus with zero or one endpoint entry. If that entry is 1, then two vectors coincide and a convex relation among the three distinct directions implies rank at most two. If the entry is 2 and the rank is three, then the two remaining vectors are independent modulo the antipodal direction. The limiting kernel vector must put all its mass equally on the antipodal pair. This one-endpoint rank-three case remains open here.
