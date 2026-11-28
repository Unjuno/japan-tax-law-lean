# Adversarial review — batch 337

Mechanical (not human) independent re-extraction of five dependency-free,
single-statutory-literal normative units from the pinned e-Gov snapshots of
地方税法 (law 325AC0000000226, revision 325AC0000000226_20261101_508AC0000000002).
No human legal approval is recorded here; every unit remains
`LEGAL_REVIEW_PENDING`.

The needles below were re-extracted independently from the primary sources
(一次資料) and matched verbatim against the pinned raw e-Gov JSON, scoped to the
cited article **and paragraph** of the named `source_path` — never accepted as
a number found merely somewhere in the whole law text. The queue records were
filtered with ONE mmap pass over `build/task_queue.json` (880270613 bytes;
40,104
`NOT_STARTED` records; 351 candidates cached under gitignored
`build/batch337_candidates.json`). Filtering kept law id in
{325AC0000000073, 325AC0000000226}, status `NOT_STARTED`, no dependencies,
verifiable kind, empty `unhandled_conditions`, exact coverage + unique ids,
a source path traversing MainProvision only (no 附則), short scoped text
(<300 chars), a threshold marker (以上 / 以下 / 超え / 以内 / をこえ) and a
kanji numeral >= 2. The candidate cache was built against the CURRENT tree, so
needles already modelled by earlier batches (including batch 335) were excluded.

Candidates that FAILED the mandatory pre-validation were REPLACED, never
promoted: 相続税法 art. 38/52 「十分の五以上」 (a 5/10 ratio, not a standalone
statutory literal), rate fragments containing 百分の/千分の or 「・」 decimals,
numeral-only asset counts, concealment/evasion penalty needles that are
near-duplicates (difflib ratio >= 0.85) of already modelled units, and needles
whose pinned article + paragraph does not contain exactly one verbatim hit.
Each finalised unit carries exactly one statutory literal (>= 2) in the
independent spec, attached to its threshold marker; whole needles are absent
from `JapanTaxLaw/*.lean`, the transcription checks, the check registry and the
durable pins (whole-needle search plus a difflib near-duplicate sweep, including
a pairwise sweep among the five picks).

Each candidate was then pre-validated by importing
`scripts/ci/generate_verification_evidence.py` (module import only, `main()`
NOT run), using `checks_by_module()` (665 modules at selection)
and `tq.build_tasks` for both laws (地方税法 38,410 tasks;
相続税法 2,775 tasks), and confirming verifiable kind,
empty `unhandled_conditions`, no UNRESOLVED unit, `clause_correspondence` True with basis
`spec numerals / rate ratio in clause`, unit text inside
`scoped_article_text(law, article, needles)`, coverage exact + unique ids, a
source path, SHA-256 pin, revision match, and verbatim law/revision/needle
presence in the article + paragraph of the raw JSON (one scoped hit). All five
units passed (`build/batch337_choose.out`, `MANDATORY_PREVALIDATION_ALL_OK True`;
`build/batch337_final_prevalidation.out`, `MANDATORY_PREVALIDATION_ALL_OK True`).
The generated Spec.lean files were re-checked so that statutory literals live
only inside `def specInScope` before the first `theorem ` marker, with an
independent formula (no implementation identifier), a universal axiom-free
bridge, a Decidable Bool mirror, and 5 distinct kernel-decided boundary
categories in every module. Units are genuine numeric thresholds, never
numeral-only matches; each has one spec literal >= 2 attached to its marker.
「以上」/「以下」/「以内」 are INCLUSIVE; 「を超える」/「超え」 are STRICT. No statutory
literal 1 is used as a threshold value in any spec (single spec literals:
10_000_000, 500_000, 1_000_000_000, 500_000, 2_500_000). The single-literal `百分のN` rule does not
apply to any of these units. All boundary examples are kernel-decided
(`by unfold ...; decide`, `by decide`), not asserted by prose.

**This document was produced mechanically by a script, not by a human reviewer.
It is a transcription/structure check only and is NOT legal approval.**

### LocalTax37TaxpayerIncomeUpTo10MInclusive.lean

独立再抽出（一次資料）による照合・判定。BY-DESIGN / CONFIRMED。
Mechanical (script-generated), not human; transcription/structure check only, NOT legal approval.

- H/T/D/C/U: H（ONLY the 千万円以下 (taxpayer's prior-year total income <= 10000000) INCLUSIVE ceiling of the 一万円 reduced 調整控除 branch for 老人控除対象配偶者 in 地方税法 art. 37(1) item (6)(ii). The 五十万円以上五十五万円未満 spouse-income condition, the 九百万円を超え九百五十万円以下 and 九百五十万円を超え千万円以下 brackets, the 三万円/二万円/一万円 deduction amounts and 他項他条項 are NOT MODELLED.）,
  T（scoped needle 照合 + transcription yield + kernel 境界5区分 + lake build）,
  D（BY-DESIGN / CONFIRMED — mechanical only）,
  C（当該条文の他の数値・算定式・他項他条項は非介入）,
  U（人間の法的レビューなし、当該期間の法的評価・他条項は未判定）。

- law `325AC0000000226` (地方税法), revision `325AC0000000226_20261101_508AC0000000002`,
  raw snapshot `data/raw/325AC0000000226_20261101_508AC0000000002.law.json`, SHA-256 pin `3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53`,
  article Num 37, paragraph 1 (本則),
  `LawBody[2]/MainProvision/MainProvision[1]/Article:37/Article#37/Paragraph#1/Item#1/Subitem1#1/TableStruct/Table/TableRow/TableColumn/Sentence#2`.

- Normative unit `NORM|62f3414f7682d8b84c47db16d54b6a74919ed728151516d94fdc947557767756` (kind CONDITION); dependency-free and `NOT_STARTED`.

- Needle 「（ｉｉ）　当該配偶者の前年の合計所得金額が五十万円以上五十五万円未満である場合　三万円（当該納税義務者の前年の合計所得金額が九百万円を超え九百五十万円以下である場合には二万円、当該納税義務者の前年の合計所得金額が九百五十万円を超え千万円以下である場合には一万円）」；
  ONLY the 千万円以下 (taxpayer's prior-year total income <= 10000000) INCLUSIVE ceiling of the 一万円 reduced 調整控除 branch for 老人控除対象配偶者 in 地方税法 art. 37(1) item (6)(ii). The 五十万円以上五十五万円未満 spouse-income condition, the 九百万円を超え九百五十万円以下 and 九百五十万円を超え千万円以下 brackets, the 三万円/二万円/一万円 deduction amounts and 他項他条項 are NOT MODELLED. The needle is verbatim and unique in the pinned article + paragraph
  of the raw snapshot (one scoped hit). Scope verification was scoped to the
  article + paragraph of the source path, not to the whole law text.

- Boundaries: inScopeBool 0 = true (zero), inScopeBool 1 = true (small_input), inScopeBool 9_999_999 = true (threshold_below), inScopeBool 10_000_000 = true (threshold_at (inclusive)), inScopeBool 10_000_001 = false (threshold_above) — 5 distinct categories, all kernel-decided.

- Independent spec states the boundary from statutory literals only
  (single literal 10_000_000, no impl identifier); universal axiom-free bridge
  (`agree_scope`) by `rfl`. Statutory literals live only in `def specInScope` before
  the first `theorem ` marker. 「千万円以下」 is INCLUSIVE (threshold itself qualifies).

### LocalTax72_49FalseReturnFineUpTo500KInclusive.lean

独立再抽出（一次資料）による照合・判定。BY-DESIGN / CONFIRMED。
Mechanical (script-generated), not human; transcription/structure check only, NOT legal approval.

- H/T/D/C/U: H（ONLY the 五十万円以下 (fine <= 500000) INCLUSIVE fine ceiling for filing a false 更正請求書 under 地方税法 art. 72_49(1). The 一年以下の拘禁刑 imprisonment limb, the 偽りの記載 conduct element and 他項他条項 are NOT MODELLED.）,
  T（scoped needle 照合 + transcription yield + kernel 境界5区分 + lake build）,
  D（BY-DESIGN / CONFIRMED — mechanical only）,
  C（当該条文の他の数値・算定式・他項他条項は非介入）,
  U（人間の法的レビューなし、当該期間の法的評価・他条項は未判定）。

- law `325AC0000000226` (地方税法), revision `325AC0000000226_20261101_508AC0000000002`,
  raw snapshot `data/raw/325AC0000000226_20261101_508AC0000000002.law.json`, SHA-256 pin `3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53`,
  article Num 72_49, paragraph 1 (本則),
  `LawBody[2]/MainProvision/MainProvision[1]/Article:72_49/Article#72_49/Paragraph#1/ParagraphSentence/Sentence#1`.

- Normative unit `NORM|e20bf30f3316b492c3f5e400c0c66213448a7d23abf994a7294f4ef50c764615` (kind REFERENCE); dependency-free and `NOT_STARTED`.

- Needle 「前条第五項に規定する更正請求書に偽りの記載をして関係道府県知事に提出したときは、その違反行為をした者は、一年以下の拘禁刑又は五十万円以下の罰金に処する。」；
  ONLY the 五十万円以下 (fine <= 500000) INCLUSIVE fine ceiling for filing a false 更正請求書 under 地方税法 art. 72_49(1). The 一年以下の拘禁刑 imprisonment limb, the 偽りの記載 conduct element and 他項他条項 are NOT MODELLED. The needle is verbatim and unique in the pinned article + paragraph
  of the raw snapshot (one scoped hit). Scope verification was scoped to the
  article + paragraph of the source path, not to the whole law text.

- Boundaries: inScopeBool 0 = true (zero), inScopeBool 1 = true (small_input), inScopeBool 499_999 = true (threshold_below), inScopeBool 500_000 = true (threshold_at (inclusive)), inScopeBool 500_001 = false (threshold_above) — 5 distinct categories, all kernel-decided.

- Independent spec states the boundary from statutory literals only
  (single literal 500_000, no impl identifier); universal axiom-free bridge
  (`agree_scope`) by `rfl`. Statutory literals live only in `def specInScope` before
  the first `theorem ` marker. 「五十万円以下」 is INCLUSIVE (threshold itself qualifies).

### LocalTax312CapitalOver1BStrict.lean

独立再抽出（一次資料）による照合・判定。BY-DESIGN / CONFIRMED。
Mechanical (script-generated), not human; transcription/structure check only, NOT legal approval.

- H/T/D/C/U: H（ONLY the 十億円を超える (capital > 1000000000) STRICT capital floor in the 均等割 table row 七 of 地方税法 art. 312(1). The 五十人以下 employee condition, the rate amounts, the adjacent 一億円を超え十億円以下 bracket and 他項他条項 are NOT MODELLED.）,
  T（scoped needle 照合 + transcription yield + kernel 境界5区分 + lake build）,
  D（BY-DESIGN / CONFIRMED — mechanical only）,
  C（当該条文の他の数値・算定式・他項他条項は非介入）,
  U（人間の法的レビューなし、当該期間の法的評価・他条項は未判定）。

- law `325AC0000000226` (地方税法), revision `325AC0000000226_20261101_508AC0000000002`,
  raw snapshot `data/raw/325AC0000000226_20261101_508AC0000000002.law.json`, SHA-256 pin `3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53`,
  article Num 312, paragraph 1 (本則),
  `LawBody[2]/MainProvision/MainProvision[2]/Article:312/Article#312/Paragraph#1/TableStruct/Table/TableRow/TableColumn/Sentence#1`.

- Normative unit `NORM|b225d375fed74a26efdb76fb14d9efd26b1d3821d60dbbfc082a90e34f3e0db9` (kind CONDITION); dependency-free and `NOT_STARTED`.

- Needle 「七　資本金等の額を有する法人で資本金等の額が十億円を超えるもののうち、従業者数の合計数が五十人以下であるもの」；
  ONLY the 十億円を超える (capital > 1000000000) STRICT capital floor in the 均等割 table row 七 of 地方税法 art. 312(1). The 五十人以下 employee condition, the rate amounts, the adjacent 一億円を超え十億円以下 bracket and 他項他条項 are NOT MODELLED. The needle is verbatim and unique in the pinned article + paragraph
  of the raw snapshot (one scoped hit). Scope verification was scoped to the
  article + paragraph of the source path, not to the whole law text.

- Boundaries: inScopeBool 0 = false (zero), inScopeBool 1 = false (small_input), inScopeBool 999_999_999 = false (threshold_below), inScopeBool 1_000_000_000 = false (threshold_at (exclusive)), inScopeBool 1_000_000_001 = true (threshold_above) — 5 distinct categories, all kernel-decided.

- Independent spec states the boundary from statutory literals only
  (single literal 1_000_000_000, no impl identifier); universal axiom-free bridge
  (`agree_scope`) by `rfl`. Statutory literals live only in `def specInScope` before
  the first `theorem ` marker. 「十億円を超える」 is STRICT (threshold itself does NOT qualify).

### LocalTax317_7FalseStatementFineUpTo500KInclusive.lean

独立再抽出（一次資料）による照合・判定。BY-DESIGN / CONFIRMED。
Mechanical (script-generated), not human; transcription/structure check only, NOT legal approval.

- H/T/D/C/U: H（ONLY the 五十万円以下 (fine <= 500000) INCLUSIVE fine ceiling for a false 給与支払報告書/公的年金等支払報告書 under 地方税法 art. 317_7(1). The 一年以下の拘禁刑 imprisonment limb, the filing/non-filing conduct elements and 他項他条項 are NOT MODELLED.）,
  T（scoped needle 照合 + transcription yield + kernel 境界5区分 + lake build）,
  D（BY-DESIGN / CONFIRMED — mechanical only）,
  C（当該条文の他の数値・算定式・他項他条項は非介入）,
  U（人間の法的レビューなし、当該期間の法的評価・他条項は未判定）。

- law `325AC0000000226` (地方税法), revision `325AC0000000226_20261101_508AC0000000002`,
  raw snapshot `data/raw/325AC0000000226_20261101_508AC0000000002.law.json`, SHA-256 pin `3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53`,
  article Num 317_7, paragraph 1 (本則),
  `LawBody[2]/MainProvision/MainProvision[2]/Article:317_7/Article#317_7/Paragraph#1/ParagraphSentence/Sentence#1`.

- Normative unit `NORM|a1b20eac520612c58579c14ce96a774987730fbb8f2f98756485795fd5a7fbb1` (kind REFERENCE); dependency-free and `NOT_STARTED`.

- Needle 「前条第一項から第四項までの規定により提出すべき給与支払報告書、届出書若しくは公的年金等支払報告書を提出しなかつたとき、又は虚偽の記載をした給与支払報告書、届出書若しくは公的年金等支払報告書を提出したときは、その違反行為をした者は、一年以下の拘禁刑又は五十万円以下の罰金に処する。」；
  ONLY the 五十万円以下 (fine <= 500000) INCLUSIVE fine ceiling for a false 給与支払報告書/公的年金等支払報告書 under 地方税法 art. 317_7(1). The 一年以下の拘禁刑 imprisonment limb, the filing/non-filing conduct elements and 他項他条項 are NOT MODELLED. The needle is verbatim and unique in the pinned article + paragraph
  of the raw snapshot (one scoped hit). Scope verification was scoped to the
  article + paragraph of the source path, not to the whole law text.

- Boundaries: inScopeBool 0 = true (zero), inScopeBool 1 = true (small_input), inScopeBool 499_999 = true (threshold_below), inScopeBool 500_000 = true (threshold_at (inclusive)), inScopeBool 500_001 = false (threshold_above) — 5 distinct categories, all kernel-decided.

- Independent spec states the boundary from statutory literals only
  (single literal 500_000, no impl identifier); universal axiom-free bridge
  (`agree_scope`) by `rfl`. Statutory literals live only in `def specInScope` before
  the first `theorem ` marker. 「五十万円以下」 is INCLUSIVE (threshold itself qualifies).

### LocalTax739_6EvasionFineUpTo2_5MInclusive.lean

独立再抽出（一次資料）による照合・判定。BY-DESIGN / CONFIRMED。
Mechanical (script-generated), not human; transcription/structure check only, NOT legal approval.

- H/T/D/C/U: H（ONLY the 二百五十万円以下 (fine <= 2500000) INCLUSIVE fine ceiling for concealing property to evade a 道府県民税 levy under 地方税法 art. 739_6(1). The 三年以下の拘禁刑 imprisonment limb, the 併科 clause, the conduct elements and 他項他条項 are NOT MODELLED.）,
  T（scoped needle 照合 + transcription yield + kernel 境界5区分 + lake build）,
  D（BY-DESIGN / CONFIRMED — mechanical only）,
  C（当該条文の他の数値・算定式・他項他条項は非介入）,
  U（人間の法的レビューなし、当該期間の法的評価・他条項は未判定）。

- law `325AC0000000226` (地方税法), revision `325AC0000000226_20261101_508AC0000000002`,
  raw snapshot `data/raw/325AC0000000226_20261101_508AC0000000002.law.json`, SHA-256 pin `3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53`,
  article Num 739_6, paragraph 1 (本則),
  `LawBody[2]/MainProvision/MainProvision[4]/Article:739_6/Article#739_6/Paragraph#1/ParagraphSentence/Sentence#1`.

- Normative unit `NORM|12084a885d2bfcc0a602ff611e27283b0acb2ef8d7989713e2222dfc676198a2` (kind READING); dependency-free and `NOT_STARTED`.

- Needle 「個人の道府県民税の納税者又は特別徴収義務者が前条第一項又は第二項（これらの規定を同条第八項において準用する場合を含む。以下この条において同じ。）の規定による滞納処分の執行を免れる目的でその財産を隠蔽し、損壊し、若しくは道府県及び市町村の不利益に処分し、その財産に係る負担を偽つて増加する行為をし、又はその現状を改変して、その財産の価額を減損し、若しくはその滞納処分に係る滞納処分費を増大させる行為をしたときは、その者は、三年以下の拘禁刑若しくは二百五十万円以下の罰金に処し、又はこ」；
  ONLY the 二百五十万円以下 (fine <= 2500000) INCLUSIVE fine ceiling for concealing property to evade a 道府県民税 levy under 地方税法 art. 739_6(1). The 三年以下の拘禁刑 imprisonment limb, the 併科 clause, the conduct elements and 他項他条項 are NOT MODELLED. The needle is verbatim and unique in the pinned article + paragraph
  of the raw snapshot (one scoped hit). Scope verification was scoped to the
  article + paragraph of the source path, not to the whole law text.

- Boundaries: inScopeBool 0 = true (zero), inScopeBool 1 = true (small_input), inScopeBool 2_499_999 = true (threshold_below), inScopeBool 2_500_000 = true (threshold_at (inclusive)), inScopeBool 2_500_001 = false (threshold_above) — 5 distinct categories, all kernel-decided.

- Independent spec states the boundary from statutory literals only
  (single literal 2_500_000, no impl identifier); universal axiom-free bridge
  (`agree_scope`) by `rfl`. Statutory literals live only in `def specInScope` before
  the first `theorem ` marker. 「二百五十万円以下」 is INCLUSIVE (threshold itself qualifies).

