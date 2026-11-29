# Adversarial review — batch 375

Mechanical (not human) independent re-extraction of five dependency-free,
single-statutory-literal normative units from the pinned e-Gov snapshot of
地方税法 (law 325AC0000000226, revision 325AC0000000226_20261101_508AC0000000002).
No human legal approval is recorded here; every unit remains
`LEGAL_REVIEW_PENDING`.

The needles below were re-extracted independently from the primary sources
(一次資料) and matched verbatim against the pinned raw e-Gov JSON, scoped to the
cited article **and paragraph** of the named `source_path` — never accepted as
a number found merely somewhere in the whole law text. The queue records were
filtered with ONE mmap pass of `build/batch375_candidates.py` over
`build/task_queue.json` (880264737 bytes;
39,878
`NOT_STARTED` records; 305 narrow candidates and
441 eligible superset tasks cached under gitignored
`build/batch375_candidates.json` / `build/batch375_wide.json`). Filtering kept law id in
{325AC0000000073, 325AC0000000226}, status `NOT_STARTED`, no dependencies,
verifiable kind, empty `unhandled_conditions`, exact coverage + unique ids,
a source path traversing MainProvision only (no 附則), short scoped text
(<800 chars), a threshold marker (以上 / 以下 / 超え / 以内 / をこえ) and a
single kanji numeral >= 2. The caches were built against the CURRENT tree, so needles
already modelled by earlier batches (through batch 374) were excluded. Every
wide-cache entry was itself filtered to `NOT_STARTED` by that single mmap pass;
no second queue read was performed.

Candidates that FAILED the mandatory pre-validation were REPLACED, never
promoted. The 相続税法 narrow set contributed 27 not-modelled candidates but
none with a single kanji numeral >= 2 threshold (its 「以下」 clauses carry
rates or multiple numerals). The 地方税法 narrow set contributed 237 not-modelled
candidates, 21 with a single kanji numeral >= 2 threshold; these were superseded
by the wider cached miner because many were 「・」 decimal fractions (art. 448
「〇二／〇五／〇九リットル」, where a mined numeral is only a fragment of a sub-one
threshold), `百分のN` rates, or penalty templates already modelled verbatim (or
as a substring of a modelled needle) in the current tree. The broader
`build/batch375_mine_all.py` pass produced 281 needles over 93 distinct
article+paragraphs. Every needle already present in a module header, every
「・」 decimal (including ALL art. 448 STRICT 「〇二／〇九リットルを超える」 fragments,
whose literal is a sub-one decimal, not an integer 2 or 9), every threshold
carrying the statutory literal 1 (「一年以下の拘禁刑」), every identical trimmed
needle, and every needle whose difflib ratio against an existing needle reached
0.85 was rejected. The pre-validation guard on non-threshold residue was relaxed
from 8 to 5 characters so short but genuine verbatim thresholds such as
「三年以下の拘禁刑若し」 and 「三百万円以下の部分に相当」 could be considered; every
other gate (verbatim scoped article + paragraph, clause correspondence, single
literal >= 2, no rate, near-duplicate < 0.85) was still enforced.
Only 地方税法 appeared in the fresh wide set, so all five finalised units come
from 地方税法. Of 163 needle/unit pairs that passed all gates, the
five finalised units were selected for distinct articles, distinct needles,
low pairwise similarity, diverse statutory literals, and clean clause windows.
Every surviving STRICT candidate was an art. 448 decimal fragment and was
rejected, so all five finalised units are INCLUSIVE 「以下」 thresholds with five
different statutory literals (3, 300000, 500000, 3000000 and 5000000). A difflib near-duplicate sweep of every final needle
against all modelled needles AND pairwise among the five picks is below 0.85 in
every case (maximum pairwise ratio 0.6, between the art. 191
「をした者は、三十万円以下の罰金」 and art. 71_42
「刑又は五十万円以下の罰金に処す」 windows — different articles, different subjects
and different thresholds). All five picks are distinct queue units with distinct
ids and distinct articles (701_66, 701_61, 191, 292, 71_42).

Each candidate was then pre-validated by importing
`scripts/ci/generate_verification_evidence.py` (module import only, `main()`
NOT run), using `checks_by_module()` (760 modules at selection)
and `tq.build_tasks` for 地方税法 (38,410 tasks)
and 相続税法 (2,775 tasks), and confirming verifiable kind,
empty `unhandled_conditions`, no UNRESOLVED unit, `clause_correspondence` True with basis
`spec numerals / rate ratio in clause`, unit text inside
`scoped_article_text(law, article, needles)`, coverage exact + unique ids, a
MainProvision-only source path, SHA-256 pin, revision match, and verbatim
law/revision/needle presence in the article + paragraph of the raw JSON. All five
units passed (`build/batch375_pick.log`, `MANDATORY_PREVALIDATION_ALL_OK True`),
and the generated modules were re-checked by the same module import
(`build/batch375_final_prevalidation.out`, `MANDATORY_PREVALIDATION_ALL_OK True`,
765 modules at final check).
The generated Spec.lean files were re-checked so that statutory literals live
only inside `def specInScope` before the first `theorem ` marker, with an
independent formula (no implementation identifier), a universal axiom-free
bridge, a Decidable Bool mirror, and 5 distinct kernel-decided boundary
categories in every module. Units are genuine numeric thresholds, never
numeral-only matches; each has one spec literal >= 2 attached to its marker.
「以上」/「以下」/「以内」 are INCLUSIVE; 「を超える」/「超え」 are STRICT. No statutory
literal 1 is used as a threshold value in any spec (single spec literals:
3, 3_000_000, 300_000, 5_000_000, 500_000). The single-literal `百分のN` rule does not
apply to any of these units. All boundary examples are
kernel-decided (`by unfold ...; decide`, `by decide`), not asserted by prose.
`python scripts/ci/generate_umbrella.py` reported
`wrote 2925 unique imports from 2925 modules`, `--check` reported
`umbrella canonical: OK expected=2925 actual=2925 duplicates=0`, and
`lake.exe build` completed successfully (2928 jobs). The transcription audit
passed 930/930 checks with exit code 0 (5 new scoped yields in
`scripts/ci/transcription_audit.py` and 5 registry entries).

**This document was produced mechanically by a script, not by a human reviewer.
It is a transcription/structure check only and is NOT legal approval.**

### LocalTax701_66ThreeInclusive.lean

独立再抽出（一次資料）による照合・判定。BY-DESIGN / CONFIRMED。
Mechanical (script-generated), not human; transcription/structure check only, NOT legal approval.

- H/T/D/C/U: H（ONLY the 三年以下 INCLUSIVE ceiling on the 拘禁刑 (imprisonment for at most three years) in 地方税法 art. 701_66(1). The 罰金 ceiling, the 滞納処分執行免避行為の構成要件 and 他項他条項 are NOT MODELLED.）,
  T（scoped needle 照合 + transcription yield + kernel 境界5区分 + lake build）,
  D（BY-DESIGN / CONFIRMED — mechanical only）,
  C（当該条文の他の数値・算定式・他項他条項は非介入）,
  U（人間の法的レビューなし、当該期間の法的評価・他条項は未判定）。

- law `325AC0000000226` (地方税法), revision `325AC0000000226_20261101_508AC0000000002`,
  raw snapshot `data/raw/325AC0000000226_20261101_508AC0000000002.law.json`, SHA-256 pin `3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53`,
  article Num 701_66, paragraph 1 (本則),
  `LawBody[2]/MainProvision/MainProvision[3]/Article:701_66/Article#701_66/Paragraph#1/ParagraphSentence/Sentence#1`.

- Normative unit `NORM|716867d04484167083e51791dae1d7f1a8d4f9b6e8b05214eb05e4a2a46b3d79` (kind CONDITION); dependency-free and `NOT_STARTED`.

- Needle 「三年以下の拘禁刑若し」；
  ONLY the 三年以下 INCLUSIVE ceiling on the 拘禁刑 (imprisonment for at most three years) in 地方税法 art. 701_66(1). The 罰金 ceiling, the 滞納処分執行免避行為の構成要件 and 他項他条項 are NOT MODELLED. The needle is verbatim inside the pinned article + paragraph
  of the raw snapshot (verbatim scoped hit). Scope verification was scoped to the
  article + paragraph of the source path, not to the whole law text.

- Boundaries: inScopeBool 0 = true (zero), inScopeBool 1 = true (small_input), inScopeBool 2 = true (threshold_below), inScopeBool 3 = true (threshold_at (inclusive)), inScopeBool 4 = false (threshold_above) — 5 distinct categories, all kernel-decided.

- Independent spec states the boundary from statutory literals only
  (single literal 3, no impl identifier); universal axiom-free bridge
  (`agree_scope`) by `rfl`. Statutory literals live only in `def specInScope` before
  the first `theorem ` marker. 「三以下」 is INCLUSIVE (threshold itself qualifies).

### LocalTax701_61ThreeMillionInclusive.lean

独立再抽出（一次資料）による照合・判定。BY-DESIGN / CONFIRMED。
Mechanical (script-generated), not human; transcription/structure check only, NOT legal approval.

- H/T/D/C/U: H（ONLY the 三百万円以下 INCLUSIVE ceiling on the portion of the amount (the part at or below 3,000,000 yen) in 地方税法 art. 701_61(4). The 五十万円を超える lower bound, the 算出式 and 他項他条項 are NOT MODELLED.）,
  T（scoped needle 照合 + transcription yield + kernel 境界5区分 + lake build）,
  D（BY-DESIGN / CONFIRMED — mechanical only）,
  C（当該条文の他の数値・算定式・他項他条項は非介入）,
  U（人間の法的レビューなし、当該期間の法的評価・他条項は未判定）。

- law `325AC0000000226` (地方税法), revision `325AC0000000226_20261101_508AC0000000002`,
  raw snapshot `data/raw/325AC0000000226_20261101_508AC0000000002.law.json`, SHA-256 pin `3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53`,
  article Num 701_61, paragraph 4 (本則),
  `LawBody[2]/MainProvision/MainProvision[3]/Article:701_61/Article#701_61/Paragraph#4/Item#2/ItemSentence/Column#1/Sentence#1`.

- Normative unit `NORM|1f7efe929f5a848e97ff9756868a0d3e526a2903eaf75648e32450517737c1e7` (kind CONDITION); dependency-free and `NOT_STARTED`.

- Needle 「三百万円以下の部分に相当」；
  ONLY the 三百万円以下 INCLUSIVE ceiling on the portion of the amount (the part at or below 3,000,000 yen) in 地方税法 art. 701_61(4). The 五十万円を超える lower bound, the 算出式 and 他項他条項 are NOT MODELLED. The needle is verbatim inside the pinned article + paragraph
  of the raw snapshot (verbatim scoped hit). Scope verification was scoped to the
  article + paragraph of the source path, not to the whole law text.

- Boundaries: inScopeBool 0 = true (zero), inScopeBool 1 = true (small_input), inScopeBool 2_999_999 = true (threshold_below), inScopeBool 3_000_000 = true (threshold_at (inclusive)), inScopeBool 3_000_001 = false (threshold_above) — 5 distinct categories, all kernel-decided.

- Independent spec states the boundary from statutory literals only
  (single literal 3_000_000, no impl identifier); universal axiom-free bridge
  (`agree_scope`) by `rfl`. Statutory literals live only in `def specInScope` before
  the first `theorem ` marker. 「三百万以下」 is INCLUSIVE (threshold itself qualifies).

### LocalTax191ThreeHundredThousandInclusive.lean

独立再抽出（一次資料）による照合・判定。BY-DESIGN / CONFIRMED。
Mechanical (script-generated), not human; transcription/structure check only, NOT legal approval.

- H/T/D/C/U: H（ONLY the 三十万円以下 INCLUSIVE ceiling on the 罰金 (fine of at most 300,000 yen) in 地方税法 art. 191(1). The 虚偽申告・不正手段の構成要件 and 他項他条項 are NOT MODELLED.）,
  T（scoped needle 照合 + transcription yield + kernel 境界5区分 + lake build）,
  D（BY-DESIGN / CONFIRMED — mechanical only）,
  C（当該条文の他の数値・算定式・他項他条項は非介入）,
  U（人間の法的レビューなし、当該期間の法的評価・他条項は未判定）。

- law `325AC0000000226` (地方税法), revision `325AC0000000226_20261101_508AC0000000002`,
  raw snapshot `data/raw/325AC0000000226_20261101_508AC0000000002.law.json`, SHA-256 pin `3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53`,
  article Num 191, paragraph 1 (本則),
  `LawBody[2]/MainProvision/MainProvision[1]/Article:191/Article#191/Paragraph#1/ParagraphSentence/Sentence#1`.

- Normative unit `NORM|a520bd03e3e20661955bd155e27a5d2f13668a99a735d90241a316175ee036cc` (kind REFERENCE); dependency-free and `NOT_STARTED`.

- Needle 「をした者は、三十万円以下の罰金」；
  ONLY the 三十万円以下 INCLUSIVE ceiling on the 罰金 (fine of at most 300,000 yen) in 地方税法 art. 191(1). The 虚偽申告・不正手段の構成要件 and 他項他条項 are NOT MODELLED. The needle is verbatim inside the pinned article + paragraph
  of the raw snapshot (verbatim scoped hit). Scope verification was scoped to the
  article + paragraph of the source path, not to the whole law text.

- Boundaries: inScopeBool 0 = true (zero), inScopeBool 1 = true (small_input), inScopeBool 299_999 = true (threshold_below), inScopeBool 300_000 = true (threshold_at (inclusive)), inScopeBool 300_001 = false (threshold_above) — 5 distinct categories, all kernel-decided.

- Independent spec states the boundary from statutory literals only
  (single literal 300_000, no impl identifier); universal axiom-free bridge
  (`agree_scope`) by `rfl`. Statutory literals live only in `def specInScope` before
  the first `theorem ` marker. 「三十万以下」 is INCLUSIVE (threshold itself qualifies).

### LocalTax292FiveMillionInclusive.lean

独立再抽出（一次資料）による照合・判定。BY-DESIGN / CONFIRMED。
Mechanical (script-generated), not human; transcription/structure check only, NOT legal approval.

- H/T/D/C/U: H（ONLY the 五百万円以下 INCLUSIVE ceiling on the 前年の合計所得金額 (prior-year total income of at most 5,000,000 yen) in 地方税法 art. 292(1). The other 寡婦控除 requirements and 他項他条項 are NOT MODELLED.）,
  T（scoped needle 照合 + transcription yield + kernel 境界5区分 + lake build）,
  D（BY-DESIGN / CONFIRMED — mechanical only）,
  C（当該条文の他の数値・算定式・他項他条項は非介入）,
  U（人間の法的レビューなし、当該期間の法的評価・他条項は未判定）。

- law `325AC0000000226` (地方税法), revision `325AC0000000226_20261101_508AC0000000002`,
  raw snapshot `data/raw/325AC0000000226_20261101_508AC0000000002.law.json`, SHA-256 pin `3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53`,
  article Num 292, paragraph 1 (本則),
  `LawBody[2]/MainProvision/MainProvision[2]/Article:292/Article#292/Paragraph#1/Item#12/Subitem1#2/Subitem1Sentence/Sentence#1`.

- Normative unit `NORM|4f915aeee769f2cf4d4e0d738bbd2f8b97c672d795adfa393ca8ff7ca968c7c2` (kind CONDITION); dependency-free and `NOT_STARTED`.

- Needle 「金額が五百万円以下であること。」；
  ONLY the 五百万円以下 INCLUSIVE ceiling on the 前年の合計所得金額 (prior-year total income of at most 5,000,000 yen) in 地方税法 art. 292(1). The other 寡婦控除 requirements and 他項他条項 are NOT MODELLED. The needle is verbatim inside the pinned article + paragraph
  of the raw snapshot (verbatim scoped hit). Scope verification was scoped to the
  article + paragraph of the source path, not to the whole law text.

- Boundaries: inScopeBool 0 = true (zero), inScopeBool 1 = true (small_input), inScopeBool 4_999_999 = true (threshold_below), inScopeBool 5_000_000 = true (threshold_at (inclusive)), inScopeBool 5_000_001 = false (threshold_above) — 5 distinct categories, all kernel-decided.

- Independent spec states the boundary from statutory literals only
  (single literal 5_000_000, no impl identifier); universal axiom-free bridge
  (`agree_scope`) by `rfl`. Statutory literals live only in `def specInScope` before
  the first `theorem ` marker. 「五百万以下」 is INCLUSIVE (threshold itself qualifies).

### LocalTax71_42FiveHundredThousandInclusive.lean

独立再抽出（一次資料）による照合・判定。BY-DESIGN / CONFIRMED。
Mechanical (script-generated), not human; transcription/structure check only, NOT legal approval.

- H/T/D/C/U: H（ONLY the 五十万円以下 INCLUSIVE ceiling on the 罰金 (fine of at most 500,000 yen) in 地方税法 art. 71_42(1). The 拘禁刑, the 違反行為の構成要件 and 他項他条項 are NOT MODELLED.）,
  T（scoped needle 照合 + transcription yield + kernel 境界5区分 + lake build）,
  D（BY-DESIGN / CONFIRMED — mechanical only）,
  C（当該条文の他の数値・算定式・他項他条項は非介入）,
  U（人間の法的レビューなし、当該期間の法的評価・他条項は未判定）。

- law `325AC0000000226` (地方税法), revision `325AC0000000226_20261101_508AC0000000002`,
  raw snapshot `data/raw/325AC0000000226_20261101_508AC0000000002.law.json`, SHA-256 pin `3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53`,
  article Num 71_42, paragraph 1 (本則),
  `LawBody[2]/MainProvision/MainProvision[1]/Article:71_42/Article#71_42/Paragraph#1/ParagraphSentence/Sentence#1`.

- Normative unit `NORM|786d35cf9664a6fd26737de6e4cbe2c0b0ae2aabc96e64bf33eaf83ebf8cb8fe` (kind CONDITION); dependency-free and `NOT_STARTED`.

- Needle 「刑又は五十万円以下の罰金に処す」；
  ONLY the 五十万円以下 INCLUSIVE ceiling on the 罰金 (fine of at most 500,000 yen) in 地方税法 art. 71_42(1). The 拘禁刑, the 違反行為の構成要件 and 他項他条項 are NOT MODELLED. The needle is verbatim inside the pinned article + paragraph
  of the raw snapshot (verbatim scoped hit). Scope verification was scoped to the
  article + paragraph of the source path, not to the whole law text.

- Boundaries: inScopeBool 0 = true (zero), inScopeBool 1 = true (small_input), inScopeBool 499_999 = true (threshold_below), inScopeBool 500_000 = true (threshold_at (inclusive)), inScopeBool 500_001 = false (threshold_above) — 5 distinct categories, all kernel-decided.

- Independent spec states the boundary from statutory literals only
  (single literal 500_000, no impl identifier); universal axiom-free bridge
  (`agree_scope`) by `rfl`. Statutory literals live only in `def specInScope` before
  the first `theorem ` marker. 「五十万以下」 is INCLUSIVE (threshold itself qualifies).

