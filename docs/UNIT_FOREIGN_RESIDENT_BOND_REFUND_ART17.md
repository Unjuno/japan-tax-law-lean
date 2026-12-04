# Unit review — 外国居住者等所得相互免除法施行令 art.17(1)(1)

- Normative ID: `NORM|2da7e4fb2bc943689c28e2f220e798466cdf59910d2731aab504db45eaf69a68`
- Revision: `337CO0000000227_20260401_508CO0000000083` (enforced 2026-04-01)
- Raw file: `data/raw/337CO0000000227_20260401_508CO0000000083.law.json`
- Raw SHA-256: `3c3d7bf35b36affbdf14afd8060063dd4499fb2dceb6507e6a20d99beb1c6c7f`
- Source path: `LawBody[3]/MainProvision/MainProvision[0]/Article:17/Article#17/Paragraph#1/Item#1/ItemSentence/Column#2/Sentence#1`
- Exact pinned sentence occurs once in Article 17.

The computable arithmetic slice is holding-period-adjusted withholding tax less ten percent of the holding-period-adjusted redemption gain. The existing general-rate model `ForeignCorpRedemptionTaxCredit` has the same arithmetic shape with a caller-supplied rate; the new independent spec fixes that parameter to the ten percent stated here and proves arithmetic correspondence. This does not assert that the two provisions have the same legal scope.

Scope limitations: the holding-period ratio and withholding-tax/gain inputs are externally established; integer division floors; subtraction is `Nat` saturation. The queue continues to classify the source sentence as `UNRESOLVED`, so the normative status stays `NOT_STARTED` and no evidence promotion is claimed. Human legal review remains `LEGAL_REVIEW_PENDING`.
