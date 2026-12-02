# A recurrence for the Pascal-minor Wronskians

2 December 2026. Asaf Steier directed the research. Codex derived the recurrence and implemented and tested the certificates. [Original question](https://mathoverflow.net/questions/515594) · [Previous proof for separated minors through order ten](WRONSKIAN-CERTIFICATE.md).

## Result

All separated Pascal minors through order **13** are strictly positive for every real exponent at least one. The proof extends the previous Wronskian certificate by an exact polynomial recurrence. It applies to every choice of integer rows and columns in those orders. The finite determinant scan below goes to order 120 at specified rational exponents. The general nonvanishing question remains unresolved for arbitrary order when the exponent lies between one and two. This work has no Lean or venue verification.

## Consecutive-window identity

Let \(p_j(t)=\prod_{\ell=0}^{j-1}(t-\ell)\), \(f_j(t)=p_j(t)^r\), and \(W_k(t)=W(f_0,\ldots,f_{k-1})(t)\), where rows of a Wronskian are derivatives of orders \(0,1,\ldots\). Let \(W_0=1\). All identities here are used on the domain \(t>k-1\) for the recurrence constructing \(W_{k+1}\).

Use the Desnanot–Jacobi identity on the \((k+1)\)-square Wronskian, deleting its last two rows and first and last columns. Differentiating a \(k\)-square Wronskian replaces its last derivative row by the next derivative row. All other product-rule terms have a repeated row. Thus with \(U_k=W(f_1,\ldots,f_k)\) and \(V=W(f_1,\ldots,f_{k-1})\) the identity gives
\[
 V(t)W_{k+1}(t)=W_k(t)U_k'(t)-W_k'(t)U_k(t).
\]
Since \(f_{j+1}(t)=t^r f_j(t-1)\) and multiplication of every function in an \(m\)-square Wronskian by \(h\) multiplies it by \(h^m\), we have \(U_k(t)=t^{rk} W_k(t-1)\) and \(V(t)=t^{r(k-1)}W_{k-1}(t-1)\).

Define \(P_k=W_k/g_k\), where
\[
  g_k(t)=\prod_{j=0}^{k-2}(t-j)^{(k-1-j)(r-j-1)}.
\]
Dividing out these explicit powers yields \(P_1=1,\ P_2=r\) and
\[
\begin{split}
P_{k+1}(t)P_{k-1}(t-1)={}&
p_k(t)\,[P_k(t)P_k'(t-1)-P_k'(t)P_k(t-1)]\\
&+P_k(t)P_k(t-1)\sum_{j=0}^{k-1}(r+k-1-2j)
       \prod_{\substack{0\le \ell<k\\\ell\ne j}}(t-\ell).
\end{split}
\]
Indeed \(t^r g_k(t)g_k(t-1)/(g_{k-1}(t-1)g_{k+1}(t))=p_k(t)\) by comparing the powers of each \(t-j\). The rational coefficient from logarithmic differentiation of the factors is \(rk/t+(\log g_k)'(t-1)-(\log g_k)'(t)\), whose coefficient of \(1/(t-j)\) is \(r+k-1-2j\).

## Exact positivity certificate

The [recurrence verifier](check-wronskian-recurrence.py) uses integer polynomials in \(x=t-k\) and \(A=r-1\). At each step it checks that division by the previous polynomial at \(t-1\) is exact. Through order thirteen, it also checks that the constant coefficient and all nonzero coefficients are positive. The [certificate output](wronskian-recurrence.txt) lists order, bidegree, coefficient count, and minimum nonzero coefficient. A second computation used the previous direct determinant code and compared every coefficient through order ten after restoring the removed factors. All comparisons agreed.

The exact calculations and recurrence prove \(W_k(t)>0\) throughout \(t\ge k\), \(r\ge1\), for the certified orders. The zero-count argument for consecutive columns and Fekete's gap argument for arbitrary columns transfer these Wronskian signs to every separated minor, as in the [earlier certificate](WRONSKIAN-CERTIFICATE.md). 

## Order fourteen exposes a limit of the continuous method

The order-fourteen polynomial has 127 negative coefficients at \(t=14+x\). Exact evaluation, clearing \(100^{91}\) from the denominator, gives \(P_{14}(14,101/100)<0\). The factors in \(g_{14}(14)\) are positive, so this is a genuine negative Wronskian. A sufficiently close strictly increasing tuple of real row coordinates near \(14\) therefore has negative evaluation determinant with columns \(0,\ldots,13\), by the coalescing-point expansion. The row indices in the source question are integers.

At \(t=15+x\) every nonzero coefficient and the constant coefficient are positive. Hence the size-fourteen result holds whenever the smallest row exceeds the largest column by at least two. For general separation at this size, only the contiguous minor on rows \(14,\ldots,27\) and columns \(0,\ldots,13\) remains to be controlled across the full exponent interval from one to two. Indeed, positive solid minors of all sizes up to fourteen imply positivity of all minors through that size in a separated rectangle, by applying Fekete's gap lemma once in each orientation at each order. The lower orders are covered already. The other solid size-fourteen minors reduce by positive scaling to contiguous columns starting at zero and rows shifted by at least fifteen. This gives a finite-dimension target for the next test.

## Why the reduced Wronskian is a polynomial in every order

The derivative recurrence in the previous checkpoint shows that the polynomial matrix obtained by removing the constant column and scaling column \(j>0\) by \(p_j^{k-1-r}\) has entries \(p_j^{k-1-m}Q_{m,j}\) in derivative row \(m\). Let its determinant be \(C_k\). For a fixed \(s\in\{0,\ldots,k-2\}\), put \(u=t-s\), \(n=k-1-s\). The \(n\) columns with \(j>s\) have the factor \(u\) in their underlying \(p_j\). In a formal expansion at \(u=0\), write \(f_j=u^r h_j(u)\) for those columns. The series \(h_j\) can be defined using binomial series for the unit factors, with a common choice of their scalar normalizations. Normalizing scalars have no effect on vanishing orders. A derivative of order \(m\), followed by the column scaling, gives a factor \(u^{k-1-m}\) times a unit depending only on the column and a series with coefficients \(h_{j,d}(r+d)_{\underline m}\).

Expand \(C_k\) along these \(n\) columns. For any choice of their \(n\) rows \(m_i\), first pull out \(u^{\sum_i(k-1-m_i)}\) and the column units. In the remaining determinant expansion, terms with two equal chosen degrees \(d\) vanish because their column vectors \(((r+d)_{\underline{m_i}})_i\) are equal. The surviving degrees therefore sum to at least \(n(n-1)/2\). The smallest possible \(\sum_i(k-1-m_i)\) is also \(n(n-1)/2\), giving divisibility of \(C_k\) by \((t-s)^{n(n-1)}\). These factors for distinct \(s\) are relatively prime over the rational function field in \(r\). Their product is monic, so the divisibility also holds over \(\mathbb Z[r]\) by ordinary long division. The quotient is exactly \(P_k\), as one sees by restoring the column scalings and comparing powers with \(g_k\). Each determinant term before division has degree at most \((k-2)k(k-1)/2\) in \(t\). After division the degree bound is \(\binom{k}{3}\).

## Two coefficient formulas valid in every order

At \(r=1\), the functions \(p_j\) are monic of distinct consecutive degrees. Their Wronskian is \(\prod_{j=0}^{k-1}j!\) by triangular change of basis from monomials. Hence
\[
 P_k(t,1)=\Big(\prod_{j=0}^{k-1}j!\Big)
          \prod_{s=0}^{k-2}(t-s)^{s(k-1-s)}.
\]
The constant coefficient in \(A=r-1\) therefore has nonnegative coefficients in \(x=t-k\), with a positive constant in \(x\).

For the highest coefficient in \(A\), write \(L_j=p_j'/p_j\). The leading term in \(r\) of \(f_j^{(m)}/f_j\) is \(r^m L_j^m\), by induction on \(m\). The degree of \(P_k\) in \(A\) is \(S=k(k-1)/2\), and its leading coefficient is the same as for \(r\). The coefficient determinant is the Vandermonde on \(L_0,\ldots,L_{k-1}\). Since \(L_j-L_i=\sum_{s=i}^{j-1}1/(t-s)\), multiplying the denominators of these differences gives each \(t-s\) to power \((s+1)(k-1-s)\). This is exactly its power in \(\prod_b f_b/g_k\). Thus
\[
 [A^S]P_k(t,1+A)=
 \prod_{0\le i<j<k}
 \left(\sum_{s=i}^{j-1}\prod_{\substack{i\le \ell<j\\\ell\ne s}}(t-\ell)\right).
\]
This is also coefficientwise nonnegative after \(t=k+x\), with positive constant. The intermediate powers of \(A\) remain to be controlled in general.

## Separated minors through order 120 at sixteen exponents

Row and column factorial scaling reduces the Pascal minor on rows \(s,\ldots,s+k-1\) and columns \(0,\ldots,k-1\) to \(D_k(s)=\det(c_{s+i-j})_{i,j=0}^{k-1}\), with \(c_n=(n!)^{-r}\). Here \(s\ge k\) gives separation. Desnanot–Jacobi gives
\[
D_{k+1}(s)D_{k-1}(s)=D_k(s)^2-D_k(s-1)D_k(s+1),\qquad D_0(s)=1.
\]
The [ball-arithmetic scan](scan-separated-corner.py) used this identity and divided only by balls excluding zero, so all reported signs enclose the exact determinants. It checked 7,616 determinants for \(2\le k\le120\), \(s\in\{k,k+1,k+2,k+3\}\), and \(r\in\{1.001,1.01,1.02,1.05,1.1,1.2,1.3,1.4,1.5,1.6,1.7,1.8,1.9,1.95,1.99,1.999\}\) interpreted as rationals. Every enclosure is strictly positive. These are fixed exponent checks. [Scan output](separated-corner.txt)

To reproduce, install python-flint 0.9.0 and run the two Python scripts with their default arguments.
