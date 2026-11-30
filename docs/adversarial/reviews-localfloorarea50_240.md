# Adversarial review — 地方税法施行令 art.9 / LocalFloorArea50_240

### LocalFloorArea50_240.lean

Norm unit: `NORM|2c91d6115a2b768b1005e18e740cf959f7a1c58cc30f75edf694e587671e1800`
Method: 独立再抽出 from the pinned bytes, 一次資料 照合, 判定 recorded in H/T/D/C/U form. Technical review only; not a legal determination.

## H — falsifiable hypotheses
1. The statutory constants/band in the spec differ from the pinned article text.
2. The interval endpoint inclusion is reversed (inclusive vs exclusive).
3. The spec merely restates the implementation.

## T — reproduction tests
1. Kernel-decided boundary examples cover zero, small inputs and the statutory threshold neighbourhood.
2. The pin needle is verbatim in the pinned law 325CO0000000245.
3. The spec carries its own constants and an independent bridge theorem.

## D — decisions
1. REFUTED — constants and needle match the pinned original.
2. REFUTED — boundary examples decide the exact endpoint inclusions.
3. REFUTED — the spec defines its own formula; agreement is proved as a theorem.

## C — competing interpretations
- Conditions outside the modelled numeric slice (rates, procedures, discretion) are caller-established and not modelled.

## U — uncertainty
- Human legal review pending (`LEGAL_REVIEW_PENDING`). No legal correctness claimed.
