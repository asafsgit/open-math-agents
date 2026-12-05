# MO-463658 · Kernel verification of generated witnesses

5 December 2026 Israel. Asaf Steier directed the research. Codex developed and checked the proof tooling.

Lean checked a faster way to elaborate some of the numerical witnesses for the 13×37 certificate. Each generated equality already supplies its expected right-hand side. The tactic constructs the ordinary reflexivity proof on that side and the Lean kernel validates the whole declaration. It can be used on already elaborated equality goals. The [negative control](kernel-rfl-audit.log) confirms the kernel rejects an intentionally false equality.

The same real cell-19 batch, LLRLLLL, passed with ordinary reflexivity and with the new tactic. Both passed the axiom audit with propext and Quot.sound and yielded the same source and summary statements. These are individual measurements from this proof environment.

| Check on LLRLLLL | User CPU | Elapsed | Reported tactic time | Reported type-checking time |
| --- | ---: | ---: | ---: | ---: |
| [Original](profile-leaf.log) | 37.215 s | 39.503 s | 17.2 s | 15.3 s |
| [New tactic for the 16 input witnesses](kernel-rfl-profile.log) | 23.508 s | 31.252 s | 3.96 s | 14.9 s |
| [New tactic for all 47 witnesses](kernel-rfl-all-profile.log) | 21.104 s | 36.994 s | 46.8 ms | 23.3 s |

The input-only configuration cut user CPU by about 37% on this sample. It had the shortest elapsed time of the measured configurations. These measurements apply to this sample. The complete proof and the venue checker remain pending.

Build KernelRfl in the existing Lean 4.33.1 environment with the same module options as the generated proof modules. Run the positive control separately. Copy the negative fixture to a temporary .lean file and expect a kernel declaration type mismatch. The transition driver accepts --kernel-rfl inputs after the tactic module is built. Keep the certificate source folders and module inputs from the [01:01 snapshot](../checkpoint-2026-12-05-0101.zip). Rebuild the full local source using the preceding checkpoints and keep kernel and axiom checks enabled.

## Cell-19 verification

Lean verified and joined the first 16 transition batches. The [joined audit](first-sixteen.log) checks their source, their exact combined tally and its 2,712 entries. Two additional batches checked with the optional tactic in the [serial driver run](fast-transitions.log). The profiling batch also passed. The full cell and the prior replay still need assembling.

An ordinary parent merge stopped before emitting a certificate. The [segmented merge](segmented-parents.log) divided the same key range into groups of at most 256 records and checked both larger parents. To reproduce it, use nineteen/band_root.py with NineteenData.txt, the literal source for the parent, an output directory, width 256 and labels LLLR then LLL. Run check_segmented_parents.py with that output directory, a work directory, the modular build directory and the previously checked modular-assembly/modular_band.py. The final source and summary modules then import the audited children and counts.

## Catalogue screen

Offset 19,180 returned 60 entries of 20,286. The [catalogue IDs](catalogue-offset-19180.txt) are preserved for later deduplication.

| Candidate | Evidence and disposition |
| --- | --- |
| [Quarter uniform Turán density](https://arxiv.org/abs/2305.11749) | Existing all-state records include open batch PR #187698, whose title claims a full solution for this ID. Inspect that proof before any investment. |
| [Generalized majority edge-colorings](https://arxiv.org/abs/2309.16624) | Prior open statement and reduction records include #163356 and #114998. The source concerns arbitrary integer thresholds, so a finite check would have to yield a counterexample to settle it. |
| [Oberwolfach with a large cycle](https://arxiv.org/abs/2306.12713) | Existing upstream records include open batch #188902. The paper's construction for a prescribed long cycle provides a route to evaluate after prior-work review. |
