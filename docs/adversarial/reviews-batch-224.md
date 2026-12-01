# Adversarial review — batch 224

Mechanical (not human) re-extraction and cross-check of
NuclearSiteLandOneYearWindow against the pinned source. Reproducible from
committed bytes; NOT a human legal review. No approval field recorded; legal
review stays LEGAL_REVIEW_PENDING.

### NuclearSiteLandOneYearWindow.lean — 原子力発電施設等立地地域振興特別措置法不均一課税省令 第一条 第一項 第二号

BY-DESIGN / 照合 (CI attestation + evidence wiring follow in separate commits).

- 一次資料: 原子力発電施設等立地地域の振興に関する特別措置法第十条の
  地方税の不均一課税に伴う措置が適用される場合等を定める省令
  (law 413M60000008054), revision 413M60000008054_20250401_507M60000008028.
- Source: data/raw/413M60000008054_20250401_507M60000008028.law.json.
- 独立再抽出: walked `law_full_text` to the MAIN Article `Num=1`,
  `Paragraph#1`, `Item#2`, `Column#2`; scoped article 1,242 chars; needle
  occurs once in the scoped article and once in the whole pinned law. Sibling
  items 1 (事業税) and 3 (固定資産税) are negative controls; the other
  一年以内 variants (二年/三年/半年/一年以上) are absent from the law.
- 数値: 「一」 = 1 (`int_to_kanji(1)=='一'`, `kanji_variants(1)=={'一'}`,
  `matched_spellings({1}, needle)=={'1':['一']}`); `clause_correspondence` True.
  The `一` in 不均一課税 is lexical, not a numeral.
- 計算: `eligibleLand p a s y = p <= a && a < s && s <= a + y`. The phrase
  「取得の日の翌日から起算して」 is a STRICT lower bound (start on acquisition
  day fails), 「一年以内」 an INCLUSIVE upper bound. Kernel-decided: pub>a
  false, same-day false, next-day true, at-one-year true, past false. The
  calendar conversion of 一年 to days is caller-established and out of scope.
- Distinct detail: strict lower + inclusive upper, unlike earlier one-year
  modules with only an upper bound.
- 独立仕様: specYear/specEligible independent; agree* use `rw`/`rfl`.
- 判定 (H/T/D/C/U): H（公示日以後の土地取得で取得翌日から一年以内に家屋建設着手）,
  T（1, 一, bytes pinned）, D（rfl / decide）, C（scoped needle 一意、sibling
  negative、strict/inclusive 境界、spec 独立性）, U（対象設備・設置者・公示日の
  定義、不均一税率・税基の決定、不動産取得税の算定、1号・3号、2条按分、暦換算、
  他法・法的効果は非介入）。
- 本レビューは機械的であり、人間による法解釈・目視確認ではない
  (legal review remains LEGAL_REVIEW_PENDING)。
