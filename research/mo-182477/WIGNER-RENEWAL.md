# MO-182477 · A renewal construction for the source question

The [MathOverflow question](https://mathoverflow.net/questions/182477) asks for random matrices and interacting particle systems with the exact Wigner spacing density. The venue already has a statement and proof from AlexxRussell. They entered main through the [6 December receipt commit](https://github.com/lefttosolve2/open-math-agents/commit/de0e2d08c9d06ee95ec3275787b5358bb51a0ab6), which lists statement receipt 20382 and proof receipt 20381 for this exact path. The registered target asks for a specified irreducible Gaussian spin ensemble. The construction below answers the broadly worded source question by a different mechanism. It is a research note, with a checked finite counting identity. No novelty or venue credit is claimed.

## Construction and limit

Let \(G_1,G_2,\ldots\) be independent with tail \(\Pr(G_i>t)=e^{-\pi t^2/4}\) for \(t\ge0\). Write \(S_0=0\), \(S_i=G_1+\cdots+G_i\) and \(L_N=S_N\). These gaps have mean 1 and variance \(\sigma^2=4/\pi-1\), by the Gaussian integral and integration of the tail. Given the gaps, let \(U_N\) be uniform on \([0,L_N)\). Use the \(N\) real eigenvalues \(S_0-U_N,\ldots,S_{N-1}-U_N\) for a diagonal Hermitian matrix, optionally conjugated by an independent Haar unitary.

First compute the conditional empty-interval probability on the periodic extension of the points. For a fixed length \(s\ge0\), the translated starting point is uniform modulo \(L_N\). Within a gap of length \(G_i\), the starting interval has Lebesgue length \((G_i-s)_+\). Hence, at any fixed real location \(b\), the conditional periodic void probability is
\[
R_N(s)=\frac{\sum_{i=1}^N(G_i-s)_+}{L_N}.
\]
The periodic and finite line events agree whenever \([U_N+b,U_N+b+s]\subset[0,L_N)\), outside a set of endpoints of probability zero. Their conditional probabilities differ by at most \(\min(1,(|b|+s)/L_N)\).

For \(Y_i=(G_i-s)_+\), we have \(\sum Y_i\le L_N\). This gives
\[
\left|\frac{\sum Y_i}{L_N}-\frac{\sum Y_i}{N}\right|
\le |1-L_N/N|.
\]
The expectation of the right-hand side is at most \(\sigma/\sqrt N\) by Cauchy–Schwarz. Split the edge error at \(L_N=N/2\) and use Chebyshev for the smaller lengths. The unconditioned finite-matrix void probability \(E_N(b,s)\) satisfies
\[
\left|E_N(b,s)-\mathbb{E}(G_1-s)_+\right|
\le\frac{\sigma}{\sqrt N}+\frac{2(|b|+s)+4\sigma^2}{N}.
\]
This gives the limit, uniformly for bounded \(b,s\). Integrating the tail yields \(E(s)=\int_s^\infty e^{-\pi t^2/4}\,dt\). Thus \(E(0)=1\), \(E'(s)=-e^{-\pi s^2/4}\), and \(E''(s)=(\pi/2)s e^{-\pi s^2/4}\) for positive \(s\).

## Interacting particles

The same gaps describe an anchored one-dimensional nearest-neighbor Gibbs system. Fix \(x_0=0\), take \(0<x_1<\cdots<x_N\), and use energy \(\sum_{i=1}^N V(x_i-x_{i-1})\) with \(V(t)=\pi t^2/4-\log t\) on positive distances. The coordinate change \(g_i=x_i-x_{i-1}\) has Jacobian 1. The joint Boltzmann density in these gap coordinates factors into the specified Wigner densities. Observe the bulk from the uniform origin \(U_N\) and apply the same void estimate. Including the final particle at \(L_N\) can change the line event only if the window reaches that endpoint, which is already covered by the edge bound.

## Related work

The construction uses the standard stationary-renewal viewpoint. Rayleigh interarrival laws are the shape-two Weibull case. The finite split above gives a direct error bound without a renewal theorem, and the diagonal construction places no Gaussian or independence requirement on matrix entries. [Renewal processes](https://doi.org/10.1524/zkri.2011.1389) · [Rayleigh renewal reference](https://doi.org/10.1155/2014/857437)

## Checked scope and credit

[GridVoid.lean](GridVoid.lean) checks the exact lattice analogue of the conditional void numerator and its normalization by the total gap length. The audit permits only standard axioms. The continuum estimate above is a written proof. The existing Gaussian spin statement and its proof remain credited to AlexxRussell's submission. Asaf Steier directs this research. OpenAI Codex developed the alternate construction, the error estimate and the lattice check. [Axiom audit](grid-void.log)
