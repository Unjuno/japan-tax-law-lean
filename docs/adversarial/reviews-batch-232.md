# Adversarial review — batch 232

Mechanical (not human) re-extraction and cross-check of
FukushimaCertifiedLandWindow1Y against the pinned source. Reproducible from
committed bytes; NOT a human legal review. No approval field recorded; legal
review stays LEGAL_REVIEW_PENDING.

### FukushimaCertifiedLandWindow1Y.lean — 福島復興再生特別措置法不均一課税省令 第一条 第一項 第二号

BY-DESIGN / 照合 (CI attestation + evidence wiring follow in separate commits).

- 一次資料: 福島復興再生特別措置法第二十六条等の地方税の課税免除又は不均一
  課税に伴う措置が適用される場合等を定める省令 (law 425M60000008049),
  revision 425M60000008049_20260401_508M60000008052.
- Source: data/raw/425M60000008049_20260401_508M60000008052.law.json.
- 独立再抽出: walked `law_full_text` to Article `Num=1`, `Paragraph#1`, `Item#2`,
  `Column#2`; scoped article 887 chars; the FULL cell text is the needle — the
  short `一年以内` occurs 4 times in the law and once in sibling item 3, so only
  the full cell text is an unambiguous anchor. Sibling items 1/3 and articles
  2–5 plus supplementary provisions are negative controls for the full needle.
- 数値: 「一」 = 1 (`int_to_kanji(1)=='一'`, `matched_spellings({1}, needle)
  == {'1':['一']}`, `clause_correspondence` True). No article/fiscal label is
  the operative numeral.
- 計算: `eligibleLand s a st d = s <= a && a < st && st <= a + d` — submission
  gate (提出日以後 inclusive), strict lower (取得の日の翌日から起算), inclusive
  upper (一年以内). Kernel-decided: submit>a false, same-day false, next-day
  true, at-one-year true, past false. Distinct from the two-date
  `NuclearSiteLandOneYearWindow` by the extra submission gate.
- 独立仕様: specYear/specEligible independent; agree* use `rfl`.
- 判定 (H/T/D/C/U): H（提出日以後の土地取得で取得翌日から一年以内に家屋建設着手）,
  T（1, 一, bytes pinned）, D（rfl / decide）, C（full-cell needle 一意、
  sibling negative、3重境界、spec 独立性）, U（対象認定事業者の定義、課税免除・
  不均一課税の算定、1号・3号、2〜5条、附則、暦換算・法的効果は非介入）。
- 本レビューは機械的であり、人間による法解釈・目視確認ではない
  (legal review remains LEGAL_REVIEW_PENDING)。
