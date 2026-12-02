# All separated Pascal minors through order 10

2 December 2026. Asaf Steier directed the research. Codex developed the Wronskian argument and the exact polynomial check. [MathOverflow 515594](https://mathoverflow.net/questions/515594) · [Prior research and upstream scope](STRICT-POSITIVITY.md).

## Result

Let \(r\ge 1\), \(1\le k\le 10\), and choose nonnegative integer column and row lists with \(b_1<\cdots<b_k<a_1<\cdots<a_k\). Then

\[
\det\left(\binom{a_i}{b_j}^{\,r}\right)_{i,j=1}^k>0.
\]

The proof uses exact integer coefficients at ten fixed Wronskian orders. It applies to arbitrary separated row and column indices. The unrestricted-order source question for \(1<r<2\) is still open here. This is a mathematical argument backed by an exact arithmetic certificate. It has no Lean or venue verification.

## Consecutive columns and arbitrary rows

For \(b\ge 0\) write \(p_b(t)=\prod_{\ell=0}^{b-1}(t-\ell)\) and \(f_b(t)=p_b(t)^r\), including \(p_0=f_0=1\). With columns \(c,\ldots,c+k-1\), use
\[
p_{c+j}(t)=p_c(t)\,p_j(t-c).
\]
The factors \(p_c(t)^r\) in the rows and \(((c+j)!)^{-r}\) in the columns are positive on the separated domain. It suffices to prove \(\det(f_j(t_i))_{i,j=0}^{k-1}>0\) for \(k\le t_0<\cdots<t_{k-1}\).

For each \(2\le q\le 10\) take the Wronskian \(W_q=\det(f_j^{(m)}(t))_{m,j=0}^{q-1}\). Its first column is \((1,0,\ldots,0)^{\mathsf T}\). For \(b>0\), let
\[
Q_{0,b}=1,\qquad Q_{m+1,b}=p_b Q_{m,b}'+(r-m)p_b'Q_{m,b}.
\]
Induction using the product rule gives \(f_b^{(m)}=p_b^{r-m}Q_{m,b}\). Divide the remaining column \(b\) by the positive number \(p_b^{r-q+1}\). The resulting determinant has polynomial entries \(p_b^{q-1-m}Q_{m,b}\) for \(1\le m,b<q\).

Now set \(t=q+x\), \(r=1+A\). The [certificate script](check-wronskians.py) computes that polynomial in \(\mathbb Z[x,A]\) by fraction-free Gaussian elimination with exact divisions. The [output](wronskian-certificate.txt) gives its degrees in \(x,A\), its number of nonzero coefficients and its smallest nonzero coefficient. In every tested order all nonzero coefficients and the constant term are positive. Thus \(W_q(t)>0\) for every \(t\ge q\) and every \(r\ge1\). The order-one Wronskian equals one. A separate check with SymPy applied Leibniz's rule directly to the linear factors and expanded the determinant as a signed sum for small orders.

Here is the evaluation step. If the Wronskians of all prefixes of a family \(g_0,\ldots,g_{k-1}\) are positive on an interval, any nonzero linear combination has at most \(k-1\) distinct zeros there. Divide by \(g_0>0\) and differentiate. The prefixes of the derivative family \((g_1/g_0)',\ldots,(g_{k-1}/g_0)'\) have Wronskians \(W(g_0,\ldots,g_j)/g_0^{j+1}>0\). This follows by applying the derivative product rule in every row to factor the common function \(g_0\) from all Wronskian columns, then expanding the constant column. Induction and Rolle's theorem bound the zeros of the original combination. A combination involving only \(g_0\) has no zeros. Thus the evaluation determinant is nonzero. Its sign is constant on the connected region of ordered points, and Taylor expansion at a coalescing tuple \(t_i=t+i\epsilon\) shows that its leading term is the positive Wronskian times \(\Delta(t_0,\ldots,t_{k-1})/\prod_{m=0}^{k-1}m!\). Continuity and the zero-count argument on \([k,\infty)\) also give the strict sign when its smallest point is \(k\). This proves the claim for consecutive columns. See also [Gasull, Geyer and Mañosas, Lemma 2.3](https://ddd.uab.cat/pub/artpub/2020/228117/GasGeyMan2019.pdf).

## Passing to arbitrary separated columns

Fix the chosen rows and form a matrix on all columns between the smallest and largest chosen column. Every row exceeds the largest column. Induct on the order \(k\). The case \(k=1\) is immediate. Fix any \(k\) rows and transpose that matrix. For these columns in the transposed matrix, every maximal determinant on consecutive rows is positive by the consecutive-column result. Every minor using its first \(k-1\) columns is positive by the order-\((k-1)\) induction. Fekete's lemma now gives positivity of every maximal determinant, including the chosen one. See [Pinkus, Totally Positive Matrices, Lemma 2.1](https://doi.org/10.1017/CBO9780511691713).

For completeness, the gap argument for that lemma is short. If a chosen \(k\)-tuple has a missing row between its extremes, insert such a row to form an ordered \((k+1)\)-tuple. Let \(D_i\) be the maximal minor after omitting its row at position \(i\), and let \(B_{ij}\) be the minor in the first \(k-1\) columns after omitting positions \(i,j\). For ordered positions \(a<b<c\), the identity
\[
 B_{bc}D_a-B_{ac}D_b+B_{ab}D_c=0
\]
holds. To see it, expand the three \(D\)'s along the last column. The resulting coefficient identities are the two-column Plücker relations for the signed \((k-1)\)-minors of the first \(k-1\) columns, with each omitted pair multiplied by its complementary sign. Take \(a,c\) to be the extreme positions and \(b\) the inserted position. Then \(D_a,D_c\) both have smaller gaps between extremes, so are positive by induction on the width. The \(B\)'s are positive by hypothesis, giving \(D_b>0\). This justifies the extension without restricting the column gaps.

## Reproduce

Run `python -m pip install python-flint==0.9.0` in a suitable Python environment, then `python check-wronskians.py --max-order 10`. The certificate calculation checks a finite list of exact polynomials, while the interval and separation arguments above are what give the infinite family. The route to arbitrary order would be a proof of the positive Wronskian numerator property for variable order or another argument controlling higher-order separated minors.
