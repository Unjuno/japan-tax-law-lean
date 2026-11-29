# Adversarial review — batch 244

Mechanical (not human) re-extraction and cross-check of ExpenseEffectOneYear
against the pinned source. Reproducible from committed bytes; NOT a human legal
review. No approval field recorded; legal review stays LEGAL_REVIEW_PENDING.

### ExpenseEffectOneYear.lean — 法人税法施行令 第二条

BY-DESIGN / 照合 (CI attestation + evidence wiring follow in separate commits).

- 一次資料: 法人税法施行令 (law 340AC0000000034), current enforced revision in
  INVENTORY. Article 2.
- 独立再抽出: current-queue scan; law in INVENTORY, absent from VE/pins/audit;
  deps empty, coverage exact+unique. Scoped article 15427 chars, full needle
  occurs once (cell-unique in a large article).
- 数値: 「一」 = 1 (`matched_spellings({1}, needle) == {'1':['一']}`);
  `clause_correspondence({1}, …)` True.
- 計算: `qualifies years = 1 <= years` (「以上」 inclusive). Kernel-decided:
  0 false, 1 true, 2 true.
- 独立仕様: specYears/specQualifies independent; agree* use `rfl`/`rw`.
- 判定 (H/T/D/C/U): H（支出の効果が支出日以後一年以上に及ぶ費用）, T（1, 一,
  bytes pinned）, D（rfl / decide）, C（cell-unique needle in large article、
  inclusive 境界、spec 独立性）, U（政令で定める費用の列挙、資本化処理、他条・
  法的効果は非介入）。
- 本レビューは機械的であり、人間による法解釈・目視確認ではない
  (legal review remains LEGAL_REVIEW_PENDING)。
