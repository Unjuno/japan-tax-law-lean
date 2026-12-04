# Adversarial review — batch 245

Mechanical (not human) re-extraction and cross-check of
MinisterOpinionThirtyDays against the pinned source. Reproducible from committed
bytes; NOT a human legal review. No approval field recorded; legal review stays
LEGAL_REVIEW_PENDING.

### MinisterOpinionThirtyDays.lean — law 335AC0000000036 第七条の七 第二項

BY-DESIGN / 照合 (CI attestation + evidence wiring follow in separate commits).

- 一次資料: law 335AC0000000036, current enforced revision in INVENTORY.
  Article 7_7 Paragraph 2.
- 独立再抽出: current-queue scan; law in INVENTORY, absent from VE/pins/audit;
  deps empty, coverage exact+unique. Scoped article 2259 chars, needle once.
- 数値: 「三十」 = 30 (`matched_spellings({30}, needle) == {'30':['三十']}`);
  `clause_correspondence({30}, …)` True.
- 計算: `within30 d = d <= 30` (「以内」 inclusive). Kernel-decided:
  0/29/30 true, 31 false. The 正当な理由 carve-out is recorded, not modelled.
- 独立仕様: specLimit/specWithin independent; agree* use `rfl`/`rw`.
- 判定 (H/T/D/C/U): H（意見を求められた日から三十日以内に書面で意見）,
  T（30, 三十, bytes pinned）, D（rfl / decide）, C（scoped needle 一意、
  inclusive 境界、spec 独立性）, U（意見の内容、省庁の特定、正当な理由の
  判断、他条・法的効果は非介入）。
- 本レビューは機械的であり、人間による法解釈・目視確認ではない
  (legal review remains LEGAL_REVIEW_PENDING)。
