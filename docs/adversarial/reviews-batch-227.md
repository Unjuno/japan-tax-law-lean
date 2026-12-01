# Adversarial review — batch 227

Mechanical (not human) re-extraction and cross-check of
OkinawaFacilityCostExceeds50M against the pinned source. Reproducible from
committed bytes; NOT a human legal review. No approval field recorded; legal
review stays LEGAL_REVIEW_PENDING.

### OkinawaFacilityCostExceeds50M.lean — 沖縄振興開発特別措置法不均一課税省令 第三条 第二項 第一号 イ

BY-DESIGN / 照合 (CI attestation + evidence wiring follow in separate commits).

- 一次資料: 沖縄振興開発特別措置法第十五条等の地方税の課税免除又は不均一
  課税に伴う措置が適用される場合を定める省令 (law 404M50000008008), revision
  404M50000008008_20020301_414M60000008019.
- Source: data/raw/404M50000008008_20020301_414M60000008019.law.json.
- 独立再抽出: walked `law_full_text` to the MAIN Article `Num=3`,
  `Paragraph#2`, `Item#1`, `Subitem イ`; scoped article 3439 chars; short needle
  occurs once. Sibling `ロ` (1/2 floor-area test) is in the same scoped article
  but contains no 五千万 and no target needle; art. 2 also negative.
- 数値: 「五千万」 = 50000000 (`matched_spellings({50000000}, scoped) ==
  {'50000000':['五千万']}`, `source_literals_verified` True,
  `clause_correspondence` True). Other kanji numerals in the clause are article
  cross-references, not the statutory rule.
- 計算: `exceeds50M totalCost = 50000000 < totalCost` (「超える」 strict).
  Kernel-decided: 49999999 false, 50000000 false, 50000001 true, 100000000 true.
  This is a DISQUALIFYING EXCEPTION (preferential treatment fails above threshold).
- Caveat: aggregate monetary thresholds exist for other statutes; this is a
  distinct law/revision/cell pin, not a novelty claim.
- 独立仕様: specThreshold/specExceeds independent; agree* use `rw`/`rfl`.
- 判定 (H/T/D/C/U): H（対象施設用減価償却資産の取得価額合計が五千万円超え）,
  T（50000000, 五千万, bytes pinned）, D（rfl / decide）, C（scoped needle 一意、
  sibling ロ negative、strict 境界、spec 独立性）, U（資産区分、1/2 床面積比、
  施設定義、税率、申請、施行日、他条・法的効果は非介入）。
- 本レビューは機械的であり、人間による法解釈・目視確認ではない
  (legal review remains LEGAL_REVIEW_PENDING)。
