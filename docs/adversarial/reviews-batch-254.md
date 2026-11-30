# Adversarial review — batch 254

Mechanical (not human) re-extraction and cross-check of
SakeRiceIngredientRatioFiftyPercent against the pinned source. Reproducible
from committed bytes; NOT a human legal review. No approval field recorded;
legal review stays LEGAL_REVIEW_PENDING.

### SakeRiceIngredientRatioFiftyPercent.lean — 酒税法 第三条

BY-DESIGN / 照合 (CI attestation + evidence wiring follow in separate commits).

- 一次資料: 酒税法 (law 328AC0000000006), current enforced revision in INVENTORY.
  Article 3.
- 独立再抽出: current-queue scan; law in INVENTORY, absent from VE/pins/audit;
  deps empty, coverage exact+unique. Scoped article 4965 chars, needle once.
- 数値: 「百」 = 100 (percentage base), 「五十」 = 50 (cap) in 百分の五十;
  `matched_spellings({50,100}, text)` = {'50':['五十'],'100':['百']};
  `clause_correspondence({50,100}, …)` True.
- 計算: `withinCap o r = 100*o <= 50*r` — cross-multiplied 50% ceiling on
  non-rice ingredient weight (「超えない」 inclusive). Kernel-decided:
  (50,100) true, (51,100) false, (0,100) true. Distinct from the payment cap
  by the material-composition context.
- 独立仕様: specBase/specCap/specWithin independent; agree* use `rfl`/`rw`.
- 判定 (H/T/D/C/U): H（原料中政令物品の重量が米重量の百分の五十を超えない）,
  T（100, 50, 百, 五十, bytes pinned）, D（rfl / decide on cross-products）,
  C（cell-unique needle in large article、50% 境界、spec 独立性）, U（政令で定
  める物品の列挙、酒類の区分、他条・法的効果は非介入）。
- 本レビューは機械的であり、人間による法解釈・目視確認ではない
  (legal review remains LEGAL_REVIEW_PENDING)。
