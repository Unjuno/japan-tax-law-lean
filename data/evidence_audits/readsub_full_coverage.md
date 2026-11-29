# FULL-COVERAGE adversarial review — reading substitutions (208 units / 294 pairs)

Auditor: independent general subagent (session ses_dd689a314ffexcYgXurQvE6jOJ).
Read-only, non-sampled audit of every triple pinned in
`JapanTaxLaw/ReadingSubstitutions.lean`. Script: `audit_reading_substitutions.py`.
Not legal advice; not a completeness claim.

## Verdict: PASS (294/294 pairs, 208/208 units, 0 flags)

All 208 unit prefixes hydrate exactly one task; pinned SHA-256 agrees across
INVENTORY, task and on-disk bytes. All 294 (from,to) pairs are verbatim after
whitespace/全角space normalization in the reconstructed full provision, and all
294 appear in the correct 「src」とあるのは「dst」 / 読み替える construction.
`allPairsValid` and `countIs294` are kernel-proved by `native_decide`; zero
forbidden proof tokens.

## H/T/D/C/U
- H = each pinned pair is a verbatim reading substitution in its provision.
- T = full-coverage parsing of the Lean table, task hydration, three-way SHA,
  normalized verbatim checks for both phrases, construction check, Lean scan.
- D = PASS on every axis, 0 failures, 0 flagged units.
- C = which provision the substitution applies to is caller-established; no
  legal review performed.
- U = none within the pinned pairs; legal validity is a separate axis.

All 208 units receive `ADVERSARIAL_REVIEW` and `FULLY_VERIFIED` by audited
reuse of the kernel-proved `ReadingSubstitutions` model.
