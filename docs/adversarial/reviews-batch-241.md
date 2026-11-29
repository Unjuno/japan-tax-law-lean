# Adversarial review — batch 241

Mechanical (not human) re-extraction and cross-check of
TonnageTaxFilingDeadlineFiveDays against the pinned source. Reproducible from
committed bytes; NOT a human legal review. No approval field recorded; legal
review stays LEGAL_REVIEW_PENDING.

### TonnageTaxFilingDeadlineFiveDays.lean — とん税法施行規則 第五条

BY-DESIGN / 照合 (CI attestation + evidence wiring follow in separate commits).

- 一次資料: とん税法施行規則 (law 332AC0000000037), current enforced revision
  in INVENTORY. Article 5.
- 独立再抽出: current-queue scan excluding already-pinned laws; law in INVENTORY,
  absent from VE/pins/audit; deps empty, coverage exact+unique. Scoped article
  546 chars, needle once.
- 数値: 「五」 = 5 (`matched_spellings({5}, needle) == {'5':['五']}`);
  `clause_correspondence({5}, …)` True. The clause embeds 五日 twice as the
  same single rule (within-five-day departure and five-day cap).
- 計算: `filingDeadline d a = if d <= a+5 then d else a+5` = min(d, a+5).
  Kernel-decided: departure 12→12, 15→15 (at cap), 16→15 (after cap). This
  min-of-two-dates shape is distinct from the plain upper-bound deadlines.
- 独立仕様: specDays/specDeadline independent; agree* use `rfl`/`rw`.
- 判定 (H/T/D/C/U): H（出港時まで、五日以内に出港しなければ五日経過日までに申告納付）,
  T（5, 五, bytes pinned）, D（rfl / decide）, C（scoped needle 一意、
  min-of-two-dates 境界、spec 独立性）, U（申告記載事項、税額算定、税関手続、
  他条・法的効果は非介入）。
- 本レビューは機械的であり、人間による法解釈・目視確認ではない
  (legal review remains LEGAL_REVIEW_PENDING)。
