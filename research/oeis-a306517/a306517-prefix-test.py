"""Check four-step growth on the explicit periodic family named in A306517."""

def reverse_add(word):
    return format(int(word, 2) + int(word[::-1], 2), 'b')


def family(repetitions, rounds):
    core = '1010010' * repetitions + '101'
    return '10' + '1' * rounds + core + '0' * (rounds + 2)


checks = 0
for repetitions in range(41):
    for rounds in range(65):
        word = family(repetitions, rounds)
        for _ in range(4):
            assert word != word[::-1], (repetitions, rounds, word)
            word = reverse_add(word)
        assert word == family(repetitions, rounds + 1), (repetitions, rounds)
        checks += 1
print(f'{checks} four-step returns and {4 * checks} non-palindromic states checked.')
