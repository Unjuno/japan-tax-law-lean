# Adversarial review — batch 252

Mechanical (not human) re-extraction and cross-check of
ContractChangeLastIfTwice against the pinned source. Reproducible from committed
bytes; NOT a human legal review. No approval field recorded; legal review stays
LEGAL_REVIEW_PENDING.

### ContractChangeLastIfTwice.lean — law 325M50000040017 第三十条

BY-DESIGN / 照合 (CI attestation + evidence wiring follow in separate commits).

- 一次資料: law 325M50000040017, current enforced revision in INVENTORY.
  Article 30.
- 独立再抽出: current-queue scan; law in INVENTORY, absent from VE/pins/audit;
  deps empty, coverage exact+unique. Scoped article 6705 chars, needle once.
- 数値: 「二」 = 2 (`matched_spellings({2}, needle) == {'2':['二']}`);
  `clause_correspondence({2}, …)` True.
- 計算: `selectChange changes = if 2 <= length then getLast? else head?` —
  count-threshold selector picking the LAST change when two or more occurred.
  Kernel-decided: [7]→7, [7,9]→9, [7,9,11]→11, []→none. Adversarial note: the
  Lean kernel rejected the initial `List.getFirst?` (no such field); corrected
  to `head?`.
- 独立仕様: specThreshold/specSelect independent; agree* use `rfl`/`rw`.
- 判定 (H/T/D/C/U): H（契約者変更が二回以上なら最後の変更を採用）, T（2, 二,
  bytes pinned）, D（rfl / decide）, C（cell-unique needle in large article、
  count-threshold 選択、kernel-rejected API、spec 独立性）, U（氏名・住所の
  定義、契約の特定、税処理、他条・法的効果は非介入）。
- 本レビューは機械的であり、人間による法解釈・目視確認ではない
  (legal review remains LEGAL_REVIEW_PENDING)。
