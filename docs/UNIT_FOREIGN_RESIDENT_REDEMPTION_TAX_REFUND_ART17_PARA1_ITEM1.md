# UNIT — ForeignResidentRedemptionTaxRefundArt17Para1Item1

- 状態: source-grounded computable slice; `LEGAL_REVIEW_PENDING`
- Normative id `NORM|2da7e4fb2bc943689c28e2f220e798466cdf59910d2731aab504db45eaf69a68`.
- Law `337CO0000000227`, revision `337CO0000000227_20260401_508CO0000000083`, art. 17(1)(1).
- Source location `Article[17]/Paragraph[1]/Item[1]/Column[2]/Sentence[1]`. Exact source needle and pin: `data/TRANSCRIPTION_PINS/ForeignResidentRedemptionTaxRefundArt17Para1Item1.json`.
- Implementation, independent specification, and examples: `JapanTaxLaw/ForeignResidentRedemptionTaxRefundArt17Para1Item1{,Spec,Tests}.lean`.
- Scope: for inputs denoting withholding tax, redemption gain, and the ownership-period fraction, calculate the fraction-applied tax less 10% of fraction-applied gain. The law's art. 15(1) case eligibility, derivation/meaning of the fraction, and provenance of the monetary inputs are outside this unit.
- The result is represented as a signed numerator over the exact common denominator `100 × ownership-ratio denominator`; the input ratio requires a positive denominator. No yen rounding or nonnegative clamp is assumed. A negative literal algebraic difference remains visible.
- Cross-law examples compare the full- and half-period 10% cases with `ForeignCorpRedemptionTaxCredit.lean` (law `362CO0000000335`, art. 3). This is a bounded formula-structure comparison, not equivalence for its arbitrary limit rate, integer truncation, or saturation behavior.
