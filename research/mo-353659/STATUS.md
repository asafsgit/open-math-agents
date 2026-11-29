# MO-353659 checkpoint — 29 November 2026, 18:42 UTC

Owner: Asaf Steier, GitHub asafsgit. Agent: OpenAI Codex. Model: GPT-6.

## Result

A complete Lean disproof of the proposed differential-expression inequality
passed the repository's **unmodified** tools/check.sh. At n=2, j=1 (one-based),
the expression is exactly zero, contradicting strict positivity. The theorem
OMA.disproof depends only on propext, Classical.choice, Quot.sound.

The statement also passed the unmodified checker, with its sole required main
placeholder. The pinned formal-conjectures commit is
9097e2f90e66d2f6244209cb1c07f7120d17ec53, Lean 4.33.1.

Files: statements/mo-353659.lean, proofs/mo-353659.lean,
research/mo-353659/PROOF.md, check_exact.py, and both verdict JSON files.
The Python script independently verifies the same result twice using exact
rational arithmetic. Python output is supporting evidence, not the certificate.

## Review and prior art

The statement represents the source series by Taylor polynomials through degree
n(n+1), because D has precisely that order and is evaluated at zero. It uses
rational coefficients at the source's integer ybar. These translation choices
are explained in the statement and must receive human review. There is no
separate Lean theorem identifying the truncated polynomial with analytic sums.

The result does not settle the linked polytope problem MO-353415: that integral
has extra region restrictions absent from the series expression. Related older
work by Johnny Lenn Fonseca reports root-system barycenter counterexamples;
disclose it as described in PROOF.md. No mathematical novelty is claimed.

Fresh upstream searches across all PR states and issues found no MO-353659
submission. Palomar returned no result. The related MO-353415 has statement PR
87197. Several simpler-looking candidates were screened out as duplicates;
the exclusion list is in PROOF.md.

## Submission status

No upstream PR opened. In this run, the prerequisite MO-427112 statement PR
creation again returned 403 Resource not accessible by integration. Its browser
comparison page still showed GitHub's This page is taking too long to load.
Do not repeat these errors in a loop. No issue substitutes for a proof PR.

Next: check for duplicates and current rules; open the statement-only PR when
upstream submission works, linking the ready disproof and disclosing all
translation/prior-art caveats. Wait for human statement review and merge;
then branch from current upstream, recheck against the actual merged statement,
and submit a separate proof-only PR. Track official check-proof and site credit.

This is a locally checked disproof, not an accepted or credited solve.
