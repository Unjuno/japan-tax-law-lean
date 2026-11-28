# Adversarial review — batch 351

Mechanical (not human) independent re-extraction of five dependency-free,
single-statutory-literal normative units from the pinned e-Gov snapshot of
地方税法 (law 325AC0000000226, revision 325AC0000000226_20261101_508AC0000000002).
No human legal approval is recorded here; every unit remains
`LEGAL_REVIEW_PENDING`.

The needles below were re-extracted independently from the primary sources
(一次資料) and matched verbatim against the pinned raw e-Gov JSON, scoped to the
cited article **and paragraph** of the named `source_path` — never accepted as
a number found merely somewhere in the whole law text. The queue records were
filtered with ONE mmap pass of `build/batch351_candidates.py` over
`build/task_queue.json` (880268741 bytes;
40,032
`NOT_STARTED` records; 345 narrow candidates and
551 eligible superset tasks cached under gitignored
`build/batch351_candidates.json` / `build/batch351_wide.json`). Filtering kept law id in
{325AC0000000073, 325AC0000000226}, status `NOT_STARTED`, no dependencies,
verifiable kind, empty `unhandled_conditions`, exact coverage + unique ids,
a source path traversing MainProvision only (no 附則), short scoped text
(<800 chars), a threshold marker (以上 / 以下 / 超え / 以内 / をこえ) and a
single kanji numeral >= 2. The caches were built against the CURRENT tree, so needles
already modelled by earlier batches (through batch 349) were excluded.

Candidates that FAILED the mandatory pre-validation were REPLACED, never
promoted: every 相続税法 (law 325AC0000000073) candidate — art. 38/38/52
「十分の五以上」 (a 5/10 rate, not a standalone statutory literal), art. 19
「七年以内」 and art. 21_7 「千万円を超え千五百万円以下」 (already modelled),
art. 42(20) 「一年を超えない範囲内」 and art. 46(10) 「一月以内」 (statutory
literal 1), art. 48の2(2) 「十年を経過する日までに」 (no threshold marker attached
to the numeral), 「以下同じ」 definitional phrases and 「第二号」 item references
(numeral-only, not a numeric threshold); 地方税法 candidates whose id or needle
was already modelled through batch 349, whose difflib ratio against a modelled
needle was >= 0.85, whose short window contained more than one distinct kanji
numeral >= 2, whose unit text was absent from the pinned article + paragraph,
or whose literal was a `百分のN` rate / a 「・」 decimal fraction. Each finalised
unit carries exactly one statutory literal (>= 2) in the independent spec,
attached to its threshold marker. Needles are short verbatim substrings of their
unit text; a whole-needle search finds some of these short fragments inside
comments of OTHER articles' modules. Those are different articles and different
normative ids — not the same modelled unit. A difflib near-duplicate sweep of
every final needle against all modelled needles AND pairwise among the five picks
is below 0.85 in every case (maximum pairwise ratio 0.5385).

Each candidate was then pre-validated by importing
`scripts/ci/generate_verification_evidence.py` (module import only, `main()`
NOT run), using `checks_by_module()` (700 modules at selection)
and `tq.build_tasks` for 地方税法 (38,410 tasks), and confirming verifiable kind,
empty `unhandled_conditions`, no UNRESOLVED unit, `clause_correspondence` True with basis
`spec numerals / rate ratio in clause`, unit text inside
`scoped_article_text(law, article, needles)`, coverage exact + unique ids, a
MainProvision-only source path, SHA-256 pin, revision match, and verbatim
law/revision/needle presence in the article + paragraph of the raw JSON. All five
units passed (`build/batch351_select.log`, `build/batch351_mine.log`,
`build/batch351_final_prevalidation.out`,
`MANDATORY_PREVALIDATION_ALL_OK True`).
The generated Spec.lean files were re-checked so that statutory literals live
only inside `def specInScope` before the first `theorem ` marker, with an
independent formula (no implementation identifier), a universal axiom-free
bridge, a Decidable Bool mirror, and 5 distinct kernel-decided boundary
categories in every module. Units are genuine numeric thresholds, never
numeral-only matches; each has one spec literal >= 2 attached to its marker.
「以上」/「以下」/「以内」 are INCLUSIVE; 「を超える」/「超え」 are STRICT. No statutory
literal 1 is used as a threshold value in any spec (single spec literals:
28_000, 2_000_000, 3, 1_000_000, 100_000_000). The single-literal `百分のN` rule does not
apply to any of these units. All boundary examples are kernel-decided
(`by unfold ...; decide`, `by decide`), not asserted by prose.
`python scripts/ci/generate_umbrella.py` reported
`wrote 2745 unique imports from 2745 modules`, `--check` reported
`umbrella canonical: OK expected=2745 actual=2745 duplicates=0`, and
`lake.exe build` completed successfully (2748 jobs). The transcription audit
passed 870/870 checks with exit code 0 (5 new scoped yields in
`scripts/ci/transcription_audit.py` and 5 registry entries).

**This document was produced mechanically by a script, not by a human reviewer.
It is a transcription/structure check only and is NOT legal approval.**

### LocalTax34TwentyEightThousandStrict.lean

独立再抽出（一次資料）による照合・判定。BY-DESIGN / CONFIRMED。
Mechanical (script-generated), not human; transcription/structure check only, NOT legal approval.

- H/T/D/C/U: H（ONLY the 二万八千円を超える STRICT ceiling on the summed 保険料 amounts (the total is capped at 28,000 yen) in 地方税法 art. 34(1), item 5. The 各区分 amounts, the 保険料 kind-ordering and 他項他条項 are NOT MODELLED.）,
  T（scoped needle 照合 + transcription yield + kernel 境界5区分 + lake build）,
  D（BY-DESIGN / CONFIRMED — mechanical only）,
  C（当該条文の他の数値・算定式・他項他条項は非介入）,
  U（人間の法的レビューなし、当該期間の法的評価・他条項は未判定）。

- law `325AC0000000226` (地方税法), revision `325AC0000000226_20261101_508AC0000000002`,
  raw snapshot `data/raw/325AC0000000226_20261101_508AC0000000002.law.json`, SHA-256 pin `3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53`,
  article Num 34, paragraph 1 (本則),
  `LawBody[2]/MainProvision/MainProvision[1]/Article:34/Article#34/Paragraph#1/Item#5/Subitem1#1/Subitem2#3/Subitem2Sentence/Column#2/Sentence#1`.

- Normative unit `NORM|0efe8383eea6b7ab6bd8c0afb98ea804a92f280210be21e88d7e9f52a2a88888` (kind CONDITION); dependency-free and `NOT_STARTED`.

- Needle 「それぞれ次に定める金額の合計額（当該合計額が二万八千円を超える」；
  ONLY the 二万八千円を超える STRICT ceiling on the summed 保険料 amounts (the total is capped at 28,000 yen) in 地方税法 art. 34(1), item 5. The 各区分 amounts, the 保険料 kind-ordering and 他項他条項 are NOT MODELLED. The needle is verbatim inside the pinned article + paragraph
  of the raw snapshot (verbatim scoped hit). Scope verification was scoped to the
  article + paragraph of the source path, not to the whole law text.

- Boundaries: inScopeBool 0 = false (zero), inScopeBool 1 = false (small_input), inScopeBool 27_999 = false (threshold_below), inScopeBool 28_000 = false (threshold_at (exclusive)), inScopeBool 28_001 = true (threshold_above) — 5 distinct categories, all kernel-decided.

- Independent spec states the boundary from statutory literals only
  (single literal 28_000, no impl identifier); universal axiom-free bridge
  (`agree_scope`) by `rfl`. Statutory literals live only in `def specInScope` before
  the first `theorem ` marker. 「二万八千を超える」 is STRICT (threshold itself does NOT qualify).

### LocalTax314_2TwoMillionStrict.lean

独立再抽出（一次資料）による照合・判定。BY-DESIGN / CONFIRMED。
Mechanical (script-generated), not human; transcription/structure check only, NOT legal approval.

- H/T/D/C/U: H（ONLY the 二百万円を超える STRICT ceiling on the 超過金額 (the amount is capped at 2,000,000 yen) in 地方税法 art. 314_2(1), item 2. The 超過金額 computation, the 課税標準 details and 他項他条項 are NOT MODELLED.）,
  T（scoped needle 照合 + transcription yield + kernel 境界5区分 + lake build）,
  D（BY-DESIGN / CONFIRMED — mechanical only）,
  C（当該条文の他の数値・算定式・他項他条項は非介入）,
  U（人間の法的レビューなし、当該期間の法的評価・他条項は未判定）。

- law `325AC0000000226` (地方税法), revision `325AC0000000226_20261101_508AC0000000002`,
  raw snapshot `data/raw/325AC0000000226_20261101_508AC0000000002.law.json`, SHA-256 pin `3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53`,
  article Num 314_2, paragraph 1 (本則),
  `LawBody[2]/MainProvision/MainProvision[2]/Article:314_2/Article#314_2/Paragraph#1/Item#2/ItemSentence/Column#2/Sentence#1`.

- Normative unit `NORM|ba5ed87054c506dda53a4c70945512c98ae5a4fb3c1e54d5a24b397201b858b0` (kind CONDITION); dependency-free and `NOT_STARTED`.

- Needle 「その超える金額（その金額が二百万円を超える」；
  ONLY the 二百万円を超える STRICT ceiling on the 超過金額 (the amount is capped at 2,000,000 yen) in 地方税法 art. 314_2(1), item 2. The 超過金額 computation, the 課税標準 details and 他項他条項 are NOT MODELLED. The needle is verbatim inside the pinned article + paragraph
  of the raw snapshot (verbatim scoped hit). Scope verification was scoped to the
  article + paragraph of the source path, not to the whole law text.

- Boundaries: inScopeBool 0 = false (zero), inScopeBool 1 = false (small_input), inScopeBool 1_999_999 = false (threshold_below), inScopeBool 2_000_000 = false (threshold_at (exclusive)), inScopeBool 2_000_001 = true (threshold_above) — 5 distinct categories, all kernel-decided.

- Independent spec states the boundary from statutory literals only
  (single literal 2_000_000, no impl identifier); universal axiom-free bridge
  (`agree_scope`) by `rfl`. Statutory literals live only in `def specInScope` before
  the first `theorem ` marker. 「二百万を超える」 is STRICT (threshold itself does NOT qualify).

### LocalTax314_7ThreeInclusive.lean

独立再抽出（一次資料）による照合・判定。BY-DESIGN / CONFIRMED。
Mechanical (script-generated), not human; transcription/structure check only, NOT legal approval.

- H/T/D/C/U: H（ONLY the 三年以内 (a designation ban of at most three years imposed on a prefecture whose 指定 is revoked) INCLUSIVE ceiling in 地方税法 art. 314_7(6). The 第五項 revocation grounds, the 都道府県等 designation and 他項他条項 are NOT MODELLED.）,
  T（scoped needle 照合 + transcription yield + kernel 境界5区分 + lake build）,
  D（BY-DESIGN / CONFIRMED — mechanical only）,
  C（当該条文の他の数値・算定式・他項他条項は非介入）,
  U（人間の法的レビューなし、当該期間の法的評価・他条項は未判定）。

- law `325AC0000000226` (地方税法), revision `325AC0000000226_20261101_508AC0000000002`,
  raw snapshot `data/raw/325AC0000000226_20261101_508AC0000000002.law.json`, SHA-256 pin `3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53`,
  article Num 314_7, paragraph 6 (本則),
  `LawBody[2]/MainProvision/MainProvision[2]/Article:314_7/Article#314_7/Paragraph#6/ParagraphSentence/Sentence#1`.

- Normative unit `NORM|5b50fd04a6f67b375a63cfcd54684dc6fb578d39fcc8938590b8d8b9e4ed7f4b` (kind CONDITION); dependency-free and `NOT_STARTED`.

- Needle 「前項の規定により指定を取り消すときは、指定の取消しを受ける都道府県等について、三年以内」；
  ONLY the 三年以内 (a designation ban of at most three years imposed on a prefecture whose 指定 is revoked) INCLUSIVE ceiling in 地方税法 art. 314_7(6). The 第五項 revocation grounds, the 都道府県等 designation and 他項他条項 are NOT MODELLED. The needle is verbatim inside the pinned article + paragraph
  of the raw snapshot (verbatim scoped hit). Scope verification was scoped to the
  article + paragraph of the source path, not to the whole law text.

- Boundaries: inScopeBool 0 = true (zero), inScopeBool 1 = true (small_input), inScopeBool 2 = true (threshold_below), inScopeBool 3 = true (threshold_at (inclusive)), inScopeBool 4 = false (threshold_above) — 5 distinct categories, all kernel-decided.

- Independent spec states the boundary from statutory literals only
  (single literal 3, no impl identifier); universal axiom-free bridge
  (`agree_scope`) by `rfl`. Statutory literals live only in `def specInScope` before
  the first `theorem ` marker. 「三以内」 is INCLUSIVE (threshold itself qualifies).

### LocalTax321_7_13OneMillionInclusive.lean

独立再抽出（一次資料）による照合・判定。BY-DESIGN / CONFIRMED。
Mechanical (script-generated), not human; transcription/structure check only, NOT legal approval.

- H/T/D/C/U: H（ONLY the 百万円以下 (tax amount of at most 1,000,000 yen, an exception to the 担保 requirement for a 納税延期) INCLUSIVE ceiling in 地方税法 art. 321_7_13(2). The 三月以内 period, the 特別の事情 and 他項他条項 are NOT MODELLED.）,
  T（scoped needle 照合 + transcription yield + kernel 境界5区分 + lake build）,
  D（BY-DESIGN / CONFIRMED — mechanical only）,
  C（当該条文の他の数値・算定式・他項他条項は非介入）,
  U（人間の法的レビューなし、当該期間の法的評価・他条項は未判定）。

- law `325AC0000000226` (地方税法), revision `325AC0000000226_20261101_508AC0000000002`,
  raw snapshot `data/raw/325AC0000000226_20261101_508AC0000000002.law.json`, SHA-256 pin `3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53`,
  article Num 321_7_13, paragraph 2 (本則),
  `LawBody[2]/MainProvision/MainProvision[2]/Article:321_7_13/Article#321_7_13/Paragraph#2/ParagraphSentence/Sentence#2`.

- Normative unit `NORM|1d5844cf814642b97f7190ccf77ef3a2c4f400ad9d81dbe2b0836b330b18e008` (kind EXCEPTION); dependency-free and `NOT_STARTED`.

- Needle 「その猶予に係る税額が百万円以下」；
  ONLY the 百万円以下 (tax amount of at most 1,000,000 yen, an exception to the 担保 requirement for a 納税延期) INCLUSIVE ceiling in 地方税法 art. 321_7_13(2). The 三月以内 period, the 特別の事情 and 他項他条項 are NOT MODELLED. The needle is verbatim inside the pinned article + paragraph
  of the raw snapshot (verbatim scoped hit). Scope verification was scoped to the
  article + paragraph of the source path, not to the whole law text.

- Boundaries: inScopeBool 0 = true (zero), inScopeBool 1 = true (small_input), inScopeBool 999_999 = true (threshold_below), inScopeBool 1_000_000 = true (threshold_at (inclusive)), inScopeBool 1_000_001 = false (threshold_above) — 5 distinct categories, all kernel-decided.

- Independent spec states the boundary from statutory literals only
  (single literal 1_000_000, no impl identifier); universal axiom-free bridge
  (`agree_scope`) by `rfl`. Statutory literals live only in `def specInScope` before
  the first `theorem ` marker. 「百万以下」 is INCLUSIVE (threshold itself qualifies).

### LocalTax321_8OneHundredMillionStrict.lean

独立再抽出（一次資料）による照合・判定。BY-DESIGN / CONFIRMED。
Mechanical (script-generated), not human; transcription/structure check only, NOT legal approval.

- H/T/D/C/U: H（ONLY the 一億円を超える STRICT floor on the 資本金の額又は出資金の額 (corporation with capital exceeding 100,000,000 yen) in 地方税法 art. 321_8(63), item 1. The 事業年度開始の日, the 公共法人等 special rule and 他項他条項 are NOT MODELLED.）,
  T（scoped needle 照合 + transcription yield + kernel 境界5区分 + lake build）,
  D（BY-DESIGN / CONFIRMED — mechanical only）,
  C（当該条文の他の数値・算定式・他項他条項は非介入）,
  U（人間の法的レビューなし、当該期間の法的評価・他条項は未判定）。

- law `325AC0000000226` (地方税法), revision `325AC0000000226_20261101_508AC0000000002`,
  raw snapshot `data/raw/325AC0000000226_20261101_508AC0000000002.law.json`, SHA-256 pin `3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53`,
  article Num 321_8, paragraph 63 (本則),
  `LawBody[2]/MainProvision/MainProvision[2]/Article:321_8/Article#321_8/Paragraph#63/Item#1/ItemSentence/Sentence#1`.

- Normative unit `NORM|6b243622dbdaf834d2685b44672647e83c36fb911fddfaaa903eccefde4783ca` (kind CONDITION); dependency-free and `NOT_STARTED`.

- Needle 「）現在における資本金の額又は出資金の額が一億円を超える」；
  ONLY the 一億円を超える STRICT floor on the 資本金の額又は出資金の額 (corporation with capital exceeding 100,000,000 yen) in 地方税法 art. 321_8(63), item 1. The 事業年度開始の日, the 公共法人等 special rule and 他項他条項 are NOT MODELLED. The needle is verbatim inside the pinned article + paragraph
  of the raw snapshot (verbatim scoped hit). Scope verification was scoped to the
  article + paragraph of the source path, not to the whole law text.

- Boundaries: inScopeBool 0 = false (zero), inScopeBool 1 = false (small_input), inScopeBool 99_999_999 = false (threshold_below), inScopeBool 100_000_000 = false (threshold_at (exclusive)), inScopeBool 100_000_001 = true (threshold_above) — 5 distinct categories, all kernel-decided.

- Independent spec states the boundary from statutory literals only
  (single literal 100_000_000, no impl identifier); universal axiom-free bridge
  (`agree_scope`) by `rfl`. Statutory literals live only in `def specInScope` before
  the first `theorem ` marker. 「一億を超える」 is STRICT (threshold itself does NOT qualify).

