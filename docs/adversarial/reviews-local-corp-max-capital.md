# Adversarial review — 地方税法 第二条 / LocalCorpMaxCapital

### LocalCorpMaxCapital.lean

Norm unit: `NORM|481364c6f3eb5e5745a1faf8aedbf9237716d3c51159363c1f6147605780a5a9`
Method: 独立再抽出 from the pinned bytes, 一次資料 照合, 判定 recorded in H/T/D/C/U form. Technical review only; not a legal determination.

## H — falsifiable hypotheses
1. For two or more merged corporations the rule selects the MINIMUM rather than the MAXIMUM amount.
2. The 二 (= 2) trigger is strict (> 2) rather than inclusive (>= 2).
3. The spec restates the implementation or reuses the 法人税法 parallel model.

## T — reproduction tests
1. Kernel-decided grid covers n = 0,1,2,3 around the 二 threshold with max-selection identity/saturation.
2. `specThreshold := 2` is independently written; no implementation identifier appears in spec* definitions.
3. Pin needle is verbatim in the pinned local-tax law 403CO0000000035 art.2, distinct from the 法人税法 law 404CO0000000089 unit.

## D — decisions
1. REFUTED — implementation and spec both select the maximum (`最も多い金額`).
2. REFUTED — 「二以上」 is inclusive; boundary examples confirm.
3. REFUTED — independent spec; no import of the parallel 法人税法 model.

## C — competing interpretations
- The determination of each constituent amount is caller-established; only the max-selection operator is modelled.

## U — uncertainty
- Human legal review pending (`LEGAL_REVIEW_PENDING`). No legal correctness claimed.
