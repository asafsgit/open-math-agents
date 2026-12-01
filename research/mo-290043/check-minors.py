"""Verify the counterexamples to MathOverflow 290043 over the rationals."""
from fractions import Fraction
from itertools import combinations


def eliminate(matrix):
    """Return rank and the determinant for a square matrix."""
    rows = [[Fraction(x) for x in row] for row in matrix]
    rank = 0
    det = Fraction(1)
    for col in range(len(rows)):
        pivot = next((i for i in range(rank, len(rows)) if rows[i][col]), None)
        if pivot is None:
            continue
        if pivot != rank:
            rows[rank], rows[pivot] = rows[pivot], rows[rank]
            det = -det
        value = rows[rank][col]
        det *= value
        for i in range(rank + 1, len(rows)):
            scale = rows[i][col] / value
            for j in range(col, len(rows)):
                rows[i][j] -= scale * rows[rank][j]
        rank += 1
    return rank, det if rank == len(rows) else Fraction(0)


def path_relabelled(order):
    # Put the penultimate vertex last, so deleting the last row and column
    # removes that vertex exactly as required by the source.
    vertex_order = list(range(order - 2)) + [order - 1, order - 2]
    return [[int(abs(u - v) == 1) for v in vertex_order] for u in vertex_order]


def sum_principal_minors(matrix, size):
    return sum(eliminate([[matrix[i][j] for j in vertices] for i in vertices])[1]
               for vertices in combinations(range(len(matrix)), size))


def main():
    for n in range(4, 22, 2):
        matrix = path_relabelled(n)
        deleted = [row[:-1] for row in matrix[:-1]]
        rank, _ = eliminate(matrix)
        rank_deleted, _ = eliminate(deleted)
        nullity = n - rank
        nullity_deleted = n - 1 - rank_deleted
        first = sum_principal_minors(matrix, n - nullity)
        second = sum_principal_minors(deleted, n - nullity - 2)
        assert (nullity, nullity_deleted) == (0, 1)
        assert first == (-1) ** (n // 2)
        assert second == -first
        print(f"n={n:2}: nullities {nullity}, {nullity_deleted}; sums {first}, {second}")


if __name__ == "__main__":
    main()
