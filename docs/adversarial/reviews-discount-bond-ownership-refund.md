# Adversarial review: discount-bond ownership-period refund slice

Status: arithmetic model and source audit prepared; **LEGAL_REVIEW_PENDING**.

## Pinned source

- Law: `337CO0000000227`, 外国居住者等の所得に対する相互主義による所得税等の非課税等に関する法律施行令.
- Revision: `337CO0000000227_20260401_508CO0000000083`, effective 2026-04-01.
- Normative unit: `NORM|2da7e4fb2bc943689c28e2f220e798466cdf59910d2731aab504db45eaf69a68`.
- Source path: `LawBody[3]/MainProvision/MainProvision[0]/Article:17/Article#17/Paragraph#1/Item#1/ItemSentence/Column#2/Sentence#1`.
- Raw snapshot SHA-256: `3c3d7bf35b36affbdf14afd8060063dd4499fb2dceb6507e6a20d99beb1c6c7f`.

## Formula checked

Article 17(1)(1) states that the refund is the withholding income-tax amount multiplied by the foreign resident's ownership-period ratio, less 10% of the period-corresponding gain. The latter is the redemption gain multiplied by that same ownership-period ratio.

The implementation stores this exact value as a signed numerator over `10 × ownership denominator`. This avoids introducing a yen truncation or rounding rule that this sentence does not state. The input ownership fraction enforces a positive denominator; the derivation and statutory validity of the ratio remain caller-established.

## Adversarial checks and limits

- The source audit independently reloads the pinned raw snapshot, checks its SHA-256, confirms the inventory revision, locates the normative unit and exact structural path, and matches the complete formula text.
- The executable tests cover full, half, and zero ownership fractions and verify agreement with a separate restatement of the same arithmetic.
- Reviewers should confirm the ownership-period ratio under the provisions incorporated by Article 17(4), eligibility under the Act, handling of negative/zero amounts, monetary units and any applicable rounding or collection constraints.
- This slice does not model Article 17(1)(2), paragraphs 2–9, the underlying Act, treaty rules, or eligibility and filing procedures. It does not establish correctness of the whole tax regime.
- A code-level adversarial review is recorded here; qualified human legal review has not been performed.
