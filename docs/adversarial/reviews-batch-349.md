# Adversarial review — batch 349

Mechanical (not human) independent re-extraction of five dependency-free,
single-statutory-literal normative units from the pinned e-Gov snapshot of
地方税法 (law 325AC0000000226, revision 325AC0000000226_20261101_508AC0000000002).
No human legal approval is recorded here; every unit remains
`LEGAL_REVIEW_PENDING`.

The needles below were re-extracted independently from the primary sources
(一次資料) and matched verbatim against the pinned raw e-Gov JSON, scoped to the
cited article **and paragraph** of the named `source_path` — never accepted as
a number found merely somewhere in the whole law text. The queue records were
filtered with ONE mmap pass of `build/batch349_candidates.py` over
`build/task_queue.json` (880268741 bytes;
40,032
`NOT_STARTED` records; 345 narrow candidates and
551 eligible superset tasks cached under gitignored
`build/batch349_candidates.json` / `build/batch349_wide.json`). Filtering kept law id in
{325AC0000000073, 325AC0000000226}, status `NOT_STARTED`, no dependencies,
verifiable kind, empty `unhandled_conditions`, exact coverage + unique ids,
a source path traversing MainProvision only (no 附則), short scoped text
(<800 chars), a threshold marker (以上 / 以下 / 超え / 以内 / をこえ) and a
kanji numeral >= 2. The caches were built against the CURRENT tree, so needles
already modelled by earlier batches (through batch 347) were excluded.

Candidates that FAILED the mandatory pre-validation were REPLACED, never
promoted: every 相続税法 (law 325AC0000000073) candidate — art. 38/38/52
「十分の五以上」 (a 5/10 ratio, not a standalone statutory literal), art. 46(10)
「一月以内」, art. 42(20) 「一年を超えない範囲内」 and art. 48の2(2) 「十年を経過する日までに」
(no single kanji numeral >= 2 attached to a 以上/以下/以内/超え marker);
地方税法 art. 154 「一・五リットル以下」 and art. 448 「〇・〇五/〇・〇九/〇・〇二リットル」
(decimal fractions, where the kanji is not the statute's 0.05/0.09/0.02 and a
「・」 decimal point is present); art. 321(3) 「十四日以下」/「十五日以上」 and art. 349の4(2)/
349の5(3) 「二以上」 (a `百分のN` rate in the unit text that the single spec literal
cannot satisfy under `source_literals_verified`); queue ids already modelled
through batch 347 (e.g. suffixes `b680f195c8e17546`, `c3b9562269f7233a`,
`9a11161b2816378d`, `6084f133955d9286`); needles with difflib ratio >= 0.85 against
an already-modelled needle; and needles absent from the pinned article +
paragraph of the raw JSON. Each finalised unit carries exactly one statutory
literal (>= 2) in the independent spec, attached to its threshold marker.
Needles are short verbatim substrings of their unit text; a whole-needle search
finds some of these short fragments inside comments of OTHER articles' modules.
Those are different articles and different normative ids — not the same modelled
unit. A difflib near-duplicate sweep of every final needle against all modelled
needles AND pairwise among the five picks is below 0.85 in every case.

Each candidate was then pre-validated by importing
`scripts/ci/generate_verification_evidence.py` (module import only, `main()`
NOT run), using `checks_by_module()` (695 modules at selection)
and `tq.build_tasks` for 地方税法 (38,410 tasks), and confirming verifiable kind,
empty `unhandled_conditions`, no UNRESOLVED unit, `clause_correspondence` True with basis
`spec numerals / rate ratio in clause`, unit text inside
`scoped_article_text(law, article, needles)`, coverage exact + unique ids, a
MainProvision-only source path, SHA-256 pin, revision match, and verbatim
law/revision/needle presence in the article + paragraph of the raw JSON. All five
units passed (`build/batch349_select.log`, `build/batch349_final_prevalidation.out`,
`MANDATORY_PREVALIDATION_ALL_OK True`).
The generated Spec.lean files were re-checked so that statutory literals live
only inside `def specInScope` before the first `theorem ` marker, with an
independent formula (no implementation identifier), a universal axiom-free
bridge, a Decidable Bool mirror, and 5 distinct kernel-decided boundary
categories in every module. Units are genuine numeric thresholds, never
numeral-only matches; each has one spec literal >= 2 attached to its marker.
「以上」/「以下」/「以内」 are INCLUSIVE; 「を超える」/「超え」 are STRICT. No statutory
literal 1 is used as a threshold value in any spec (single spec literals:
3, 5, 1_000_000, 2, 3_000_000). The single-literal `百分のN` rule does not
apply to any of these units. All boundary examples are kernel-decided
(`by unfold ...; decide`, `by decide`), not asserted by prose.
`python scripts/ci/generate_umbrella.py` reported
`wrote 2730 unique imports from 2730 modules`, `--check` reported
`umbrella canonical: OK expected=2730 actual=2730 duplicates=0`, and
`lake.exe build` completed successfully (2733 jobs). The transcription audit
passed 865/865 checks with exit code 0 (5 new scoped yields in
`scripts/ci/transcription_audit.py` and 5 registry entries).

**This document was produced mechanically by a script, not by a human reviewer.
It is a transcription/structure check only and is NOT legal approval.**

### LocalTax144_52ThreeYearsInclusive.lean

独立再抽出（一次資料）による照合・判定。BY-DESIGN / CONFIRMED。
Mechanical (script-generated), not human; transcription/structure check only, NOT legal approval.

- H/T/D/C/U: H（ONLY the 三年以下 (imprisonment for at most three years for obstructing 特別徴収 levy execution) INCLUSIVE ceiling in 地方税法 art. 144_52(1). The 二百五十万円以下 fine, the 併科 and 他項他条項 are NOT MODELLED.）,
  T（scoped needle 照合 + transcription yield + kernel 境界5区分 + lake build）,
  D（BY-DESIGN / CONFIRMED — mechanical only）,
  C（当該条文の他の数値・算定式・他項他条項は非介入）,
  U（人間の法的レビューなし、当該期間の法的評価・他条項は未判定）。

- law `325AC0000000226` (地方税法), revision `325AC0000000226_20261101_508AC0000000002`,
  raw snapshot `data/raw/325AC0000000226_20261101_508AC0000000002.law.json`, SHA-256 pin `3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53`,
  article Num 144_52, paragraph 1 (本則),
  `LawBody[2]/MainProvision/MainProvision[1]/Article:144_52/Article#144_52/Paragraph#1/ParagraphSentence/Sentence#1`.

- Normative unit `NORM|fdfcbd78058fb9a60914e2c892001941390a3c3c49d5d98a554a111960f3f9b1` (kind CONDITION); dependency-free and `NOT_STARTED`.

- Needle 「その財産の価額を減損し、若しくはその滞納処分に係る滞納処分費を増大させる行為をしたときは、その者は、三年以下」；
  ONLY the 三年以下 (imprisonment for at most three years for obstructing 特別徴収 levy execution) INCLUSIVE ceiling in 地方税法 art. 144_52(1). The 二百五十万円以下 fine, the 併科 and 他項他条項 are NOT MODELLED. The needle is verbatim inside the pinned article + paragraph
  of the raw snapshot (verbatim scoped hit). Scope verification was scoped to the
  article + paragraph of the source path, not to the whole law text.

- Boundaries: inScopeBool 0 = true (zero), inScopeBool 1 = true (small_input), inScopeBool 2 = true (threshold_below), inScopeBool 3 = true (threshold_at (inclusive)), inScopeBool 4 = false (threshold_above) — 5 distinct categories, all kernel-decided.

- Independent spec states the boundary from statutory literals only
  (single literal 3, no impl identifier); universal axiom-free bridge
  (`agree_scope`) by `rfl`. Statutory literals live only in `def specInScope` before
  the first `theorem ` marker. 「三以下」 is INCLUSIVE (threshold itself qualifies).

### LocalTax701_56FiveYearsInclusive.lean

独立再抽出（一次資料）による照合・判定。BY-DESIGN / CONFIRMED。
Mechanical (script-generated), not human; transcription/structure check only, NOT legal approval.

- H/T/D/C/U: H（ONLY the 五年以下 (imprisonment for at most five years for evading 事業所税 by improper means) INCLUSIVE ceiling in 地方税法 art. 701_56(1). The 百万円以下 fine, the 併科 and 他項他条項 are NOT MODELLED.）,
  T（scoped needle 照合 + transcription yield + kernel 境界5区分 + lake build）,
  D（BY-DESIGN / CONFIRMED — mechanical only）,
  C（当該条文の他の数値・算定式・他項他条項は非介入）,
  U（人間の法的レビューなし、当該期間の法的評価・他条項は未判定）。

- law `325AC0000000226` (地方税法), revision `325AC0000000226_20261101_508AC0000000002`,
  raw snapshot `data/raw/325AC0000000226_20261101_508AC0000000002.law.json`, SHA-256 pin `3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53`,
  article Num 701_56, paragraph 1 (本則),
  `LawBody[2]/MainProvision/MainProvision[3]/Article:701_56/Article#701_56/Paragraph#1/ParagraphSentence/Sentence#1`.

- Normative unit `NORM|5c3908d73fdff2e08900dc796eb25e56591162697ccbc62071a55ad7e80ac066` (kind CONDITION); dependency-free and `NOT_STARTED`.

- Needle 「その違反行為をした者は、五年以下」；
  ONLY the 五年以下 (imprisonment for at most five years for evading 事業所税 by improper means) INCLUSIVE ceiling in 地方税法 art. 701_56(1). The 百万円以下 fine, the 併科 and 他項他条項 are NOT MODELLED. The needle is verbatim inside the pinned article + paragraph
  of the raw snapshot (verbatim scoped hit). Scope verification was scoped to the
  article + paragraph of the source path, not to the whole law text.

- Boundaries: inScopeBool 0 = true (zero), inScopeBool 1 = true (small_input), inScopeBool 4 = true (threshold_below), inScopeBool 5 = true (threshold_at (inclusive)), inScopeBool 6 = false (threshold_above) — 5 distinct categories, all kernel-decided.

- Independent spec states the boundary from statutory literals only
  (single literal 5, no impl identifier); universal axiom-free bridge
  (`agree_scope`) by `rfl`. Statutory literals live only in `def specInScope` before
  the first `theorem ` marker. 「五以下」 is INCLUSIVE (threshold itself qualifies).

### LocalTax733_21OneMillionYenInclusive.lean

独立再抽出（一次資料）による照合・判定。BY-DESIGN / CONFIRMED。
Mechanical (script-generated), not human; transcription/structure check only, NOT legal approval.

- H/T/D/C/U: H（ONLY the 百万円以下 (fine of at most 1,000,000 yen in addition to the five-year imprisonment) INCLUSIVE ceiling in 地方税法 art. 733_21(1). The 五年以下 imprisonment, the 併科 and 他項他条項 are NOT MODELLED.）,
  T（scoped needle 照合 + transcription yield + kernel 境界5区分 + lake build）,
  D（BY-DESIGN / CONFIRMED — mechanical only）,
  C（当該条文の他の数値・算定式・他項他条項は非介入）,
  U（人間の法的レビューなし、当該期間の法的評価・他条項は未判定）。

- law `325AC0000000226` (地方税法), revision `325AC0000000226_20261101_508AC0000000002`,
  raw snapshot `data/raw/325AC0000000226_20261101_508AC0000000002.law.json`, SHA-256 pin `3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53`,
  article Num 733_21, paragraph 1 (本則),
  `LawBody[2]/MainProvision/MainProvision[3]/Article:733_21/Article#733_21/Paragraph#1/ParagraphSentence/Sentence#1`.

- Normative unit `NORM|b4e5c9a20bb22a152809e2525e49d209c3b24a50722d97744942626a62c28fc4` (kind CONDITION); dependency-free and `NOT_STARTED`.

- Needle 「拘禁刑若しくは百万円以下」；
  ONLY the 百万円以下 (fine of at most 1,000,000 yen in addition to the five-year imprisonment) INCLUSIVE ceiling in 地方税法 art. 733_21(1). The 五年以下 imprisonment, the 併科 and 他項他条項 are NOT MODELLED. The needle is verbatim inside the pinned article + paragraph
  of the raw snapshot (verbatim scoped hit). Scope verification was scoped to the
  article + paragraph of the source path, not to the whole law text.

- Boundaries: inScopeBool 0 = true (zero), inScopeBool 1 = true (small_input), inScopeBool 999_999 = true (threshold_below), inScopeBool 1_000_000 = true (threshold_at (inclusive)), inScopeBool 1_000_001 = false (threshold_above) — 5 distinct categories, all kernel-decided.

- Independent spec states the boundary from statutory literals only
  (single literal 1_000_000, no impl identifier); universal axiom-free bridge
  (`agree_scope`) by `rfl`. Statutory literals live only in `def specInScope` before
  the first `theorem ` marker. 「百万以下」 is INCLUSIVE (threshold itself qualifies).

### LocalTax71_41TwoYearsInclusive.lean

独立再抽出（一次資料）による照合・判定。BY-DESIGN / CONFIRMED。
Mechanical (script-generated), not human; transcription/structure check only, NOT legal approval.

- H/T/D/C/U: H（ONLY the 二年以下 (imprisonment for at most two years for an informed counterparty) INCLUSIVE ceiling in 地方税法 art. 71_41(3). The 百五十万円以下 fine, the 併科 and 他項他条項 are NOT MODELLED.）,
  T（scoped needle 照合 + transcription yield + kernel 境界5区分 + lake build）,
  D（BY-DESIGN / CONFIRMED — mechanical only）,
  C（当該条文の他の数値・算定式・他項他条項は非介入）,
  U（人間の法的レビューなし、当該期間の法的評価・他条項は未判定）。

- law `325AC0000000226` (地方税法), revision `325AC0000000226_20261101_508AC0000000002`,
  raw snapshot `data/raw/325AC0000000226_20261101_508AC0000000002.law.json`, SHA-256 pin `3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53`,
  article Num 71_41, paragraph 3 (本則),
  `LawBody[2]/MainProvision/MainProvision[1]/Article:71_41/Article#71_41/Paragraph#3/ParagraphSentence/Sentence#1`.

- Normative unit `NORM|64be7e2debe7955e2e3445a80470a9c23eeecb9222cf8660dfd5ce8661b47f95` (kind CONDITION); dependency-free and `NOT_STARTED`.

- Needle 「その相手方としてその違反行為をした者は、二年以下」；
  ONLY the 二年以下 (imprisonment for at most two years for an informed counterparty) INCLUSIVE ceiling in 地方税法 art. 71_41(3). The 百五十万円以下 fine, the 併科 and 他項他条項 are NOT MODELLED. The needle is verbatim inside the pinned article + paragraph
  of the raw snapshot (verbatim scoped hit). Scope verification was scoped to the
  article + paragraph of the source path, not to the whole law text.

- Boundaries: inScopeBool 0 = true (zero), inScopeBool 1 = true (small_input), inScopeBool 1 = true (threshold_below), inScopeBool 2 = true (threshold_at (inclusive)), inScopeBool 3 = false (threshold_above) — 5 distinct categories, all kernel-decided.

- Independent spec states the boundary from statutory literals only
  (single literal 2, no impl identifier); universal axiom-free bridge
  (`agree_scope`) by `rfl`. Statutory literals live only in `def specInScope` before
  the first `theorem ` marker. 「二以下」 is INCLUSIVE (threshold itself qualifies).

### LocalTax144_47ThreeMillionYenStrict.lean

独立再抽出（一次資料）による照合・判定。BY-DESIGN / CONFIRMED。
Mechanical (script-generated), not human; transcription/structure check only, NOT legal approval.

- H/T/D/C/U: H（ONLY the 加算後累積納付税額が三百万円を超える (net accumulated tax exceeding 3,000,000 yen) STRICT floor in 地方税法 art. 144_47(4) for the enhanced 不申告加算金額. The 政令 calculation, the 各号区分/割合 and 他項他条項 are NOT MODELLED.）,
  T（scoped needle 照合 + transcription yield + kernel 境界5区分 + lake build）,
  D（BY-DESIGN / CONFIRMED — mechanical only）,
  C（当該条文の他の数値・算定式・他項他条項は非介入）,
  U（人間の法的レビューなし、当該期間の法的評価・他条項は未判定）。

- law `325AC0000000226` (地方税法), revision `325AC0000000226_20261101_508AC0000000002`,
  raw snapshot `data/raw/325AC0000000226_20261101_508AC0000000002.law.json`, SHA-256 pin `3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53`,
  article Num 144_47, paragraph 4 (本則),
  `LawBody[2]/MainProvision/MainProvision[1]/Article:144_47/Article#144_47/Paragraph#4/ParagraphSentence/Sentence#1`.

- Normative unit `NORM|7768e01b92cea4fe17ca74c8d788f5e89e2abf9fbaa34fb31aee6f47b28880d5` (kind EXCEPTION); dependency-free and `NOT_STARTED`.

- Needle 「その事実に基づく税額として政令で定めるところにより計算した金額を控除した税額）が三百万円を超える」；
  ONLY the 加算後累積納付税額が三百万円を超える (net accumulated tax exceeding 3,000,000 yen) STRICT floor in 地方税法 art. 144_47(4) for the enhanced 不申告加算金額. The 政令 calculation, the 各号区分/割合 and 他項他条項 are NOT MODELLED. The needle is verbatim inside the pinned article + paragraph
  of the raw snapshot (verbatim scoped hit). Scope verification was scoped to the
  article + paragraph of the source path, not to the whole law text.

- Boundaries: inScopeBool 0 = false (zero), inScopeBool 1 = false (small_input), inScopeBool 2_999_999 = false (threshold_below), inScopeBool 3_000_000 = false (threshold_at (exclusive)), inScopeBool 3_000_001 = true (threshold_above) — 5 distinct categories, all kernel-decided.

- Independent spec states the boundary from statutory literals only
  (single literal 3_000_000, no impl identifier); universal axiom-free bridge
  (`agree_scope`) by `rfl`. Statutory literals live only in `def specInScope` before
  the first `theorem ` marker. 「三百万を超える」 is STRICT (threshold itself does NOT qualify).

