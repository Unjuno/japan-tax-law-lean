# Adversarial review — batch 234

Mechanical (not human) re-extraction and cross-check of
TaxAffairsExperienceTwoYears against the pinned source. Reproducible from
committed bytes; NOT a human legal review. No approval field recorded; legal
review stays LEGAL_REVIEW_PENDING.

### TaxAffairsExperienceTwoYears.lean — 税理士法 第三条 ただし書

BY-DESIGN / 照合 (CI attestation + evidence wiring follow in separate commits).

- 一次資料: 税理士法 (law 326AC1000000237), current enforced revision in
  data/INVENTORY.json. Article 3 proviso (ただし書).
- 独立再抽出: current-queue scan (the previous research selection for iteration
  36 was rejected because its law was absent from INVENTORY). Scoped article
  394 chars; needle occurs once. Substantive numeral is 二 in 二年以上; 第一号/
  第二号 are item references, not the operative rule.
- 数値: 「二」 = 2 (`matched_spellings({2}, needle) == {'2':['二']}`);
  `clause_correspondence({2}, …)` True.
- 計算: `qualified years = 2 <= years` (「以上」 inclusive). Kernel-decided:
  0/1 false, 2/3 true.
- 独立仕様: specYears/specQualified independent; agree* use `rfl`/`rw`.
- 判定 (H/T/D/C/U): H（第一号・第二号該当者は租税・会計事務従事期間通算二年以上必要）,
  T（2, 二, bytes pinned）, D（rfl / decide）, C（scoped needle 一意、
  inclusive 境界、spec 独立性）, U（号の分類、政令で定める事務、期間通算の
  算定方法、他条・法的効果は非介入）。
- 本レビューは機械的であり、人間による法解釈・目視確認ではない
  (legal review remains LEGAL_REVIEW_PENDING)。
