# Customs duty tax-base interface — review checkpoint

Status: source and model checkpoint recorded; **independent adversarial review pending; LEGAL_REVIEW_PENDING**.

## Source pin

- Law: `143AC0000000054` (関税定率法).
- Current enforced revision: `143AC0000000054_20260601_508AC0000000005`, effective 2026-06-01.
- Normative unit: `NORM|88116e54e6374f3a288fd1aa1e79fc8167d6e733288dae64920deaaa35ab05ba`.
- Source path: `LawBody[1]/MainProvision/MainProvision[2]/Article:3/Article#3/Paragraph#1/ParagraphSentence/Sentence#1`.
- Raw snapshot SHA-256: `924a01d3014fd93ea50c6588d5a7ed414becef2ca806918081a18a6ef986ae9c`.

## Scope review (self-review; not independent)

- H (hypothesis): Article 3(1) names imported-goods price and quantity as the two customs-duty tax-base kinds.
- T (test): exact source sentence, revision and normative unit/path are rechecked by `scripts/ci/source_audit_customs_duty_tax_base.py`; both data branches and the independent spec compile in Lean.
- D (domain): the source does not specify which tariff line selects a kind or the associated unit. Those remain inputs and are not classified here.
- C (counterexample): if the rate schedule assigns a specific rate per weight or a compound rate, this two-kind interface alone does not compute the duty. The module makes no claim that it does.
- U (unresolved): the full tariff schedule, commodity classification, unit conventions, concessions, amendments, and rounding are unmodelled; an independent reviewer and qualified legal review are still required.

This checkpoint records a bounded code-level challenge by the implementation author. It is not an independent review or legal determination.
