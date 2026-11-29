# FULL-COVERAGE adversarial review — reading substitutions (234 units / 367 pairs)

Auditor: independent general subagents (sessions ses_dd689a314ffexcYgXurQvE6jOJ,
ses_dd67b0f0bffeJP2TWE0p41Tf9). Read-only, non-sampled audits of every triple
pinned in `JapanTaxLaw/ReadingSubstitutions.lean`. Not legal advice; not a
completeness claim.

## Verdict: PASS (367/367 pairs, 234/234 units, 0 flags)

The table was extended from 127 units / 196 pairs to 208 units / 294 pairs and
then to **234 units / 367 pairs**. The final re-audit verified:

- 367 triples parsed; 234 distinct unit prefixes hydrate exactly one task;
- pinned SHA-256 agrees across INVENTORY, task and on-disk bytes (234/234);
- both `src` and `dst` verbatim after whitespace/全角space normalization in
  `make_full_text_reader(task)` output (367/367);
- correct 「src」とあるのは「dst」 / 読み替える construction (367/367);
- `allPairsValid` and `countIs367` kernel-proved by `native_decide`; zero
  forbidden proof tokens.

## H/T/D/C/U
- H = each pinned pair is a verbatim reading substitution in its provision.
- T = full-coverage parsing, task hydration, three-way SHA, normalized verbatim
  checks for both phrases, construction check, Lean scan.
- D = PASS on every axis, 0 failures, 0 flagged units.
- C = which provision the substitution applies to is caller-established; no
  legal review performed.
- U = none within the pinned pairs; legal validity is a separate axis.

All 234 units receive `ADVERSARIAL_REVIEW` and `FULLY_VERIFIED` by audited
reuse of the kernel-proved `ReadingSubstitutions` model.
