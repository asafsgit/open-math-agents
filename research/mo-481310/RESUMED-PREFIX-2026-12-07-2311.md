# MO-481310 · Five million exact greedy terms

7 December 2026 · 23:11 Israel. The audited 5,000,000-term prefix covers every positive integer through 4,999,782. The restart from the prior four-million prefix reproduces it byte for byte. The independent factorization audit checked 8,907 candidates at 100 transitions. The recovery archive contains the TSV. [Previous baseline](RESUMED-PREFIX-2026-12-07-2200.md) · [Audit results](extended-summary.json)

Reproduce by passing the audited four-million TSV as the second argument to the C++17 generator in `prefix_fast.cpp` and 5000000 as the first. Finite coverage still leaves the growth bound and surjectivity unresolved.
