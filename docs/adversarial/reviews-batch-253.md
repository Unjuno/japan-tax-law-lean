# Adversarial review — batch 253

Mechanical (not human) re-extraction and cross-check of
TaxAccountantDisqualificationThreeYears against the pinned source. Reproducible
from committed bytes; NOT a human legal review. No approval field recorded;
legal review stays LEGAL_REVIEW_PENDING.

### TaxAccountantDisqualificationThreeYears.lean — 税理士法 第十条

BY-DESIGN / 照合 (CI attestation + evidence wiring follow in separate commits).

- 一次資料: 税理士法 (law 326AC1000000237), current enforced revision in
  INVENTORY. Article 10.
- 独立再抽出: current-queue scan; law in INVENTORY, absent from VE/pins/audit;
  deps empty, coverage exact+unique. Scoped article 282 chars, needle once.
- 数値: 「三」 = 3 (`matched_spellings({3}, needle) == {'3':['三']}`);
  `clause_correspondence({3}, …)` True.
- 計算: `withinLimit years = years <= 3` (「以内」 inclusive). Kernel-decided:
  0/2/3 true, 4 false. The 情状による discretion is recorded, not modelled —
  only the three-year upper cap is formalized.
- 独立仕様: specLimit/specWithin independent; agree* use `rfl`/`rw`.
- 判定 (H/T/D/C/U): H（処分を受けた者に三年以内の受験禁止期間を定めうる）,
  T（3, 三, bytes pinned）, D（rfl / decide）, C（scoped needle 一意、
  inclusive 境界、spec 独立性）, U（処分の理由、情状判断、試験手続、他条・
  法的効果は非介入）。
- 本レビューは機械的であり、人間による法解釈・目視確認ではない
  (legal review remains LEGAL_REVIEW_PENDING)。
