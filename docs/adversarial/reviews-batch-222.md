# Adversarial review — batch 222

Mechanical (not human) re-extraction and cross-check of
AviationFuelGrantHalfFloor against the pinned source. Reproducible from
committed bytes; NOT a human legal review. No approval field recorded; legal
review stays LEGAL_REVIEW_PENDING.

### AviationFuelGrantHalfFloor.lean — 航空機燃料譲与税法施行規則 第一条 第二項

BY-DESIGN / 照合 (CI attestation + evidence wiring follow in separate commits).

- 一次資料: 航空機燃料譲与税法施行規則 (law 347M50000008026), revision
  347M50000008026_20250905_507M60000008091.
- Source: data/raw/347M50000008026_20250905_507M60000008091.law.json.
- 独立再抽出: walked `law_full_text` to the MAIN Article `Num=1`,
  `Paragraph#2`; scoped article 1,006 chars; needle occurs once. Sibling
  articles 2/3/4/4_2/5/6/8 and sibling paragraphs 1/3/4/5 are negative controls
  (no needle). The whole-law hit exists only because article 1 contains it.
- 数値: 「二」 = 2 (`kanji_variants(2) == ['二']`,
  `matched_spellings({2}, scoped) == {'2':['二']}`);
  `clause_correspondence({2}, needle, [needle], scoped)` True. The one-half rule
  is the sole statutory number in paragraph 2 (topics: 1/2 only).
- 計算: `allocation p t = if 2*p < t then t/2 else p` — an allocation FLOOR
  overriding the default pro-rata result (「同項の規定にかかわらず」).
  Kernel-decided: (4,10)→5, (5,10)→5, (6,10)→6, (5,11)→5, (6,11)→6, (0,10)→5.
  Cross-multiplication avoids fractional comparison; odd T uses Nat floor
  division, recorded explicitly rather than silently.
- Distinct pattern: minimum-allocation floor, not a subtraction clamp or cap.
- 独立仕様: specDen/specFloor independent; agree* use `rw`/`rfl`.
- 判定 (H/T/D/C/U): H（按分重量が延べ重量の二分の一未満なら二分の一を按分延べ重量とする）,
  T（2, 二, bytes pinned）, D（rfl / decide）, C（scoped needle 一意、sibling
  negative、floor 境界・奇数 T、spec 独立性）, U（1項の按分算定式、延べ重量の
  定義・測定、国内航空、空港所在地、2項第3文の残り半分、4項、他法・法的効果は
  非介入）。
- 本レビューは機械的であり、人間による法解釈・目視確認ではない
  (legal review remains LEGAL_REVIEW_PENDING)。
