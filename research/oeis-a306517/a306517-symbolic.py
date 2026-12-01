"""Exact symbolic certificate for the four-step identity on the named family."""
from sympy import expand, symbols

x, y = symbols('x y')


def fixed(word):
    return 2 ** len(word), int(word, 2), int(word[::-1], 2)


def repeat(word, scale):
    place, value, reverse = fixed(word)
    series = (scale - 1) / (place - 1)
    return scale, value * series, reverse * series


def concat(*blocks):
    scale, value, reverse = 1, 0, 0
    for next_scale, next_value, next_reverse in blocks:
        value = value * next_scale + next_value
        reverse = reverse + scale * next_reverse
        scale *= next_scale
    return scale, expand(value), expand(reverse)


states = (
    concat(fixed('10'), repeat('1', x), repeat('1010010', y), fixed('101'), repeat('0', 4*x)),
    concat(fixed('11'), repeat('0', x), repeat('0100111', y), fixed('010'), repeat('1', x), fixed('01')),
    concat(fixed('10'), repeat('1', x), repeat('1101010', y), fixed('1101'), repeat('0', 4*x)),
    concat(fixed('11'), repeat('0', x), repeat('1000101', y), fixed('1000'), repeat('1', x), fixed('01')),
)
targets = [s[1] for s in states[1:]] + [states[0][1].subs(x, 2*x)]
for step, ((_, value, reverse), target) in enumerate(zip(states, targets)):
    assert expand(value + reverse - target) == 0
    print(step, 'value:', value, 'reverse:', reverse)
