# Adversarial review — batch 250

Mechanical (not human) re-extraction and cross-check of
ShareholderOfficerOverlapHalf against the pinned source. Reproducible from
committed bytes; NOT a human legal review. No approval field recorded; legal
review stays LEGAL_REVIEW_PENDING.

### ShareholderOfficerOverlapHalf.lean — 地方交付税法施行令 第三十一条

BY-DESIGN / 照合 (CI attestation + evidence wiring follow in separate commits).

- 一次資料: 地方交付税法施行令 (law 325CO0000000071), current enforced revision
  in INVENTORY. Article 31.
- 独立再抽出: current-queue scan; law in INVENTORY, absent from VE/pins/audit;
  deps empty, coverage exact+unique. Scoped article 1988 chars, needle once.
- 数値: 「二」 = 2 (denominator), 「一」 = 1 (numerator) in 二分の一;
  `matched_spellings({2}, needle)` includes 二; `clause_correspondence({2}, …)`
  True. The fraction 1/2 is cross-multiplied, not a percent.
- 計算: `overlapHalf o v = 2*v >= 1*o` (「以上」 inclusive); `qualifies =
  overlapHalf || representativeOverlap`. Kernel-decided: 1/2 true, 0/2 false,
  1/3 false, 2/3 true, OR-branch true even with zero overlap. Distinct from the
  plain 2/3 coop threshold by the fraction value and OR structure.
- 独立仕様: specDen/specNum/specOverlap/specQualifies independent; agree* use
  `rfl`/`rw`.
- 判定 (H/T/D/C/U): H（株主法人役員の二分之一以上又は代表権限役員が特定法人
  役員・使用人を兼務／曾任）, T（2, 1, 二, 一, bytes pinned）, D（rfl / decide
  on cross-products）, C（scoped needle 一意、1/2 境界、OR 分岐、spec 独立性）,
  U（役員・使用人の定義、代表権限の認定、特別関係の効果、他条・法的効果は
  非介入）。
- 本レビューは機械的であり、人間による法解釈・目視確認ではない
  (legal review remains LEGAL_REVIEW_PENDING)。
