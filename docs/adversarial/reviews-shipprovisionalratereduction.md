# Adversarial review — 登録免許税法 art.17(2) 船舶仮登記減額 / ShipProvisionalRateReduction

### ShipProvisionalRateReduction.lean

Norm unit: `NORM|cf07e881f1d8ecf70bbd51dfc969fb103cd1a635b1ff4d9f69a8edbee11b47e8`
Method: 独立再抽出 from the pinned bytes, 一次資料 照合, 判定 recorded in H/T/D/C/U form. Technical review only; not a legal determination.

## H — falsifiable hypotheses
1. The statutory constants or arithmetic in the spec differ from the pinned original.
2. The boundary/rate direction is reversed.
3. The spec merely restates the implementation.

## T — reproduction tests
1. Kernel-decided boundary examples cover the statutory thresholds.
2. The pin needle is the unit's exact verbatim text from law 342AC0000000035.
3. The spec carries its own constants and a kernel-checked agreement theorem.

## D — decisions
1. REFUTED — constants and needle match the pinned original.
2. REFUTED — boundary examples decide the exact direction.
3. REFUTED — independent spec with theorem-based agreement.

## C — competing interpretations
- Non-modelled circumstances (assessment, procedure, discretion) remain caller-established.

## U — uncertainty
- Human legal review pending (`LEGAL_REVIEW_PENDING`). No legal correctness claimed.
