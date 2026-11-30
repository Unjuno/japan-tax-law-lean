# Adversarial review — 地方税法 art.701の42 事業所税率 / BusinessOfficeTaxRate

### BusinessOfficeTaxRate.lean

Norm unit: `NORM|b88374f074e3f700d1af2082386f4ee785130b28c89694ee506265f9be72a061`
Method: 独立再抽出 from the pinned bytes, 一次資料 照合, 判定 recorded in H/T/D/C/U form. Technical review only; not a legal determination.

## H — falsifiable hypotheses
1. The statutory constants or arithmetic in the spec differ from the pinned original.
2. The boundary/rate direction is reversed.
3. The spec merely restates the implementation.

## T — reproduction tests
1. Kernel-decided boundary examples cover the statutory thresholds.
2. The pin needle is the unit's exact verbatim text from law 325AC0000000226.
3. The spec carries its own constants and a kernel-checked agreement theorem.

## D — decisions
1. REFUTED — constants and needle match the pinned original.
2. REFUTED — boundary examples decide the exact direction.
3. REFUTED — independent spec with theorem-based agreement.

## C — competing interpretations
- Non-modelled circumstances (assessment, procedure, discretion) remain caller-established.

## U — uncertainty
- Human legal review pending (`LEGAL_REVIEW_PENDING`). No legal correctness claimed.
