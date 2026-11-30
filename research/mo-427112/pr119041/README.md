# Local compatibility check for the pending Laguerre statement

[Statement PR #119041](https://github.com/lefttosolve2/open-math-agents/pull/119041) by SudharsanAnimations is open. Its statement is preserved byte for byte at git blob 722475ec79f2d4754da5162e602121338d244f6f, head c3920004b4a587e674a50a6342d4191f22d99e2a. The [open proof PR #145681](https://github.com/lefttosolve2/open-math-agents/pull/145681) belongs to xor2k. We did not open either PR.

Our [original checked proof](https://github.com/asafsgit/open-math-agents/blob/72b659ba25324e0e67ad4384c821585caf4a0316/proofs/mo-427112.lean) treats real k ≥ n and positive n. At n = 0 the expression equals one. Starting with Q₀ = 1 and Q₁ = X+1, the ordinary factorial-scaled Laguerre recurrence is Qₙ₊₂ = (X+2n+3)Qₙ₊₁ − (n+1)²Qₙ. Our coefficient identity shows Qₙ(r)/n! equals the factorial sum in the proposed statement. Specializing to integer k ≥ n and using Γ(j+1) = j! gives exactly the proposed inequality. This work adapts our original proof.

- [Adapted proof](mo-427112.lean), [proposed statement](proposed-statement.lean), [coefficient identity](../CoeffBridge.lean)
- Run `python research/mo-427112/pr119041/check-preview.py` from the repository root after setting up its pinned Lean checkout. The script verifies the statement blob and combines the declarations and proof using their required Mathlib modules. It prints the axiom audit of OMA.solution. [Direct Lean output](direct-lean.log)
- The placeholder warning is from the imported proposal's main statement. The audit of our solution lists only propext, Classical.choice and Quot.sound. The exact-import tools/check.sh attempt needed a build of the complete Mathlib umbrella, absent from the local cache. That build was interrupted without a verdict. The adapted revision has a direct kernel check only. The original revision has the earlier unmodified checker verdict.

Recheck against fresh upstream and consider submission only if the statement merges and no standing or accepted equivalent proof makes it a duplicate.
