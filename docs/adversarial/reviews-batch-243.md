# Adversarial review — batch 243

Mechanical (not human) re-extraction and cross-check of
LocalFuelGrantThousandTruncate against the pinned source. Reproducible from
committed bytes; NOT a human legal review. No approval field recorded; legal
review stays LEGAL_REVIEW_PENDING.

### LocalFuelGrantThousandTruncate.lean — 地方揮発油譲与税法施行規則 第五条

BY-DESIGN / 照合 (CI attestation + evidence wiring follow in separate commits).

- 一次資料: 地方揮発油譲与税法施行規則 (law 330AC0000000113), current enforced
  revision in INVENTORY. Article 5.
- 独立再抽出: current-queue scan; law in INVENTORY, absent from VE/pins/audit;
  deps empty, coverage exact+unique. Scoped article 149 chars, needle once.
- 数値: 「千」 = 1000 (`matched_spellings({1000}, needle) == {'1000':['千']}`);
  `clause_correspondence({1000}, …)` True. Single-band truncation, distinct from
  the two-band 500/1000 rounding modules.
- 計算: `truncate a = a - a % 1000`. Kernel-decided: 999→0, 1000→1000,
  1499→1000, 1500→1000. Adversarial note: a draft asserted 1500→1500; the Lean
  kernel rejected it and impl/test/spec were corrected to 1000.
- 独立仕様: specUnit/specTruncate independent; agree* use `rfl`/`rw`.
- 判定 (H/T/D/C/U): H（地方揮発油譲与税額の千円未満端数を控除）, T（1000, 千,
  bytes pinned）, D（rfl / decide）, C（scoped needle 一意、kernel-rejected
  反例、spec 独立性）, U（前三条の算定、譲与時期、他条・法的効果は非介入）。
- 本レビューは機械的であり、人間による法解釈・目視確認ではない
  (legal review remains LEGAL_REVIEW_PENDING)。
