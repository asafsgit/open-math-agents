# MO-481310 · Restartable exact computation

7 December 2026 · 22:00 Israel. The generator rebuilt its state from 2,913,436 complete checkpoint rows and continued the same exact greedy rule. It validated the row indices, uniqueness and first-missing integer while restoring state. The new prefix has 4,000,000 terms and every integer through 3,999,666. It matches the earlier million terms exactly. Independent factorization audited 6,859 candidates at 80 transitions. [Source](prefix_fast.cpp) · [Results](extended-summary.json)

Compile prefix_fast.cpp with C++17. Supply a target count and optionally a previous three-column TSV ending on a complete row. The recovery archive contains the full audited TSV. The replay checks checkpoint consistency and the independent audit samples the greedy transitions. A finite prefix still leaves surjectivity and the required growth estimate unresolved. [Prior checked cutoff](PRIME-CUTOFF-2026-12-07-2049.md)
