# Petroleum gas tax partial receivable refund — review checkpoint

Status: source and arithmetic slice prepared; **independent adversarial review pending; LEGAL_REVIEW_PENDING**.

## Source pin

- Law: `341CO0000000005` (石油ガス税法施行令).
- Current enforced revision: `341CO0000000005_20250401_507CO0000000006`, effective 2025-04-01.
- Normative unit: `NORM|fe2d863b549f87eb767896cdecbc67afc5002c4320b6ec8838c6c9b94b25c16b`.
- Source path: `LawBody[2]/MainProvision/MainProvision[12]/Article:12/Article#12/Paragraph#3/Item#2/ItemSentence/Column#2/Sentence#1`.
- Raw snapshot SHA-256: `54954b7dba3ddb778c336665b32b92ae59384386cc9ce22b6e3c756290b33fc3`.

## Scope challenge (implementation-author self-review; not independent)

- H (hypothesis): the item 2 amount applies the uncollected-sales fraction to the eligible taxable gas weight, then multiplies by the rate applicable on the removal date.
- T (test): the exact pinned item text and task id/path are checked by `scripts/ci/source_audit_petroleum_gas_partial_refund.py`; the model compiles and tests exact rational outputs for half, full and zero fractions.
- D (domain): the sale and rate denominators must be positive. Eligibility, the eligible weight, and the exact shipment-date tax rate are supplied by the caller.
- C (counterexample): an uncollected amount larger than total sales could make the ratio exceed one; this model does not silently clamp it because the source clause gives no such clamp here.
- U (unresolved): statutory ratio construction, rounding of adjusted weight/tax, approval procedure, rate history, credit interactions in item 1, and the full tax context require separate modelling and qualified human legal review.

This is an author-recorded challenge only. It is not independent review or a legal determination.
