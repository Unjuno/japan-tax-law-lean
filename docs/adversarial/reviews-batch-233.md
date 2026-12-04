# Adversarial review — batch 233

Mechanical (not human) re-extraction and cross-check of LocalGrantReviewThirtyDays
against the pinned source. Reproducible from committed bytes; NOT a human legal
review. No approval field recorded; legal review stays LEGAL_REVIEW_PENDING.

### LocalGrantReviewThirtyDays.lean — 地方交付税法 第十八条 第一項

BY-DESIGN / 照合 (CI attestation + evidence wiring follow in separate commits).

- 一次資料: 地方交付税法 (law 325AC0000000211), current enforced revision in
  data/INVENTORY.json.
- Source: pinned raw snapshot from INVENTORY.
- 独立再抽出: the research subagent's initial choice (国有財産特別措置法 art.3
  五割) was rejected because that law is absent from the current INVENTORY —
  a stale-queue selection. Fresh queue scan produced this unit: scoped article
  330 chars, needle occurs once, law present in inventory, not in VE/pins/audit.
- 数値: 「三十」 = 30 (`matched_spellings({30}, text) == {'30':['三十']}`);
  `clause_correspondence({30}, …)` True.
- 計算: `within30 d = d <= 30` (「以内」 inclusive). Kernel-decided: 0/29/30 true,
  31 false.
- 独立仕様: specLimit/specWithin independent; agree* use `rfl`/`rw`.
- 判定 (H/T/D/C/U): H（審査申立て日から三十日以内に審査・通知）, T（30, 三十,
  bytes pinned）, D（rfl / decide）, C（scoped needle 一意、inclusive 境界、
  spec 独立性）, U（審査の実質基準、異議手続、他項・他条、暦規則・法的効果は
  非介入）。
- 本レビューは機械的であり、人間による法解釈・目視確認ではない
  (legal review remains LEGAL_REVIEW_PENDING)。
