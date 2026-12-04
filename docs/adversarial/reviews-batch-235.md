# Adversarial review — batch 235

Mechanical (not human) re-extraction and cross-check of
AlcoholSalesCessationTwoYears against the pinned source. Reproducible from
committed bytes; NOT a human legal review. No approval field recorded; legal
review stays LEGAL_REVIEW_PENDING.

### AlcoholSalesCessationTwoYears.lean — 酒税法 第十四条

BY-DESIGN / 照合 (CI attestation + evidence wiring follow in separate commits).

- 一次資料: 酒税法 (law 328AC0000000006), current enforced revision in
  data/INVENTORY.json. Article 14.
- 独立再抽出: current-queue scan; law present in INVENTORY, absent from VE/pins/
  audit checks; unit deps empty, coverage exact+unique. Scoped article 235 chars,
  full needle occurs once.
- 数値: 「二」 = 2 (`matched_spellings({2}, text) == {'2':['二']}`);
  `clause_correspondence({2}, …)` True.
- 計算: `ceasedTwoYears years = 2 <= years` (「以上」 inclusive). Kernel-decided:
  1 false, 2 true, 3 true.
- 独立仕様: specYears/specCeased independent; agree* use `rfl`/`rw`.
- 判定 (H/T/D/C/U): H（二年以上引き続き酒類の販売業をしない場合）, T（2, 二,
  bytes pinned）, D（rfl / decide）, C（scoped needle 一意、inclusive 境界、
  spec 独立性）, U（許可の効果、販売業の定義、継続性の判定、他条・法的効果は
  非介入）。
- 本レビューは機械的であり、人間による法解釈・目視確認ではない
  (legal review remains LEGAL_REVIEW_PENDING)。
