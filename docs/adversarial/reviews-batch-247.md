# Adversarial review — batch 247

Mechanical (not human) re-extraction and cross-check of
LpgDocSubmissionThreeMonths against the pinned source. Reproducible from
committed bytes; NOT a human legal review. No approval field recorded; legal
review stays LEGAL_REVIEW_PENDING.

### LpgDocSubmissionThreeMonths.lean — law 340AC0000000156 第十二条

BY-DESIGN / 照合 (CI attestation + evidence wiring follow in separate commits).

- 一次資料: law 340AC0000000156, current enforced revision in INVENTORY.
  Article 12.
- 独立再抽出: current-queue scan; law in INVENTORY, absent from VE/pins/audit;
  deps empty, coverage exact+unique. Scoped article 1332 chars, needle once.
- 数値: 「三」 = 3 (`matched_spellings({3}, needle) == {'3':['三']}`);
  `clause_correspondence({3}, …)` True.
- 計算: `within3 months = months <= 3` (「以内」 inclusive). Kernel-decided:
  0/2/3 true, 4 false. Three-month window, distinct from the 1/2/6-month
  windows already pinned.
- 独立仕様: specLimit/specWithin independent; agree* use `rfl`/`rw`.
- 判定 (H/T/D/C/U): H（書類を申告書提出期限から三月以内に提出する予定）,
  T（3, 三, bytes pinned）, D（rfl / decide）, C（scoped needle 一意、
  inclusive 境界、spec 独立性）, U（書類の区分、政令の手続、届出の効果、
  他条・法的効果は非介入）。
- 本レビューは機械的であり、人間による法解釈・目視確認ではない
  (legal review remains LEGAL_REVIEW_PENDING)。
