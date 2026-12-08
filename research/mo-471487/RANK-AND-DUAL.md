# MO-471487 · The optimizer can require one rank per summand

Drew Brady asks for the maximum and maximizers of
$f(X)=\sum_{i=1}^N z^T X(I+P_iX)^{-1}z$ over real $X\succeq0$ with trace one, for a unit $z$ and positive semidefinite $P_i$. The MathOverflow discussion includes first-order conditions in a factor of $X$, and Brady reports numerical evidence that rank one can fail. Upstream main already contains a Lean proof of the registered Schur-complement formulation. The results below address the optimizer rank and a vector dual. They are a written derivation with exact arithmetic checks. Their priority and formal acceptance are unverified. [Original question, comments and answer](https://mathoverflow.net/questions/471487) · [Upstream Lean statement](https://github.com/lefttosolve2/open-math-agents/blob/main/statements/mo-471487.lean) · [Upstream Lean proof](https://github.com/lefttosolve2/open-math-agents/blob/main/proofs/mo-471487.lean)

## Variational formula and global optimizer conditions

Write $P_i=B_i^TB_i$, put $r_i(u_i)=z-B_i^Tu_i$, and set
$$
F(X,u)=\sum_i\bigl(\|u_i\|^2+r_i(u_i)^T X r_i(u_i)\bigr).
$$
For $X\succeq0$, the unique minimizer in $u_i$ obeys
$u_i=B_i Xr_i(u_i)$. Indeed, the Hessian divided by two is $I+B_iXB_i^T\succ0$. Substituting this equation into the quadratic gives
$$
\|u_i\|^2+r_i^TXr_i=z^TXr_i,\qquad (I+P_iX)r_i=z.
$$
The second matrix is invertible by the determinant identity $\det(I+AB)=\det(I+BA)$, applied with $A=B_i^T$, $B=B_iX$. Thus $f(X)=\min_uF(X,u)$, including singular $X$.

For trace-one $X$, the minimizing vectors satisfy $\sum_i\|u_i\|^2\le F(X,0)\le N$. Apply Sion's minimax theorem on the compact convex domain of $X$ and the closed ball $\sum_i\|u_i\|^2\le N$, using affinity in $X$ and convexity in $u$. For fixed $u$, the spectral theorem evaluates the maximum of $\operatorname{tr}(X S(u))$, where $S(u)=\sum_i r_i r_i^T$. This gives
$$
f^*=\min_u\left(\sum_i\|u_i\|^2+\lambda_{\max}(S(u))\right).
$$
The unrestricted minimum agrees with the ball minimum since outside the ball the objective is greater than $N$, which is its value at $u=0$. For any minimizing $u$, a trace-one positive semidefinite $X$ is optimal exactly when $u_i=B_iXr_i$ for all $i$ and the range of $X$ lies in the top eigenspace of $S(u)$. These conditions give equality in the two bounds $f(X)\le F(X,u)\le f^*$. Equality in the trace bound is equivalent to support in the top eigenspace by diagonalizing $S(u)$ and using positivity of $X$. [Sion, *On general minimax theorems*](https://msp.org/pjm/1958/8-1/pjm-v8-n1-p14-p.pdf)

## Rank at most $N$

Assume $N\ge1$. Start with a maximizing $X$ and its unique minimizing $u$. Let $\Pi$ be the orthogonal projection onto the span of $X^{1/2}r_i$. Then $Y=X^{1/2}\Pi X^{1/2}$ satisfies $0\preceq Y\preceq X$, has rank at most $N$, and $Yr_i=Xr_i$. In particular the same $u_i$ solves the minimizing equation for $Y$. The identity $f(Y)=\sum_i z^TYr_i$ gives $f(Y)=f(X)$. If $Y\ne0$, increase it to trace one by dividing by its trace. This preserves rank and cannot lower $f$, since $F(X,u)$ is increasing in the positive-semidefinite order for every fixed $u$. If $Y=0$, the optimum is zero. All feasible matrices then attain zero by nonnegativity and maximality, so a rank-one choice suffices. Therefore an optimizer of rank at most $\min(n,N)$ always exists.

## Sharpness for every $N$

Take $n=N$, let $\mathbf{1}$ be the all-ones vector, and define
$$
 z=\mathbf{1}/\sqrt N,\quad v_i=2\mathbf{1}-e_i,\quad
 P_i=N(v_iv_i^T+I-e_i e_i^T),\quad X_* = I/N.
$$
Each $P_i$ is positive definite: if its quadratic form vanishes then the vector is a multiple of $e_i$ and is orthogonal to $v_i$, hence zero. At $X_*$, $r_i=e_i/(2\sqrt N)$, because $(I+P_iX_*)r_i=z$. Thus $S=I/(4N)$. At the minimizing vectors $u_i$ for $X_*$, $F(X,u)$ is constant over the whole feasible set, so $f(X)\le F(X,u)=f(X_*)=1/(2N)$.

If equality holds, these same $u_i$ minimize $F(X,\cdot)$, so $B_iXr_i=B_iX_*r_i$. Since $P_i\succ0$, its square root $B_i$ is invertible. The $r_i$ are a basis, which forces $X=X_*$. The unique optimizer therefore has rank exactly $N$. In particular, two summands can force rank two.

An independent SymPy script verified 96 exact rational instances of the projection identities and 64 exact objective-gap and uniqueness checks on the sharp family in dimensions 1 through 8. Run `python audit-rank.py` with SymPy. For the exact checks the unnormalized all-ones vector is used, which multiplies the objective by $N$. Asaf Steier directed the research and OpenAI Codex developed this derivation and checked the finite examples. [Audit script](audit-rank.py)
