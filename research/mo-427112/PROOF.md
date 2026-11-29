# MO-427112: a positive-gap identity for reciprocal Laguerre integrals

Research by Asaf Steier with OpenAI Codex (GPT-6), 29 November 2026.
Status: complete mathematical derivation; Lean formalization and independent review pending.
This is not an accepted Left to Solve result and does not establish priority or credit under its rules.

Source question: [MathArt, MathOverflow 427112 (2022)](https://mathoverflow.net/questions/427112/an-inequality-for-integrals-involving-laguerre-polynomials).
Catalogue: https://lefttosolve.com/p/mo-427112 .
Standard Laguerre recurrences: https://dlmf.nist.gov/18.9 .

## Theorem

For every integer n >= 1 and every real k >= n,
\[
 \frac{\Gamma(k+1)}{n!\,\Gamma(k-n+1)^2}
 \int_0^\infty \frac{e^{-x}x^{k-n}}{L_n(-x)}\,dx < 1.
\]
The restriction n > 0 is necessary: n = 0 gives equality. The source discusses n = 2,3,...; this proof also covers n = 1.

Put m = k-n >= 0, and define
\[
 P_n(x)=L_n(-x)=\sum_{j=0}^n\binom nj\frac{x^j}{j!},
 \qquad S_n(m)=\frac{(m+1)\cdots(m+n)}{n!},\quad S_0=1.
\]
We prove the stronger exact identity
\[
 1-\frac{S_n(m)}{\Gamma(m+1)}
      \int_0^\infty \frac{e^{-x}x^m}{P_n(x)}\,dx
 =
 \frac1{\Gamma(m+1)}
 \int_0^\infty e^{-x}x^m
 \frac{\sum_{j=0}^{n-1}S_j(m)P_j(x)}{P_n(x)^2}\,dx. \tag{1}
\]
Its right-hand side is strictly positive: S_j(m)>0 and P_j(x)>=1 for x>=0,
and the j=0 summand is 1. The gamma recurrence identifies the prefactor with
the question's prefactor.

## Polynomial certificate

Let Phi_m be the real-linear functional on polynomials in t given by
\[
 \Phi_m(t^h)=m^{\underline h}=m(m-1)\cdots(m-h+1),\qquad
 \Phi_m(1)=1.
\]
This is an algebraic functional; we do not assume it is a positive measure.
For every polynomial f,
\[
 \Phi_m(t f(t)+t f'(t))=m\Phi_m(f(t)). \tag{2}
\]
It suffices to check monomials, where this is
m^{underline(h+1)}+h*m^{underline h}=m*m^{underline h}.

Generalized Vandermonde gives
\[
 \Phi_m(P_n(t))=\sum_{j=0}^n\binom nj\binom mj
              =\binom{m+n}{n}=S_n(m). \tag{3}
\]
One can avoid any issue about nonintegral binomial coefficients by observing
that both sides are polynomials in m and agree at all nonnegative integers.

Define the polynomial
\[
 H_n(x)=\Phi_m\left(\frac{P_n(x)-P_n(t)}{x-t}\right)
 =\sum_{j=1}^n\frac{\binom nj}{j!}
       \sum_{h=0}^{j-1}m^{\underline h}x^{j-1-h}.
\]
The quotient here denotes polynomial division (the divided difference),
including at x=t. Thus H_0=0, H_1=1 and deg H_n <= n-1.

The standard Laguerre identities are
\[
 (n+1)P_{n+1}=(x+2n+1)P_n-nP_{n-1},\qquad
 xP_n'=n(P_n-P_{n-1}). \tag{4}
\]
Applying the divided-difference operation and Phi_m to the first one gives
\[
 (n+1)H_{n+1}=(x+2n+1)H_n-nH_{n-1}+S_n. \tag{5}
\]

For completeness, write f(x,t)=(P_n(x)-P_n(t))/(x-t). Then
\[
 (x-t)f=P_n(x)-P_n(t),
\]
so Phi_m(t f)=x H_n-P_n+S_n. Also,
\[
 x f_x+t f_t
 =\frac{xP_n'(x)-tP_n'(t)}{x-t}-f
 =n(f_n-f_{n-1})-f_n.
\]
Applying Phi_m and (2) yields
\[
 xH_n'+(m+1-x)H_n
       =S_n-P_n+n(H_n-H_{n-1}). \tag{6}
\]
All these equalities are polynomial identities, valid for arbitrary real m.

## Positive discrete Wronskian

For n>=1 let
\[
 D_n=P_{n-1}H_n-P_nH_{n-1}.
\]
Using (4) and (5), at index n-1,
\[
 nD_n=(n-1)D_{n-1}+S_{n-1}P_{n-1}\quad(n>=2).
\]
Since D_1=1, induction gives
\[
 nD_n=\sum_{j=0}^{n-1}S_jP_j=:R_n. \tag{7}
\]

For x>0, differentiate
\[
 F_n(x)=e^{-x}x^{m+1}\frac{H_n(x)}{P_n(x)}.
\]
Equations (4), (6), and (7) give
\[
 F_n'(x)=e^{-x}x^m
       \left(\frac{S_n}{P_n(x)}-1+
                       \frac{R_n(x)}{P_n(x)^2}\right). \tag{8}
\]
Indeed the numerator of the quotient derivative is
\[
 [xH_n'+(m+1-x)H_n]P_n-xH_nP_n'
 =S_nP_n-P_n^2+n(P_{n-1}H_n-P_nH_{n-1})
 =S_nP_n-P_n^2+R_n.
\]

## Integrating the certificate

There are no zeros of P_n on [0,infinity), since its coefficients are
nonnegative and its constant term is 1. At zero, F_n tends to zero because
m+1>0 and H_n/P_n is continuous. At infinity F_n tends to zero because
H_n is a polynomial, 1/P_n<=1, and exponential decay dominates every real
power. Each term in (8) is absolutely integrable: near zero it is bounded
by a constant times x^m; at infinity by an exponential times a polynomial
times x^m. Integrating (8) over (epsilon,T), then taking epsilon down to
zero and T to infinity, proves (1), using
\[
 \int_0^\infty e^{-x}x^m\,dx=\Gamma(m+1).
\]
The positive continuous integrand on the right of (1) has positive integral,
which proves the theorem.

## Reproducibility and formalization status

Symbolic expansion has checked (6), (7), and (8) for degrees 1 through 5
with m left symbolic; these checks are supporting diagnostics, not a
substitute for the general derivation above.

A Lean proof can define P_n by the standard three-term recurrence,
S_n by (n+1)S_(n+1)=(m+n+1)S_n, and H_n by (5).
This avoids formalizing the auxiliary functional, provided (6) is proved
inductively and the standard polynomial definition is kept faithful.
Analytic obligations: polynomial regularity, positivity of P_n, gamma
integrability, endpoint limits, and the improper fundamental theorem.

No claim of a complete Lean proof, acceptance, or solve credit is made here.
