# Adversarial review — batch 238

Mechanical (not human) re-extraction and cross-check of PaymentCapFiftyPercent
against the pinned source. Reproducible from committed bytes; NOT a human legal
review. No approval field recorded; legal review stays LEGAL_REVIEW_PENDING.

### PaymentCapFiftyPercent.lean — law 328CO0000000407 第三十一条 但し書

BY-DESIGN / 照合 (CI attestation + evidence wiring follow in separate commits).

- 一次資料: law 328CO0000000407, current enforced revision in INVENTORY.
  Article 31 proviso.
- 独立再抽出: current-queue scan; law in INVENTORY, absent from VE/pins/audit;
  deps empty, coverage exact+unique. Scoped article 692 chars, needle once.
- 数値: 「百」 = 100 (percentage base), 「五十」 = 50 (cap);
  `matched_spellings({50,100}, text)` = {'50':['五十'],'100':['百']};
  `clause_correspondence({50,100}, …)` True.
- 計算: `withinCap amount tax = 100*amount <= 50*tax` — exact 50% cap via
  cross-multiplication, inclusive (「こえてはならない」). Kernel-decided:
  (50,100) true, (51,100) false, (0,100) true, (100,100) false.
- 独立仕様: specBase/specCap/specWithin independent; agree* use `rfl`/`rw`.
- 判定 (H/T/D/C/U): H（納付税額の百分の五十をこえる金額は認めない）,
  T（100, 50, 百, 五十, bytes pinned）, D（rfl / decide on cross-products）,
  C（scoped needle 一意、50% 境界、spec 独立性）, U（税額算定、他条・法的効果は
  非介入）。
- 本レビューは機械的であり、人間による法解釈・目視確認ではない
  (legal review remains LEGAL_REVIEW_PENDING)。
