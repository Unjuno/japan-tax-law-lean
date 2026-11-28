# Adversarial review — batch 347

Mechanical (not human) independent re-extraction of five dependency-free,
single-statutory-literal normative units from the pinned e-Gov snapshot of
地方税法 (law 325AC0000000226, revision 325AC0000000226_20261101_508AC0000000002).
No human legal approval is recorded here; every unit remains
`LEGAL_REVIEW_PENDING`.

The needles below were re-extracted independently from the primary sources
(一次資料) and matched verbatim against the pinned raw e-Gov JSON, scoped to the
cited article **and paragraph** of the named `source_path` — never accepted as
a number found merely somewhere in the whole law text. The queue records were
filtered with ONE mmap pass of `build/batch347_candidates.py` over
`build/task_queue.json` (880269105 bytes;
40,046
`NOT_STARTED` records; 350 narrow candidates and
562 eligible superset tasks cached under gitignored
`build/batch347_candidates.json` / `build/batch347_wide.json`). Filtering kept law id in
{325AC0000000073, 325AC0000000226}, status `NOT_STARTED`, no dependencies,
verifiable kind, empty `unhandled_conditions`, exact coverage + unique ids,
a source path traversing MainProvision only (no 附則), short scoped text
(<800 chars), a threshold marker (以上 / 以下 / 超え / 以内 / をこえ) and a
kanji numeral >= 2. The caches were built against the CURRENT tree, so needles
already modelled by earlier batches (through batch 345) were excluded.

Candidates that FAILED the mandatory pre-validation were REPLACED, never
promoted: 相続税法 「十分の五以上」 (a 5/10 ratio, not a standalone statutory
literal), 地方税法 art. 448 〇・〇五/〇・〇九/〇・二リットル (decimal fractions, where
the kanji 五/九/二 is not the statute's 0.05/0.09/0.02), art. 34
「二万八千円を超える」 (already modelled as the ¥28,000 cap in
`LocalInsuranceDeduction.lean`), queue ids ending `ee78d66b51771241` (art. 72_46(4))
and `7a697e5b5561194c` (art. 691(1)) (already modelled by batch 345), clauses
whose unit text contains a `百分のN` rate that the spec literal cannot match
under `source_literals_verified` (e.g. art. 321(3) 十四日以下 and art. 349_4(2)
二以上), short needles with difflib ratio >= 0.85 against modelled needles,
and needles absent from the pinned article + paragraph of the raw JSON.
Each finalised unit carries exactly one statutory literal (>= 2) in the
independent spec, attached to its threshold marker. Needles are short verbatim
substrings of their unit text; a whole-needle search finds some of these short
fragments inside comments of OTHER articles' modules. Those are different
articles and different normative ids — not the same modelled unit. A difflib
near-duplicate sweep of every final needle against all modelled needles AND
pairwise among the five picks is below 0.85 in every case.

Each candidate was then pre-validated by importing
`scripts/ci/generate_verification_evidence.py` (module import only, `main()`
NOT run), using `checks_by_module()` (690 modules at selection)
and `tq.build_tasks` for 地方税法 (38,410 tasks), and confirming verifiable kind,
empty `unhandled_conditions`, no UNRESOLVED unit, `clause_correspondence` True with basis
`spec numerals / rate ratio in clause`, unit text inside
`scoped_article_text(law, article, needles)`, coverage exact + unique ids, a
MainProvision-only source path, SHA-256 pin, revision match, and verbatim
law/revision/needle presence in the article + paragraph of the raw JSON. All five
units passed (`build/batch347_choose.out`, `MANDATORY_PREVALIDATION_ALL_OK True`).
The generated Spec.lean files were re-checked so that statutory literals live
only inside `def specInScope` before the first `theorem ` marker, with an
independent formula (no implementation identifier), a universal axiom-free
bridge, a Decidable Bool mirror, and 5 distinct kernel-decided boundary
categories in every module. Units are genuine numeric thresholds, never
numeral-only matches; each has one spec literal >= 2 attached to its marker.
「以上」/「以下」/「以内」 are INCLUSIVE; 「を超える」/「超え」 are STRICT. No statutory
literal 1 is used as a threshold value in any spec (single spec literals:
2, 3, 5, 3_000_000, 3_000_000). The single-literal `百分のN` rule does not
apply to any of these units. All boundary examples are kernel-decided
(`by unfold ...; decide`, `by decide`), not asserted by prose.
`python scripts/ci/generate_umbrella.py --check` reported
`umbrella canonical: OK expected=2715 actual=2715 duplicates=0` and
`lake.exe build` completed successfully (2718 jobs). The transcription audit
passed 860/860 checks with exit code 0 (5 new scoped yields in
`scripts/ci/transcription_audit.py` and 5 registry entries).

**This document was produced mechanically by a script, not by a human reviewer.
It is a transcription/structure check only and is NOT legal approval.**

### LocalTax352_3TwoRebuildsInclusive.lean

独立再抽出（一次資料）による照合・判定。BY-DESIGN / CONFIRMED。
Mechanical (script-generated), not human; transcription/structure check only, NOT legal approval.

- H/T/D/C/U: H（ONLY the 二回以上 (house rebuilt two or more times after the disaster) INCLUSIVE count floor in 地方税法 art. 352_3(1). The disaster-date definition, the 課税標準特例 and 他項他条項 are NOT MODELLED.）,
  T（scoped needle 照合 + transcription yield + kernel 境界5区分 + lake build）,
  D（BY-DESIGN / CONFIRMED — mechanical only）,
  C（当該条文の他の数値・算定式・他項他条項は非介入）,
  U（人間の法的レビューなし、当該期間の法的評価・他条項は未判定）。

- law `325AC0000000226` (地方税法), revision `325AC0000000226_20261101_508AC0000000002`,
  raw snapshot `data/raw/325AC0000000226_20261101_508AC0000000002.law.json`, SHA-256 pin `3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53`,
  article Num 352_3, paragraph 1 (本則),
  `LawBody[2]/MainProvision/MainProvision[2]/Article:352_3/Article#352_3/Paragraph#1/ParagraphSentence/Sentence#1`.

- Normative unit `NORM|0dcae7b8b5fe161ea1b28725bced555d54759aa66d224c1c130ff1e9b8d79a45` (kind DELEGATION); dependency-free and `NOT_STARTED`.

- Needle 「二回以上改築された場合には、その最初に改築された日」；
  ONLY the 二回以上 (house rebuilt two or more times after the disaster) INCLUSIVE count floor in 地方税法 art. 352_3(1). The disaster-date definition, the 課税標準特例 and 他項他条項 are NOT MODELLED. The needle is verbatim inside the pinned article + paragraph
  of the raw snapshot (verbatim scoped hit). Scope verification was scoped to the
  article + paragraph of the source path, not to the whole law text.

- Boundaries: inScopeBool 0 = false (zero), inScopeBool 1 = false (small_input), inScopeBool 1 = false (threshold_below), inScopeBool 2 = true (threshold_at (inclusive)), inScopeBool 3 = true (threshold_above) — 5 distinct categories, all kernel-decided.

- Independent spec states the boundary from statutory literals only
  (single literal 2, no impl identifier); universal axiom-free bridge
  (`agree_scope`) by `rfl`. Statutory literals live only in `def specInScope` before
  the first `theorem ` marker. 「二回以上」 is INCLUSIVE (threshold itself qualifies).

### LocalTax72_69ThreeYearsInclusive.lean

独立再抽出（一次資料）による照合・判定。BY-DESIGN / CONFIRMED。
Mechanical (script-generated), not human; transcription/structure check only, NOT legal approval.

- H/T/D/C/U: H（ONLY the 三年以下 (imprisonment for at most three years for obstructing levy execution) INCLUSIVE ceiling in 地方税法 art. 72_69(1). The 二百五十万円以下 fine, the 併科 and 他項他条項 are NOT MODELLED.）,
  T（scoped needle 照合 + transcription yield + kernel 境界5区分 + lake build）,
  D（BY-DESIGN / CONFIRMED — mechanical only）,
  C（当該条文の他の数値・算定式・他項他条項は非介入）,
  U（人間の法的レビューなし、当該期間の法的評価・他条項は未判定）。

- law `325AC0000000226` (地方税法), revision `325AC0000000226_20261101_508AC0000000002`,
  raw snapshot `data/raw/325AC0000000226_20261101_508AC0000000002.law.json`, SHA-256 pin `3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53`,
  article Num 72_69, paragraph 1 (本則),
  `LawBody[2]/MainProvision/MainProvision[1]/Article:72_69/Article#72_69/Paragraph#1/ParagraphSentence/Sentence#1`.

- Normative unit `NORM|14e918abb55289db2654232ee550aacfaa468a7439310316b680f195c8e17546` (kind CONDITION); dependency-free and `NOT_STARTED`.

- Needle 「事業税の納税者が滞納処分の執行を免れる目的でその財産を隠蔽し、損壊し、若しくは道府県の不利益に処分し、その財産に係る負担を偽つて増加する行為をし、又はその現状を改変して、その財産の価額を減損し、若しくはその滞納処分に係る滞納処分費を増大させる行為をしたときは、その者は、三年以下」；
  ONLY the 三年以下 (imprisonment for at most three years for obstructing levy execution) INCLUSIVE ceiling in 地方税法 art. 72_69(1). The 二百五十万円以下 fine, the 併科 and 他項他条項 are NOT MODELLED. The needle is verbatim inside the pinned article + paragraph
  of the raw snapshot (verbatim scoped hit). Scope verification was scoped to the
  article + paragraph of the source path, not to the whole law text.

- Boundaries: inScopeBool 0 = true (zero), inScopeBool 1 = true (small_input), inScopeBool 2 = true (threshold_below), inScopeBool 3 = true (threshold_at (inclusive)), inScopeBool 4 = false (threshold_above) — 5 distinct categories, all kernel-decided.

- Independent spec states the boundary from statutory literals only
  (single literal 3, no impl identifier); universal axiom-free bridge
  (`agree_scope`) by `rfl`. Statutory literals live only in `def specInScope` before
  the first `theorem ` marker. 「三年以下」 is INCLUSIVE (threshold itself qualifies).

### LocalTax530FiveYearsInclusive.lean

独立再抽出（一次資料）による照合・判定。BY-DESIGN / CONFIRMED。
Mechanical (script-generated), not human; transcription/structure check only, NOT legal approval.

- H/T/D/C/U: H（ONLY the 五年以下 (imprisonment for at most five years for 鉱産税 evasion) INCLUSIVE ceiling in 地方税法 art. 530(1). The 千万円以下 fine, the 併科 and 他項他条項 are NOT MODELLED.）,
  T（scoped needle 照合 + transcription yield + kernel 境界5区分 + lake build）,
  D（BY-DESIGN / CONFIRMED — mechanical only）,
  C（当該条文の他の数値・算定式・他項他条項は非介入）,
  U（人間の法的レビューなし、当該期間の法的評価・他条項は未判定）。

- law `325AC0000000226` (地方税法), revision `325AC0000000226_20261101_508AC0000000002`,
  raw snapshot `data/raw/325AC0000000226_20261101_508AC0000000002.law.json`, SHA-256 pin `3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53`,
  article Num 530, paragraph 1 (本則),
  `LawBody[2]/MainProvision/MainProvision[2]/Article:530/Article#530/Paragraph#1/ParagraphSentence/Sentence#1`.

- Normative unit `NORM|0a59842adbde0d45e577486d4f5fc1b82226c3b115495867c3b9562269f7233a` (kind CONDITION); dependency-free and `NOT_STARTED`.

- Needle 「鉱産税の全部又は一部を免れたときは、その違反行為をした者は、五年以下」；
  ONLY the 五年以下 (imprisonment for at most five years for 鉱産税 evasion) INCLUSIVE ceiling in 地方税法 art. 530(1). The 千万円以下 fine, the 併科 and 他項他条項 are NOT MODELLED. The needle is verbatim inside the pinned article + paragraph
  of the raw snapshot (verbatim scoped hit). Scope verification was scoped to the
  article + paragraph of the source path, not to the whole law text.

- Boundaries: inScopeBool 0 = true (zero), inScopeBool 1 = true (small_input), inScopeBool 4 = true (threshold_below), inScopeBool 5 = true (threshold_at (inclusive)), inScopeBool 6 = false (threshold_above) — 5 distinct categories, all kernel-decided.

- Independent spec states the boundary from statutory literals only
  (single literal 5, no impl identifier); universal axiom-free bridge
  (`agree_scope`) by `rfl`. Statutory literals live only in `def specInScope` before
  the first `theorem ` marker. 「五年以下」 is INCLUSIVE (threshold itself qualifies).

### LocalTax74_23AccumulatedTaxOver3MStrict.lean

独立再抽出（一次資料）による照合・判定。BY-DESIGN / CONFIRMED。
Mechanical (script-generated), not human; transcription/structure check only, NOT legal approval.

- H/T/D/C/U: H（ONLY the 加算後累積納付税額が三百万円を超える (accumulated paid tax exceeding 3,000,000 yen) STRICT floor in 地方税法 art. 74_23(4) for the enhanced 不申告加算金額. The 政令 calculation, the 各号区分/割合 and 他項他条項 are NOT MODELLED.）,
  T（scoped needle 照合 + transcription yield + kernel 境界5区分 + lake build）,
  D（BY-DESIGN / CONFIRMED — mechanical only）,
  C（当該条文の他の数値・算定式・他項他条項は非介入）,
  U（人間の法的レビューなし、当該期間の法的評価・他条項は未判定）。

- law `325AC0000000226` (地方税法), revision `325AC0000000226_20261101_508AC0000000002`,
  raw snapshot `data/raw/325AC0000000226_20261101_508AC0000000002.law.json`, SHA-256 pin `3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53`,
  article Num 74_23, paragraph 4 (本則),
  `LawBody[2]/MainProvision/MainProvision[1]/Article:74_23/Article#74_23/Paragraph#4/ParagraphSentence/Sentence#1`.

- Normative unit `NORM|3a1260bb428cad1772df57716f21a348923dadafe309afef9a11161b2816378d` (kind EXCEPTION); dependency-free and `NOT_STARTED`.

- Needle 「とについて当該申告納税者の責めに帰すべき事由がないと認められるものがあるときは、その事実に基づく税額として政令で定めるところにより計算した金額を控除した税額）が三百万円を超えるときは、同項に規定する不申告加算」；
  ONLY the 加算後累積納付税額が三百万円を超える (accumulated paid tax exceeding 3,000,000 yen) STRICT floor in 地方税法 art. 74_23(4) for the enhanced 不申告加算金額. The 政令 calculation, the 各号区分/割合 and 他項他条項 are NOT MODELLED. The needle is verbatim inside the pinned article + paragraph
  of the raw snapshot (verbatim scoped hit). Scope verification was scoped to the
  article + paragraph of the source path, not to the whole law text.

- Boundaries: inScopeBool 0 = false (zero), inScopeBool 1 = false (small_input), inScopeBool 2_999_999 = false (threshold_below), inScopeBool 3_000_000 = false (threshold_at (exclusive)), inScopeBool 3_000_001 = true (threshold_above) — 5 distinct categories, all kernel-decided.

- Independent spec states the boundary from statutory literals only
  (single literal 3_000_000, no impl identifier); universal axiom-free bridge
  (`agree_scope`) by `rfl`. Statutory literals live only in `def specInScope` before
  the first `theorem ` marker. 「三百万円を超える」 is STRICT (threshold itself does NOT qualify).

### LocalTax90AccumulatedTaxOver3MStrict.lean

独立再抽出（一次資料）による照合・判定。BY-DESIGN / CONFIRMED。
Mechanical (script-generated), not human; transcription/structure check only, NOT legal approval.

- H/T/D/C/U: H（ONLY the 加算後累積納入税額が三百万円を超える (accumulated paid amount exceeding 3,000,000 yen) STRICT floor in 地方税法 art. 90(4) for the enhanced 不申告加算金額. The 政令 calculation, the 各号区分/割合 and 他項他条項 are NOT MODELLED.）,
  T（scoped needle 照合 + transcription yield + kernel 境界5区分 + lake build）,
  D（BY-DESIGN / CONFIRMED — mechanical only）,
  C（当該条文の他の数値・算定式・他項他条項は非介入）,
  U（人間の法的レビューなし、当該期間の法的評価・他条項は未判定）。

- law `325AC0000000226` (地方税法), revision `325AC0000000226_20261101_508AC0000000002`,
  raw snapshot `data/raw/325AC0000000226_20261101_508AC0000000002.law.json`, SHA-256 pin `3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53`,
  article Num 90, paragraph 4 (本則),
  `LawBody[2]/MainProvision/MainProvision[1]/Article:90/Article#90/Paragraph#4/ParagraphSentence/Sentence#1`.

- Normative unit `NORM|1e00b0d21975455d69d5690deb0da2968f6f516c68ac56996084f133955d9286` (kind EXCEPTION); dependency-free and `NOT_STARTED`.

- Needle 「同項各号に規定する申告、決定又は更正前の税額の計算の基礎とされていなかつたことについて当該特別徴収義務者の責めに帰すべき事由がないと認められるものがあるときは、その事実に基づく税額として政令で定めるところにより計算した金額を控除した税額）が三百万円を超えるときは、同項に規定する不」；
  ONLY the 加算後累積納入税額が三百万円を超える (accumulated paid amount exceeding 3,000,000 yen) STRICT floor in 地方税法 art. 90(4) for the enhanced 不申告加算金額. The 政令 calculation, the 各号区分/割合 and 他項他条項 are NOT MODELLED. The needle is verbatim inside the pinned article + paragraph
  of the raw snapshot (verbatim scoped hit). Scope verification was scoped to the
  article + paragraph of the source path, not to the whole law text.

- Boundaries: inScopeBool 0 = false (zero), inScopeBool 1 = false (small_input), inScopeBool 2_999_999 = false (threshold_below), inScopeBool 3_000_000 = false (threshold_at (exclusive)), inScopeBool 3_000_001 = true (threshold_above) — 5 distinct categories, all kernel-decided.

- Independent spec states the boundary from statutory literals only
  (single literal 3_000_000, no impl identifier); universal axiom-free bridge
  (`agree_scope`) by `rfl`. Statutory literals live only in `def specInScope` before
  the first `theorem ` marker. 「三百万円を超える」 is STRICT (threshold itself does NOT qualify).

