# Bounded Erdős screen — 30 November 2026

Asaf Steier / OpenAI Codex. Six targets screened before further investment.
No Erdős target selected, no new Erdős result claimed. Ranked initially by the
plausibility of an explicit certificate or short complete argument, not by prize.

| Target | Proposed opening | What the screen found | Decision |
| --- | --- | --- | --- |
| [307, coprime 1-excluded variant](https://lefttosolve.com/p/Erdos307.erdos_307.variants.coprime_one_notMem) | A finite pair of internally coprime denominator sets would settle the exact existential variant. | [Primary certificate repository](https://github.com/duggiephresh/unit-fraction-solutions) already announces this result, with certificates and Lean proofs. [PR 4257](https://github.com/lefttosolve2/open-math-agents/pull/4257) explicitly acknowledges prior work; [status PR 1601](https://github.com/lefttosolve2/open-math-agents/pull/1601) is still open. | Exclude as prior work. We did not independently rebuild their proof, so do not upgrade their claims to our validation. Prime-only #307 is a different, unresolved target. |
| [835, Johnson coloring](https://lefttosolve.com/p/Erdos835.erdos_835) | An explicit (k+1)-coloring of J(2k,k), k>2, is a finite certificate. | Many reductions and proofs already exist, including [8085](https://github.com/lefttosolve2/open-math-agents/pull/8085), [1806](https://github.com/lefttosolve2/open-math-agents/pull/1806). Formal-conjectures now records exclusion of k=9, in addition to the older k<=8 cases. | Defer: occupied, and small-case enumeration is not a fresh opening. A future attempt needs a genuinely new construction beyond existing exclusions. |
| [1160, sum variant](https://lefttosolve.com/p/Erdos1160.erdos_1160.variants.sum) | Compare the number of groups of order below 2^m with the number at 2^m. | At least 100 search hits; extensive reduction tree. [Issue 49259](https://github.com/lefttosolve2/open-math-agents/issues/49259) describes major classification/import barriers. The target is eventual, so one numerical failure is not a disproof. | Reject for this bounded screen: no defensible short route, not untouched. The issue's claims about external libraries were not independently verified. |
| [647, divisor-function maximum](https://lefttosolve.com/p/Erdos647.erdos_647) | A single n>24 with the required prefix bound would be decisive and finitely checkable. | 34 matching PR search results. [Decanus](https://github.com/ibrahimmian36/decanus) already reports substantial kernel-certified finite exclusions; no small-search opening. | Defer. Extending finite bounds would not resolve the existential question. |
| [677, interval LCM equality](https://lefttosolve.com/p/Erdos677.erdos_677) | Search for equal LCMs of disjoint intervals of the same positive length; verify a collision exactly. | 24 matching PR search results, including [16728](https://github.com/lefttosolve2/open-math-agents/pull/16728), [36580](https://github.com/lefttosolve2/open-math-agents/pull/36580). Known unequal-length coincidences do not answer it. | Defer as occupied; no new structural reduction beyond existing work established. |
| [850, three prime-support coincidences](https://lefttosolve.com/p/Erdos850.erdos_850) | Hash triples of radicals to seek a finite positive-integer witness. | Existing [merged reduction 90587](https://github.com/lefttosolve2/open-math-agents/pull/90587) and supporting PRs 103373/117187. It is a reduction, not a complete proof. Two-term examples and negative-integer examples do not settle the intended three-term positive-integer question. | Defer as occupied and without a new search advantage. |

Searches included all PR states and issues. Broad numerical searches can include
unrelated PR numbers; exclusion decisions above use exact Erdos-family titles.
For #1160 the result limit was reached; this is enough to establish prior activity,
not a complete census of all submissions. No candidate was promoted to full proof
work, so no unexamined source/literature gate has been treated as passed.

The live Erdős site denied direct crawling via robots.txt. Search-index snapshots,
formal-conjectures statements and linked primary repositories were available.
Current discussion and original printed-source verification are therefore incomplete;
this is an exclusion screen, not a certificate of open status or novelty. Do not
bypass the access restriction. The next shortlisted Erdős target still needs these
checks before substantial work.

## MathOverflow follow-up

Fresh searches found new other-contributor submissions for previously untouched
MO-301860 ([118901](https://github.com/lefttosolve2/open-math-agents/pull/118901))
and MO-197975 ([127103](https://github.com/lefttosolve2/open-math-agents/pull/127103),
[127194](https://github.com/lefttosolve2/open-math-agents/pull/127194)). Skip these.
MO-257538 still returned no matching PR or issue. Its full original question,
edits and seven comments were read via the official Stack Exchange API; no
answers were returned. A concrete candidate construction and nine checked
supporting lemmas are saved in [the research folder](../mo-257538/STATUS.md).
