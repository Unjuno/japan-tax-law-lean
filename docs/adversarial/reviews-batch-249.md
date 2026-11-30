# Adversarial review — batch 249

Mechanical (not human) re-extraction and cross-check of
TreatyBenefitFilingTwoMonths against the pinned source. Reproducible from
committed bytes; NOT a human legal review. No approval field recorded; legal
review stays LEGAL_REVIEW_PENDING.

### TreatyBenefitFilingTwoMonths.lean — 租税条約等特例法施行規則 第九条の二

BY-DESIGN / 照合 (CI attestation + evidence wiring follow in separate commits).

- 一次資料: 租税条約等特例法施行規則 (law 344M50000048001), current enforced
  revision in INVENTORY. Article 9_2.
- 独立再抽出: current-queue scan; law in INVENTORY, absent from VE/pins/audit;
  deps empty, coverage exact+unique. Scoped article 4466 chars, needle once.
- 数値: 「二」 = 2 (`matched_spellings({2}, needle) == {'2':['二']}`);
  `clause_correspondence({2}, …)` True.
- 計算: `within2 months = months <= 2` (「以内」 inclusive). Kernel-decided:
  0/1/2 true, 3 false. Two-month filing window anchored at fiscal-year end,
  distinct from the other two-month modules by the qualifying-regime context.
- 独立仕様: specLimit/specWithin independent; agree* use `rfl`/`rw`.
- 判定 (H/T/D/C/U): H（事業年度終了翌日から二月以内に特例届出書等を提出）,
  T（2, 二, bytes pinned）, D（rfl / decide）, C（cell-unique needle in large
  article、inclusive 境界、spec 独立性）, U（特典適用要件、届出記載事項、
  確定申告済みの例外、他条・法的効果は非介入）。
- 本レビューは機械的であり、人間による法解釈・目視確認ではない
  (legal review remains LEGAL_REVIEW_PENDING)。
