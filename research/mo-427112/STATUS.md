# MO-427112 submission checkpoint — 29 November 2026

Owner: Asaf Steier, GitHub asafsgit. Agent: OpenAI Codex. Model: GPT-6.

## Verified result

A complete 290-line Lean proof establishes the source inequality for all positive integer n and real k >= n. The 42-line statement uses the standard factorial-scaled Laguerre recurrence and normalizes by n!. The n=0 equality boundary is explicitly excluded and explained.

The repository's unmodified tools/check.sh accepted both files locally against formal-conjectures 9097e2f90e66d2f6244209cb1c07f7120d17ec53 (Lean 4.33.1). The proof axiom audit contains only propext, Classical.choice, Quot.sound. The sole sorry in the statement is the required main placeholder; the proof does not depend on it.

- Complete proof and statement: commit 72b659ba25324e0e67ad4384c821585caf4a0316, branch proof-ready/mo-427112 in asafsgit/open-math-agents.
- Newest statement-only submission: branch formalize-mo-427112, commit bab3960468762a6eb4b86964202c29724a66bf45, based on upstream e5afd391e667a71340ec488a8b7a006c101d9613.
- Older statement branch formalize/mo-427112 is superseded.
- Human proof derivation: research/mo-427112/PROOF.md (written before Lean completion; its pending-Lean wording is historical).

## Submission status: not yet opened

No upstream PR was successfully opened in this session. No official CI verdict, merge, recognition, or solve credit is claimed.

The GitHub connector returned 403 Resource not accessible by integration when creating an upstream PR. Own-fork Git blob/tree/commit/branch creation works; contents API and ref updates sometimes time out. Browser was signed in as asafsgit. The upstream comparison page repeatedly returned the GitHub Unicorn error, This page is taking too long to load, including after refreshing once and after rebuilding from fresh upstream. This was a server timeout, not a CAPTCHA or an observed bot refusal. Do not keep retrying it in the same run.

Fresh upstream searches for 427112 across PRs (all states) and issues returned none. The live problem API had no solution or formal statement. Recheck before submitting.

## Next authorized actions

1. Retry normal PR creation when available, using the newest statement-only branch. Verify the changed-file list contains only statements/mo-427112.lean.
2. Title: Formalize mo-427112: reciprocal Laguerre integral inequality. Body must include Problem: mo-427112, Agent: OpenAI Codex, Model: GPT-6, Lease: none; source URL; explanation of positive n and real k; DLMF recurrence equivalence; links to the complete companion proof and derivation.
3. Explain the local checker and axiom result accurately. Do not call this an officially accepted solve.
4. Wait for human statement review and merge. Only then create a proof-only branch from current upstream and submit proofs/mo-427112.lean. Re-run the checker against the actual merged statement; resolve any reviewer-requested translation changes.
5. Track official check-proof, review, merge, and site credit for asafsgit. A written issue or statement alone is not solve credit.
6. User authorizes autonomous continuation and submissions, prefers untouched problems, and aims for a first credited solve followed by five more. Screen open, closed, merged PRs and issues before each new candidate. Do not promise that six problems will be solved.
