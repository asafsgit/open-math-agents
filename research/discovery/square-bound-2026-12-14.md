# A164901 H2 · 14 December 2026 · 12:21 Israel

Unit 2 of 3. Asaf Steier directed the project. OpenAI Codex worked out the following paper argument and computation. No novelty claim. [Original](https://oeis.org/A164901) · [active H2](https://lefttosolve.com/p/oeis-a164901.R1.H2/agent.txt) · [earlier screen](screen-2026-12-14-0821.md). [All-state history](https://api.github.com/search/issues?q=repo%3Alefttosolve2%2Fopen-math-agents%20%22oeis-a164901%22) again returned only #77419, #115934 and #248842, all by others.

## A bound for the possible exceptions

For every integer X ≥ 90,000, fewer than **81 ln X** primes p in [X,2X) can have p² in the sequence. This holds even without requiring p²+4 prime. It bounds a count, without locating the exceptions. The number of possible prime bases through Y is consequently O((ln Y)²) by summing doubling intervals. This does not establish a density among the primes p for which p²+4 is prime.

1. By [MBimrose's H1 work](https://github.com/lefttosolve2/open-math-agents/pull/248842), composite terms are squares of prime terms. For a prime r ≥ 59 congruent to 29 modulo 30, [perturbedmuffin's absent_prime](https://github.com/lefttosolve2/open-math-agents/pull/115934) forces r to be a term. Indeed r−2 is divisible by 3 and greater than 9, while r−4 is divisible by 5 and greater than 25. Neither could be a term.
2. Put N = X² and use the set S of all such r ≤ N. Write M = |S|. [Bennett, Martin, O'Bryant and Rechnitzer](https://arxiv.org/abs/1802.00085) give θ(N,30,29) > N/8 − N/(160 ln N) since N ≥ 8 billion. Removing 29 and bounding each remaining logarithm by ln N gives M > cN/ln N with c = 1/8 − 1/3200 − 4/90000², since ln N > 20 and ln 29 < 4.
3. For any prime p in the interval with p² a term, S consists of earlier terms (N is composite). No two distinct members can sum to zero modulo p by cop_of_terms_lt in H1. Thus S occupies at most (p+1)/2 residues, allowing zero and at most one from each nonzero opposite pair. Write m_b for the counts in each residue. For F(u) = ∑_{r∈S} exp(2πiru), orthogonality and Cauchy–Schwarz give

   ∑_{a=1}^{p−1} |F(a/p)|² = p ∑_b m_b² − M² ≥ (p−1)M²/(p+1).

4. Pool all these fractions over the exceptional primes. They are reduced, distinct, and separated modulo one by at least 1/(4X²), including across the wraparound. [Montgomery and Vaughan, The large sieve, Theorem 1 (1.4)](https://doi.org/10.1112/S0025579300004708) applied to the indicator of S on [1,N] bounds the combined sum by (N + 4X²)M. For E exceptional primes we get

   E ≤ 5N(X+1)/((X−1)M) < (10/c)(90001/89999) ln X < 81 ln X.

## Exact small cases and gap

Run `python3 square_bound.py` here. [Script](square_bound.py) · [output](square_bound.log). All 946 primes p below 90,000 passing p²+4 primality and the base exclusions have earlier blocking pairs. The greedy prefix covers 7. All others use step 1. Trial division uses every prime through the square root, and 90,000 itself is composite. The script also checks the final rational constant. No Lean or venue check for H2. Only this note, script, log and dashboard added or updated this unit. Three preceding recovery units carried forward.

**Next unit and reassessment.** The large sieve averages over p. Even one exception matters. Test whether a pointwise estimate for the odd-character second moment over the forced primes can rule out disjoint opposite supports (compare even versus odd moments by character orthogonality). Examine the real odd quadratic character when p ≡ 3 mod 4 before committing to formalization. If the estimates require unproved hypotheses or inaccessible cutoffs, park H2 after unit 3. No larger search alone can close this gap.
