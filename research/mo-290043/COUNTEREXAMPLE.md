# Counterexamples to MO-290043

1 December 2026. Asaf Steier directed the research. Codex found the example, derived the general identity, and ran the exact arithmetic check. [Original MathOverflow question](https://mathoverflow.net/questions/290043).

The question asks for a strict inequality between two sums of principal minors, under a one-unit increase in nullity when the last vertex is deleted. Label the four-vertex path in the order $1,2,4,3$ along the path. Its adjacency matrix and the matrix obtained by deleting the last row and column are

$$
A=\begin{pmatrix}0&1&0&0\\1&0&0&1\\0&0&0&1\\0&1&1&0\end{pmatrix},
\qquad
B=\begin{pmatrix}0&1&0\\1&0&0\\0&0&0\end{pmatrix}.
$$

The determinant of $A$ is $1$. The only nonzero term in the permutation expansion corresponds to the two transpositions of the unique perfect matching. Thus $\eta(A)=0$. The leading $2\times2$ block of $B$ is nonsingular and the final row is zero, so $\eta(B)=1$. The sum $S_1$ is the determinant of $A$, hence $1$. The only nonzero principal minor of order two in $B$ is the leading block's determinant, $-1$, so $S_2=-1$. Therefore $S_1=-S_2$. This refutes the asserted inequality using a connected graph and positive-order minors.

Every even path $P_{2k}$ for $k\ge2$ gives the same counterexample after relabeling its penultimate vertex as the last. Expansion along the first row and then the first column of the resulting minor gives the path determinant recurrence $D_j=-D_{j-2}$, where $D_0=1$. The full path has determinant $(-1)^k$. Removing the penultimate vertex leaves $P_{2k-2}$ and one isolated vertex. The rank is $2k-2$ and the only nonzero principal minor of that size is the determinant of $P_{2k-2}$, equal to $(-1)^{k-1}$.

Let $A=\begin{pmatrix} B&c\\ c^{\mathsf T}&0 \end{pmatrix}$ be real symmetric and have rank two more than $B$. Write $u$ for the orthogonal projection of $c$ onto $\ker B$. Then

$$
S_1=-\lVert u\rVert^2 S_2.
$$

Indeed, $u\neq0$, since otherwise the range of $A$ would lie in $\operatorname{im}B$ plus the last coordinate. In an orthonormal basis of $\operatorname{im}B$, followed by $u/\lVert u\rVert$ and the last coordinate, the restriction to the orthogonal complement of the remaining zero directions is $\begin{pmatrix}D&0&w\\0&0&\lVert u\rVert\\w^{\mathsf T}&\lVert u\rVert&0\end{pmatrix}$, with $D$ the invertible restriction of $B$. Expanding along the middle row and then the middle column of the minor gives determinant $-\lVert u\rVert^2\det D$. The sum of principal minors at the rank of a real symmetric matrix is the product of its nonzero eigenvalues, by the characteristic polynomial coefficient formula. This proves the identity. In the path example, the isolated coordinate of $B$ is the projection direction and has coefficient $1$.

The [Python check](check-minors.py) independently computes rational ranks and the required principal minors for even orders 4 through 20. The source shows no answers or comments and the 1 December upstream GitHub search across issues and all PR states returned zero hits for 290043. This is a mathematical disproof of the MathOverflow claim. A venue listing, Lean check and public attribution remain unverified.
