# Adversarial review — batch 242

Mechanical (not human) re-extraction and cross-check of
ForeignCorpDocSixMonthWindow against the pinned source. Reproducible from
committed bytes; NOT a human legal review. No approval field recorded; legal
review stays LEGAL_REVIEW_PENDING.

### ForeignCorpDocSixMonthWindow.lean — 租税特別措置法施行規則 第三条の十八

BY-DESIGN / 照合 (CI attestation + evidence wiring follow in separate commits).

- 一次資料: 租税特別措置法施行規則 (law 332M50000040015), current enforced
  revision in INVENTORY. Article 3_18.
- 独立再抽出: current-queue scan; law in INVENTORY, absent from VE/pins/audit;
  deps empty, coverage exact+unique. Scoped article 15863 chars, full needle
  occurs once (cell-unique despite the large article).
- 数値: 「六」 = 6 (`matched_spellings({6}, needle) == {'6':['六']}`);
  `clause_correspondence({6}, …)` True.
- 計算: `within6 months = months <= 6` (「以内」 inclusive). Kernel-decided:
  0/5/6 true, 7 false. Six-month recency window, distinct from the 2-month and
  1-year windows already pinned.
- 独立仕様: specLimit/specWithin independent; agree* use `rfl`/`rw`.
- 判定 (H/T/D/C/U): H（外国法人確認書類は提示日前六月以内に作成されたもの）,
  T（6, 六, bytes pinned）, D（rfl / decide）, C（cell-unique needle in large
  article、inclusive 境界、spec 独立性）, U（書類区分、提示手続、識別基準、
  他条・法的効果は非介入）。
- 本レビューは機械的であり、人間による法解釈・目視確認ではない
  (legal review remains LEGAL_REVIEW_PENDING)。
