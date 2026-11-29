# Adversarial review — batch 240

Mechanical (not human) re-extraction and cross-check of PaymentDemandFiftyDays
against the pinned source. Reproducible from committed bytes; NOT a human legal
review. No approval field recorded; legal review stays LEGAL_REVIEW_PENDING.

### PaymentDemandFiftyDays.lean — law 334AC0000000147 第三十二条

BY-DESIGN / 照合 (CI attestation + evidence wiring follow in separate commits).

- 一次資料: law 334AC0000000147, current enforced revision in INVENTORY.
  Article 32.
- 独立再抽出: current-queue scan excluding already-pinned laws; law in INVENTORY,
  absent from VE/pins/audit; deps empty, coverage exact+unique. Scoped article
  549 chars, needle once.
- 数値: 「五十」 = 50 (`matched_spellings({50}, needle) == {'50':['五十']}`);
  `clause_correspondence({50}, …)` True.
- 計算: `within50 d = d <= 50` (「以内」 inclusive). Kernel-decided:
  0/49/50 true, 51 false. The 別段の定め carve-out is recorded, not modelled.
- 独立仕様: specLimit/specWithin independent; agree* use `rfl`/`rw`.
- 判定 (H/T/D/C/U): H（納付催告書は納付期限から五十日以内に発する）,
  T（50, 五十, bytes pinned）, D（rfl / decide）, C（scoped needle 一意、
  inclusive 境界、spec 独立性）, U（別段の定め、催告の内容・手続、他条・法的
  効果は非介入）。
- 本レビューは機械的であり、人間による法解釈・目視確認ではない
  (legal review remains LEGAL_REVIEW_PENDING)。
