# Adversarial self-review — 相互主義非課税法施行令 第十七条第一項第一号

Normative id: `NORM|2da7e4fb2bc943689c28e2f220e798466cdf59910d2731aab504db45eaf69a68`.
Implementation: `ForeignResidentRedemptionTaxRefundArt17Para1Item1.lean`.
Source: law `337CO0000000227`, revision `337CO0000000227_20260401_508CO0000000083`,
SHA-256 `3c3d7bf35b36affbdf14afd8060063dd4499fb2dceb6507e6a20d99beb1c6c7f`.

This is a self-review by the implementation author, not independent challenge evidence
and not human legal review. `LEGAL_REVIEW_PENDING` remains in force.

## H — falsifiable hypotheses

1. The expression reverses withholding tax and the 10% gain deduction.
2. The 10% factor is applied to the whole redemption gain instead of the prorated gain.
3. The ownership ratio is independently derived or silently assumed by this module.
4. Integer-yen truncation, zero-denominator handling, or a floor at zero is silently imposed.
5. The independent specification reuses implementation identifiers.
6. The model incorrectly treats art. 15(1) eligibility as established.

## T — reproduction checks

1. Run `python scripts/ci/transcription_audit.py`; it must report PASS for the pinned clause.
2. Build `JapanTaxLaw/ForeignResidentRedemptionTaxRefundArt17Para1Item1Tests.lean` with
   the project Lean toolchain. Examples cover full/half/zero ratios and a negative raw
   algebraic result; `implementation_agrees_with_spec` is universal over all inputs.
3. The test module proves full- and half-period examples against
   `ForeignCorpRedemptionTaxCredit.lean` at 10%. This is only a bounded comparison;
   that separate law accepts arbitrary limit rates and uses integer truncation and
   saturating subtraction, while this clause is stored as an exact fraction pair.

## D — preliminary decisions

1. Not supported: both implementation and independent spec subtract the 10%-of-prorated-gain term from prorated withheld tax; the exact pinned wording audit passes.
2. Not supported: the 10% term receives the ratio-adjusted gain in both definitions.
3. The ratio is a caller input; its legal derivation and bounds are not established here.
4. Not supported: the result is an exact signed numerator over `100 × ownership-ratio denominator`; the ratio type requires a positive denominator. No yen rounding or nonnegative clamp is present. Conversion to a yen-valued amount and statutory rounding remain unresolved.
5. Not supported: the spec defines its own formula and bridge theorem; no implementation function occurs inside a `spec*` definition.
6. Eligibility is not encoded. This formula-only slice does not decide who qualifies.

## C — competing interpretations

- The legal meaning and permissible range of ownership-period ratio are delegated to
  incorporated provisions and facts not formalized in this unit.
- A yen-valued refund may require statutory rounding and possibly constraints ensuring a
  nonnegative result; neither is inferred from this standalone expression.

## U — unresolved items

- Human legal review and independent adversarial review are outstanding.
- The relation to separate return pathways in art. 17(1)(2), later paragraphs, and
  underlying special-measures provisions is outside scope.
- No Lean result is claimed until the target branch's required CI passes.
