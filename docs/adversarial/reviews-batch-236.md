# Adversarial review — batch 236

Mechanical (not human) re-extraction and cross-check of
MiscRevenueIncorporationTwoMonths against the pinned source. Reproducible from
committed bytes; NOT a human legal review. No approval field recorded; legal
review stays LEGAL_REVIEW_PENDING.

### MiscRevenueIncorporationTwoMonths.lean — law 329CO0000000051 第二十三条

BY-DESIGN / 照合 (CI attestation + evidence wiring follow in separate commits).

- 一次資料: law 329CO0000000051, current enforced revision in INVENTORY.
  Article 23 (過誤納金の還付金等が支払不要となった場合).
- 独立再抽出: current-queue scan; law present in INVENTORY, absent from VE/pins/
  audit; deps empty, coverage exact+unique. Scoped article 233 chars, needle
  occurs once.
- 数値: 「二」 = 2 (`matched_spellings({2}, needle) == {'2':['二']}`);
  `clause_correspondence({2}, …)` True. Month granularity (二月以内), distinct
  from the day-granularity deadline modules.
- 計算: `within2 months = months <= 2` (「以内」 inclusive). Kernel-decided:
  0/1/2 true, 3 false.
- 独立仕様: specLimit/specWithin independent; agree* use `rfl`/`rw`.
- 判定 (H/T/D/C/U): H（支払不要となつた月の末日から二月以内に雑収入として歳入組入）,
  T（2, 二, bytes pinned）, D（rfl / decide）, C（scoped needle 一意、inclusive
  境界、spec 独立性）, U（支払不要の認定、会計区分、財務省令、他条・法的効果は
  非介入）。
- 本レビューは機械的であり、人間による法解釈・目視確認ではない
  (legal review remains LEGAL_REVIEW_PENDING)。
