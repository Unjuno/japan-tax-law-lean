# Adversarial review — 酒税法 art.23 / LiquorTaxSchedule12

### LiquorTaxSchedule12.lean

Norm unit: `NORM|be50130fc797b2537bf5473efee8049a7e6fad1e2b6636a9343df92cd82450be`
Method: 独立再抽出 from the pinned bytes, 一次資料 照合, 判定 recorded in H/T/D/C/U form. Technical review only; not a legal determination.

## H — falsifiable hypotheses
1. The statutory constants/band in the spec differ from the pinned article text.
2. The interval endpoint inclusion is reversed (inclusive vs exclusive).
3. The spec merely restates the implementation.

## T — reproduction tests
1. Kernel-decided boundary examples cover zero, small inputs and the statutory threshold neighbourhood.
2. The pin needle is verbatim in the pinned law 328AC0000000006.
3. The spec carries its own constants and an independent bridge theorem.

## D — decisions
1. REFUTED — constants and needle match the pinned original.
2. REFUTED — boundary examples decide the exact endpoint inclusions.
3. REFUTED — the spec defines its own formula; agreement is proved as a theorem.

## C — competing interpretations
- Conditions outside the modelled numeric slice (rates, procedures, discretion) are caller-established and not modelled.

## U — uncertainty
- Human legal review pending (`LEGAL_REVIEW_PENDING`). No legal correctness claimed.
