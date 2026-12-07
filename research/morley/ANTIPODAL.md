# No closure point with a single antipodal pair

Use the normalization and the closure Gram equations of [Tran v3, Conjecture 8.5](https://arxiv.org/abs/2609.06553v3), with \(P=I-\mathbf 1\mathbf 1^\mathsf T/4\) and \(u_i=2PDK e_i\). The [rank identity](RANK-AND-DUPLICATES.md) and the [earlier endpoint exclusions](BOUNDARY.md) leave the possibility of a single antipodal pair with all other entries strictly between 1 and 2. This note rules out that possibility by algebra. The identities are also checked independently over the rationals by [the symbolic verifier](check-antipodal.py).

Assume \(q_{01}=2\) and put
\[
 a=q_{02},\ b=q_{12},\ c=q_{03},\ d=q_{13},\ e=q_{23},\qquad
 p=a+b,\quad r=c+d,\quad
 x=3(a-b)/p,\quad y=3(c-d)/r .
\]
All of \(a,b,c,d,e\) are in \((1,2)\), so \(|x|,|y|<1\). Since \(u_0=-u_1\), \(DK(e_0+e_1)\) is constant, giving \(D=\operatorname{diag}(s,s,3s/p,3s/r)\) with \(s>0\). The cubic relation \(h(a)+h(b)=0\) gives \(a^2-ab+b^2=3\), and similarly for \(c,d\). Therefore
\[
 p^2=\frac{36}{3+x^2},\qquad r^2=\frac{36}{3+y^2},\qquad
 h(a)/p=-\frac{x(9-x^2)}{6(3+x^2)}.
\]
Set \(w=3e/(pr)\), \(U=P(-1,1,x,y)^\mathsf T\), and
\[
 V(x,w)=2P\big(1/2+x/6,\ 1/2-x/6,\ (3+x^2)/12,\ w\big)^\mathsf T.
\]
Then \(u_0=sU\) and \(u_2=spV(x,w)\). The formula for \(u_3\) swaps \(x,y\), \(p,r\) and the third and fourth coordinates. The norm of each \(u_i\) is 1, so with \(N=\|U\|^2=2+3(x^2+y^2)/4-xy/2\) we obtain
\[
 F(x,w):=\frac{36\|V(x,w)\|^2}{3+x^2}=N,\qquad F(y,w)=N.
\]
The dot-product equality \(u_0\cdot u_2=h(a)\) is equivalent to
\[
 0=U\cdot V(x,w)+\frac{x(9-x^2)}{6(3+x^2)}N
   =\frac{(x-3y)(-12w(x^2+3)+x^3y+9x^2-9xy+15)}{24(x^2+3)}.
\]
There is also the swapped identity. Write \(W(x,y)=(x^3y+9x^2-9xy+15)/(12(x^2+3))\).

If \(x\ne3y\) and \(y\ne3x\), then \(w=W(x,y)=W(y,x)\). Their difference is
\[
 \frac{(x-y)(x+y)(xy+1)}{(x^2+3)(y^2+3)}.
\]
Because \(|x|,|y|<1\), this forces \(y=x\) or \(y=-x\). Substituting in \(F(x,W(x,y))-N\) gives, respectively,
\[
 -\frac{9x^2(x^2-1)^2}{(x^2+3)^3},\qquad
 -\frac{36x^2(x^2-1)^2}{(x^2+3)^3}.
\]
Thus \(x=y=0\). If one of \(x=3y,\ y=3x\) holds, interchange \(x,y\) to arrange \(y=3x\). Unless \(x=0\), the first factor \(x-3y\) is nonzero and \(w=W(x,3x)\). The corresponding norm difference is \(-144x^2(x^2-1)^2/(x^2+3)^3\), again impossible.

Finally \(x=y=0\) implies \(a=b=c=d=\sqrt3\), \(s^2=1/2\), and \(p=r=2\sqrt3\). The norm equality reduces to \(F(0,e/4)-2=(3e-5)^2/4=0\). Thus \(e=5/3\). In this case \(\|u_2-u_3\|^2=3(e-1)^2\), giving \(u_2\cdot u_3=1/3\), whereas \(h(5/3)=5/27\). This is a contradiction.

Combining with the [rank argument](RANK-AND-DUPLICATES.md), any endpoint limit of strict solutions must now have exactly three distinct directions, precisely one repeated pair with \(q_{ij}=1\), and no antipodal pair. This is a supporting paper argument with an exact check of the algebra, with Lean formalization pending. The full conjecture and the repeated-pair boundary are unresolved here.
