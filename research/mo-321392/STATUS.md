## Update — 30 November 2026, 13:55 Israel

COMPLETE DIRECT LEAN DISPROOF: proofs/mo-321392.lean compiles against the
faithful universal biconditional in statements/mo-321392.lean. OMA.disproof
uses only propext, Classical.choice, Quot.sound. It includes degree2,
coprime coefficients, nonirreducibility, exact fixed divisor2 and the finite
set {-3,1,2} of prime-producing arguments. No source main axiom is used.
See full-check.log and full-verdict.json. The arithmetic Core.lean is historical
support; the assembled proof is now complete.

IMPORTANT ELIGIBILITY CORRECTION: this ID appeared in data/sources/stackexchange.json,
a source archive, but is NOT a registered Left to Solve problem. The unmodified
checker rejects both files before compilation: statement ID not waiting for
formalization; proof unknown problem/step. Fresh upstream extra2 (22648 rows)
and extra3 (35608 rows) also contain no exact ID. extra.json has no match.
This is NOT a fourth official-checker success and must not be counted as credit.
We did not alter the catalog/checker to manufacture acceptance. No upstream
PR or informal issue was posted. No external publication/novelty claim.

Research is preserved; defer platform submission unless the problem is registered
through an authorized official route. Next target MUST be selected from actual
catalog/extra rows and pass catalog eligibility before mathematical investment,
then full source/prior-work/PR checks. Do not select from source archive alone.
Current join.txt URL returned403; read current upstream lib/join.ts instead.
Statement human review/merge still precedes proof submission. Use Mathlib's
Primitive definition if preparing a future submission, proving equivalence with
the explicit common-divisor predicate used here.
Laguerre statement119041 remains other contributor's open/unmerged PR, unchanged.
Counts:3 complete official-checker successes;1 additional complete direct-Lean
source disproof outside catalog;0/6 credited solves.

---

# MO-321392 — 30 November 2026, 12:40 Israel

Owner Asaf Steier/asafsgit; research and Lean assistance OpenAI Codex (GPT-6).
Source: https://mathoverflow.net/questions/321392

## Concrete disproof argument

Take f(X)=X(3X+7)=3X²+7X in Z[X]. It is primitive since gcd(3,7)=1,
has degree2, and is reducible as a product of two degree-one nonunits.
Every integer value is even: modulo2, x(3x+7)=x(x+1)=0.
Moreover f(1)=10 and f(2)=26, so every common divisor divides
2*26-5*10=2. Thus its greatest positive fixed divisor is exactly2.
The normalized integer-valued polynomial f/2 takes values
3 at -3, 5 at 1, and 13 at 2. These are three DISTINCT positive primes
at three distinct integral arguments, exceeding degree2.
Thus the prime-count condition in the source does not imply irreducibility.
This example works whether the count means distinct arguments or distinct
prime values, so the wording ambiguity does not affect this disproof.
Negative integral arguments are explicitly allowed by the source.

## Verification and remaining work

Core.lean compiles against pinned formal-conjectures9097e2f90e66d2f6244209cb1c07f7120d17ec53,
Lean4.33.1. It proves universal divisibility by2, maximality among fixed
divisors, the three evaluations and primality. All four axiom audits use
only propext, Classical.choice, Quot.sound (some use fewer).
This is NOT yet a complete Lean source disproof or official tools/check.sh success.
Remaining: formal polynomial primitive/degree/nonirreducibility facts; faithful
universal source statement and finite prime-count predicate; instantiate the
counterexample and run the unmodified checker. Do not replace the original
biconditional with just the witness arithmetic.

NEXT RUN PRIORITY: complete these polynomial bridges and the source statement,
recheck duplicates and current submission rules, then prepare statement-only PR.
Do not wait for a new target or keep screening while this concrete route is open.
Wait for statement review/merge before dependent proof submission. Preserve the
full proof in the fork. Do not post an informal issue as a substitute.

## Prior-work checks

Fresh exact mo-321392 all-state PR search and issue search both returned0.
StackExchange API returned0 answers; all two comments were read. They concern
Bunyakovsky and fixed divisors, not this reducible-direction counterexample.
Two search engines searched the exact title/ID and example. No matching earlier
counterexample located, but this is NOT verified novelty or acceptance.
Primary source was fetched using official StackExchange API after ordinary web
open returned internal errors; search-engine cached source independently agreed.
No access restriction bypass was used.

Earlier example x(x+3)/2 yielded repeated primes at negative arguments; replaced
by the stronger x(3x+7)/2 example with three distinct prime values. Only the latter
is retained in Core.lean. This is our independently derived research, not another
contributor's PR. No submission or credit this run; project remains3 complete
local official-checker successes and0/6 verified credit.
