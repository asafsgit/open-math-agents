# Can Palásti's eight-point crescent be extended?

On 30 November 2026 we tested the planar nine-point case of [Erdős #217](https://www.erdosproblems.com/217). The seed comes from Figure 1 of [Burt et al.](https://arxiv.org/pdf/1509.07220), which credits Palásti. Their paper also reports a bounded triangular-lattice search. We sought two arbitrary real points extending any seven of these fixed eight points. The full registered question asks which sizes admit a configuration.

**Result.** An exact rational-arithmetic enumeration found zero valid pairs for each of the eight seven-point subsets. We also found zero valid single-point extensions of the full seed. The search covers the whole plane for those fixed seeds. Other nine-point configurations remain possible. No general obstruction, priority, or platform credit is claimed.

For each seven-point seed, its old pairwise distances already occupy at least six of the eight classes allowed at size nine. For either new point, if three or more incident edges have old lengths, three chosen old centers and their assigned squared radii determine the point uniquely by subtracting the circle equations. The centers are noncollinear. Otherwise at least five incident edges have one of at most two new lengths. Three old points then have the new point as their circumcenter. Enumerating both cases exhausts the possible positions before testing each pair for the desired multiplicities, collinear triples and concyclic quadruples.

Coordinates are stored as pairs (u,v) representing (√3 u/2,v/2). In these variables the linear systems and squared-distance tests use rational arithmetic. The eight-point positive control recovers both omitted points from the first six. Rerun from this directory with Python 3.

- [Single extension script](extend_palasti.py) and [output](extension.log)
- [Two-point extension script with positive control](replace_one.py) and [output](replacement.log)
- [Original problem history](https://www.erdosproblems.com/history/217) and [discussion](https://www.erdosproblems.com/forum/thread/217)

Next possible experiment is to generate structurally different seeds from distance-multiplicity graphs. A nine-point example alone would settle one case. The pinned catalog asks for the complete set of sizes, so a single example would need separate attribution as partial progress.
