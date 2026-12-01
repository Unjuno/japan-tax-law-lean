# Adversarial review — batch 231

Mechanical (not human) re-extraction and cross-check of
LandValueTaxRuleArt3_6_2TeachingHours680 against the pinned source. Reproducible
from committed bytes; NOT a human legal review. No approval field recorded; legal
review stays LEGAL_REVIEW_PENDING.

### LandValueTaxRuleArt3_6_2TeachingHours680.lean — 地価税法施行規則 第三条 第六項 第二号

BY-DESIGN / 照合 (CI attestation + evidence wiring follow in separate commits).

- 一次資料: 地価税法施行規則 (law 403M50000040031), revision
  403M50000040031_20260401_508M60000040010.
- Source: data/raw/403M50000040031_20260401_508M60000040010.law.json.
- 独立再抽出: walked `law_full_text` to Article `Num=3`, `Paragraph#6`,
  `Item#2`; scoped article 6233 chars; needle occurs once. Sibling items 1/3–6
  and sibling paragraphs 1–5/7–15 are negative controls (no needle, no 六百八十).
- 数値: 「六百八十」 = 680 (`matched_spellings({680}, needle) ==
  {'680':['六百八十']}`, `source_literals_verified` True,
  `clause_correspondence({680}, …)` True). Sole substantive numeral in the cell.
- 計算: `qualifies h = 680 <= h` (「以上」 inclusive). Kernel-decided: 679 false,
  680 true, 681 true, 0 false. Each course track's hours are caller-established.
- Distinct from the sibling item-1 training-period module (TrainingPeriodOneYear).
- 独立仕様: specHours/specQualifies independent; agree* use `rfl`/`rw`.
- 判定 (H/T/D/C/U): H（一年の授業時間数が六百八十時間以上）, T（680, 六百八十,
  bytes pinned）, D（rfl / decide）, C（cell-unique needle、sibling negative、
  inclusive 境界、spec 独立性）, U（授業時間の定義・認定、課程区分、5(6)の他の
  号、地価税算定、他法・法的効果は非介入）。
- 本レビューは機械的であり、人間による法解釈・目視確認ではない
  (legal review remains LEGAL_REVIEW_PENDING)。
