# Adversarial review — batch 229

Mechanical (not human) re-extraction and cross-check of
WeldedJointAntidumpingRate against the pinned source. Reproducible from
committed bytes; NOT a human legal review. No approval field recorded; legal
review stays LEGAL_REVIEW_PENDING.

### WeldedJointAntidumpingRate.lean — 炭素鋼製突合せ溶接式継手不当廉売関税政令 第二条 第一項

BY-DESIGN / 照合 (CI attestation + evidence wiring follow in separate commits).

- 一次資料: 炭素鋼製突合せ溶接式継手に課する不当廉売関税に関する政令
  (law 429CO0000000324), revision 429CO0000000324_20180331_430CO0000000121.
- Source: data/raw/429CO0000000324_20180331_430CO0000000121.law.json.
- 独立再抽出: walked `law_full_text` to Article `Num=2` (税率), `Paragraph#1`;
  scoped article 158 chars; needle verbatim after whitespace normalization.
  Sibling art. 1 does not contain the needle, nor does the sibling unit's text
  appear in art. 2 (two-sided negative control).
- 数値: three decimal-kanji literals forming ONE rate rule — 六十九・二 = 692,
  四十一・八 = 418 (TK producer exception), 五十七・三 = 573, each per-mille;
  `matched_spellings` and `source_literals_verified` True; off-by-one spellings
  (69.3 / 57.4) absent. The research summary's initial transcription of the
  clause had two minor errors (仮定/暫定, ＴＫ space); the pin uses the exact
  queue text, verified via `core.norm`.
- 計算: total function on (origin, producer): Korea+TK→418, Korea other→692,
  China→573. Kernel-decided for all four combinations. Exact rational
  per-mille, no rounding.
- Distinct pattern: origin+producer exception rate selection with decimal-kanji
  percentages; no existing module covers 69.2/41.8/57.3.
- 独立仕様: specKorea/specTk/specChina independent; agree* use `rfl`.
- 判定 (H/T/D/C/U): H（韓国69.2%、TK41.8%、中国57.3%の税率選択）,
  T（692,418,573, 六十九・二 etc., bytes pinned）, D（rfl / decide）,
  C（scoped needle 一意、sibling negative、4通り選択、spec 独立性）, U（貨物定義、
  TK 社の同一性、他条、他法・法的効果は非介入）。
- 本レビューは機械的であり、人間による法解釈・目視確認ではない
  (legal review remains LEGAL_REVIEW_PENDING)。
