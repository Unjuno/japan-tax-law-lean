# Adversarial review — batch 251

Mechanical (not human) re-extraction and cross-check of
TobaccoStorageFilingOneMonth against the pinned source. Reproducible from
committed bytes; NOT a human legal review. No approval field recorded; legal
review stays LEGAL_REVIEW_PENDING.

### TobaccoStorageFilingOneMonth.lean — law 359AC0000000072 附則第七条

BY-DESIGN / 照合 (CI attestation + evidence wiring follow in separate commits).

- 一次資料: law 359AC0000000072, current enforced revision in INVENTORY.
  The clause lives in the SUPPLEMENTARY article Num=7 (not the main 第七条,
  whose 162-char text lacks the needle). Adversarial note: the initial `article`
  check failed with 868/869 because the audit's article walker covers only main
  provisions; it was switched to `file` kind (whole-law needle, count 1) and
  the pin's source_path corrected. Recorded rather than hidden.
- 独立再抽出: law in INVENTORY, absent from VE/pins/audit; deps empty,
  coverage exact+unique. Scoped article 860 chars, needle once.
- 数値: 「一」 = 1 (`matched_spellings({1}, needle) == {'1':['一']}`);
  `clause_correspondence({1}, …)` True.
- 計算: `within1 months = months <= 1` (「以内」 inclusive). Kernel-decided:
  0/1 true, 2 false.
- 独立仕様: specLimit/specWithin independent; agree* use `rfl`/`rw`.
- 判定 (H/T/D/C/U): H（施行日から一月以内に貯蔵場所ごとの申告書を提出）,
  T（1, 一, bytes pinned）, D（rfl / decide）, C（whole-law-unique needle、
  inclusive 境界、spec 独立性）, U（たばこ区分、申告事項、施行日の認定、
  他条・法的効果は非介入）。
- 本レビューは機械的であり、人間による法解釈・目視確認ではない
  (legal review remains LEGAL_REVIEW_PENDING)。
