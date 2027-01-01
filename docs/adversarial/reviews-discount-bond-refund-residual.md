# Independent adversarial review — DiscountBondRefundResidual

Unit: `NORM|2da7e4fb2bc943689c28e2f220e798466cdf59910d2731aab504db45eaf69a68`

## Independently reproduced source

- Law: `337CO0000000227`; current enforced revision: `337CO0000000227_20260401_508CO0000000083`.
- Raw SHA-256: `3c3d7bf35b36affbdf14afd8060063dd4499fb2dceb6507e6a20d99beb1c6c7f`.
- Coordinates: `LawBody[3]/MainProvision/MainProvision[0]/Article:17/Article#17/Paragraph#1/Item#1/ItemSentence/Column#2/Sentence#1`.
- The exact column 2 text was re-extracted from Article 17, paragraph 1, item 1 in the pinned raw JSON. The adjacent column 1 is the refund situation/trigger; this model covers only the amount expression in column 2.

## Checks

- **H — Hash:** Independently hashed the raw source bytes; SHA-256 agrees with INVENTORY and the source pin.
- **T — Text and location:** Confirmed the exact pinned sentence under Article 17(1)(1), column 2. The sibling column 1 condition is not silently treated as part of the amount formula.
- **D — Decomposition:** Let `W` be withholding tax, `G` redemption gain, and `n/d` the caller-established ownership-period ratio. The source amount is `W*n/d - (G*n/d)*0.10`, equivalent to `(10*W*n - G*n)/(10*d)`. The Lean signed numerator and denominator match this identity. No nonnegative floor appears in the pinned sentence, and none is added.
- **C — Conditions and boundaries:** Ratio validity and positive denominator are caller-established; the module only proves denominator positivity under an explicit positive-denominator hypothesis. Tests cover positive, zero, and negative residual numerators. The refund trigger in column 1 and rounding/adjustment rules in Article 17(6) remain outside this exact unit and are stated as unresolved boundaries in the unit document.
- **U — Use limit:** This review checks source fidelity and arithmetic correspondence only. It does not determine treaty eligibility, refund entitlement, ownership-period facts, rounding treatment, or legal correctness. Human legal review remains pending.

## Verdict

**NO FINDINGS** for the scoped amount-expression model. No unsupported floor or rounding step was found. The scope boundaries above remain material and must not be promoted into a full Article 17 conclusion.
