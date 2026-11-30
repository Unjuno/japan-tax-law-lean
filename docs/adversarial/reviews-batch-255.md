# Adversarial review — batch 255

Mechanical (not human) re-extraction and cross-check of
PetroleumExtractionDocThreeMonths against the pinned source. Reproducible from
committed bytes; NOT a human legal review. No approval field recorded; legal
review stays LEGAL_REVIEW_PENDING.

### PetroleumExtractionDocThreeMonths.lean — law 353AC0000000025 第十条

BY-DESIGN / 照合 (CI attestation + evidence wiring follow in separate commits).

- 一次資料: law 353AC0000000025, current enforced revision in INVENTORY.
  Article 10 (第十条), Paragraph 3, Item 1.
- Adversarial note: the initial transcription check used 第十二条 (a misread);
  the audit failed 869/870. Re-extraction showed the full needle lives only in
  Article 10 (1762 chars), and the queue's `source_path` confirms `Article:10`.
  The check and pin were corrected to 第十条 and the audit then passed 870/870.
  Recorded rather than hidden.
- 独立再抽出: law in INVENTORY, absent from VE/pins/audit; deps empty,
  coverage exact+unique. Needle occurs once in the scoped article.
- 数値: 「三」 = 3 (`matched_spellings({3}, needle) == {'3':['三']}`);
  `clause_correspondence({3}, …)` True.
- 計算: `within3 months = months <= 3` (「以内」 inclusive). Kernel-decided:
  0/2/3 true, 4 false.
- 独立仕様: specLimit/specWithin independent; agree* use `rfl`/`rw`.
- 判定 (H/T/D/C/U): H（申告書提出期限から三月以内に提出する予定日を届け出る）,
  T（3, 三, bytes pinned）, D（rfl / decide）, C（audit-caught article
  correction、cell-unique needle、inclusive 境界、spec 独立性）, U（書類の
  区分、政令の手続、納税者区分、他条・法的効果は非介入）。
- 本レビューは機械的であり、人間による法解釈・目視確認ではない
  (legal review remains LEGAL_REVIEW_PENDING)。
