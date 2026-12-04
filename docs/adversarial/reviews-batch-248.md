# Adversarial review — batch 248

Mechanical (not human) re-extraction and cross-check of
PublicCorpFiscalYearTwoMonths against the pinned source. Reproducible from
committed bytes; NOT a human legal review. No approval field recorded; legal
review stays LEGAL_REVIEW_PENDING.

### PublicCorpFiscalYearTwoMonths.lean — law 363CO0000000360 第三条

BY-DESIGN / 照合 (CI attestation + evidence wiring follow in separate commits).

- 一次資料: law 363CO0000000360, current enforced revision in INVENTORY.
  Article 3.
- 独立再抽出: current-queue scan; law in INVENTORY, absent from VE/pins/audit;
  deps empty, coverage exact+unique. Scoped article 1105 chars, needle once.
- 数値: 「二」 = 2 (`matched_spellings({2}, needle) == {'2':['二']}`);
  `clause_correspondence({2}, …)` True.
- 計算: `within2 months = months <= 2` (「以内」 inclusive). Kernel-decided:
  0/1/2 true, 3 false. Two-month notice window, distinct from the 2-month
  zero-floor and 2-month recency modules by the business-start anchor.
- 独立仕様: specLimit/specWithin independent; agree* use `rfl`/`rw`.
- 判定 (H/T/D/C/U): H（公共法人等は事業開始後二月以内に会計年度等を届け出る）,
  T（2, 二, bytes pinned）, D（rfl / decide）, C（scoped needle 一意、
  inclusive 境界、spec 独立性）, U（公共法人等の区分、課税資産の譲渡等の
  定義、届出手続、他条・法的効果は非介入）。
- 本レビューは機械的であり、人間による法解釈・目視確認ではない
  (legal review remains LEGAL_REVIEW_PENDING)。
