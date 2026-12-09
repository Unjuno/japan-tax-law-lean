# Discount bond shareholder refund, Article 17(2)(1) — review checkpoint

Status: implementation note; a separate mechanical source review is recorded in
`docs/INDEPENDENT_SOURCE_REVIEW.md`; human legal review remains
**LEGAL_REVIEW_PENDING**.

## Source pin

- Law: `337CO0000000227`, revision `337CO0000000227_20260401_508CO0000000083`.
- Normative unit: `NORM|857ab8c306d7ae9ad2e825d1d617e06563534be93f268bcf28d4ce9a52f39fe4`.
- Source path: `LawBody[3]/MainProvision/MainProvision[0]/Article:17/Article#17/Paragraph#2/Item#1/ItemSentence/Column#2/Sentence#1`.
- Raw SHA-256: `3c3d7bf35b36affbdf14afd8060063dd4499fb2dceb6507e6a20d99beb1c6c7f`.

## Scope challenge

- H: Article 17(2)(1) allocates withholding tax to shareholder-target redemption gain by the gain share, applies the foreign corporation's ownership-period fraction, and deducts 10% of the period-corresponding gain.
- T: the source audit pins the exact queue unit, current revision, raw hash, Article 17(2)(1) text and structural path; Lean tests compare the implementation with an independently arranged exact-rational specification.
- D: total redemption gain and ownership-period denominator must be positive. Withholding tax, total gain, shareholder-target gain and ownership-period ratio are caller-established.
- C: using total redemption gain as the denominator is essential to the allocated withholding amount; using the full redemption gain in the 10% deduction would overstate the offset where shareholder-target gain is smaller.
- U: eligibility under Act Article 15(3) and Article 18(2), source of the input amounts, period-fraction derivation, any statutory rounding, application procedure and legal correctness remain unresolved.

This checkpoint is not an independent adversarial review or legal determination.
