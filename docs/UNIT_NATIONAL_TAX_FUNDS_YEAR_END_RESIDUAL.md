# 国税収納金整理資金事務取扱規則139条2項 — 年度末残余額

- Law: `329M50000040039`（国税収納金整理資金事務取扱規則）
- Revision: `329M50000040039_20260924_508M60000040059`, enforced 2026-09-24
- Normative unit: `NORM|209041f44c26ba298c4465c5469e187c8b9ea97e74db72fa147f6f8c76eb4a82`
- Source: Article 139(2), exact sentence pinned in `data/TRANSCRIPTION_PINS/NationalTaxFundsYearEndResidual.json`
- Raw snapshot SHA-256: `b781497137bc1b026f06a18fc973d3cc6e48e315dc432d99dd84f1f1b08058df`

The model accepts one account's fiscal-year receipt and payment totals, computes their signed difference, and records that same amount as the current-year withdrawal and the following-year receipt. It does not clamp negative differences to zero. Both named account categories are represented by one reusable account input. The wording's precise aggregation across the two named accounts and the validity conditions for a negative difference are left to legal review; no allocation or accounting premise is inferred by the model.

The independent specification is in `NationalTaxFundsYearEndResidualSpec.lean`; kernel-decided boundary examples are in `NationalTaxFundsYearEndResidualTests.lean`. Human legal review remains `LEGAL_REVIEW_PENDING`.
