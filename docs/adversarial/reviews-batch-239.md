# Adversarial review — batch 239

Mechanical (not human) re-extraction and cross-check of MissingPersonOneYear
against the pinned source. Reproducible from committed bytes; NOT a human legal
review. No approval field recorded; legal review stays LEGAL_REVIEW_PENDING.

### MissingPersonOneYear.lean — law 325CO0000000245 第七条の二 第二号

BY-DESIGN / 照合 (CI attestation + evidence wiring follow in separate commits).

- 一次資料: law 325CO0000000245, current enforced revision in INVENTORY.
  Article 7_2, item 2.
- 独立再抽出: current-queue scan; law in INVENTORY, absent from VE/pins/audit;
  deps empty, coverage exact+unique. Scoped article 451 chars, needle once.
- 数値: 「一」 = 1 (`matched_spellings({1}, needle) == {'1':['一']}`);
  `clause_correspondence({1}, …)` True.
- 計算: `qualified years = 1 <= years` (「以上」 inclusive). Kernel-decided:
  0 false, 1 true, 2 true.
- 独立仕様: specYears/specQualified independent; agree* use `rfl`/`rw`.
- 判定 (H/T/D/C/U): H（危難が去つた後一年以上生死が明らかでない）, T（1, 一,
  bytes pinned）, D（rfl / decide）, C（scoped needle 一意、inclusive 境界、
  spec 独立性）, U（一号の分類、危難の定義、身分の効果、他条・法的効果は非介入）。
- 本レビューは機械的であり、人間による法解釈・目視確認ではない
  (legal review remains LEGAL_REVIEW_PENDING)。
