# Adversarial review — batch 237

Mechanical (not human) re-extraction and cross-check of
CoopEstablishmentTwoThirds against the pinned source. Reproducible from
committed bytes; NOT a human legal review. No approval field recorded; legal
review stays LEGAL_REVIEW_PENDING.

### CoopEstablishmentTwoThirds.lean — law 328AC0000000007 第十四条

BY-DESIGN / 照合 (CI attestation + evidence wiring follow in separate commits).

- 一次資料: law 328AC0000000007 (酒販組合関連法), current enforced revision in
  INVENTORY. Article 14.
- 独立再抽出: current-queue scan; law in INVENTORY, absent from VE/pins/audit;
  deps empty, coverage exact+unique. Scoped article 502 chars, needle once.
- 数値: 「三」 = 3 (denominator), 「二」 = 2 (numerator) in 三分の二;
  `matched_spellings({3,2}, text)` = {'3':['三'],'2':['二']};
  `clause_correspondence({3,2}, …)` True.
- 計算: `qualifies m e = 3*m >= 2*e` (cross-multiplied exact 2/3 threshold,
  「以上」 inclusive). Kernel-decided: 2/3 true, 1/3 false, 4/6 true, 3/6 false,
  all-members true. Distinct from plain percentage thresholds by fraction form.
- 独立仕様: specDen/specNum/specQualifies independent; agree* use `rfl`/`rw`.
- 判定 (H/T/D/C/U): H（組合員総数が資格者総数の三分の二以上で設立可）,
  T（3, 2, 三, 二, bytes pinned）, D（rfl / decide on cross-products）,
  C（scoped needle 一意、2/3 境界、spec 独立性）, U（資格判定、設立手続、
  他条・法的効果は非介入）。
- 本レビューは機械的であり、人間による法解釈・目視確認ではない
  (legal review remains LEGAL_REVIEW_PENDING)。
