# Adversarial review — batch 363

Mechanical (not human) independent re-extraction of five dependency-free,
single-statutory-literal normative units from the pinned e-Gov snapshot of
地方税法 (law 325AC0000000226, revision 325AC0000000226_20261101_508AC0000000002).
No human legal approval is recorded here; every unit remains
`LEGAL_REVIEW_PENDING`.

The needles below were re-extracted independently from the primary sources
(一次資料) and matched verbatim against the pinned raw e-Gov JSON, scoped to the
cited article **and paragraph** of the named `source_path` — never accepted as
a number found merely somewhere in the whole law text. The queue records were
filtered with ONE mmap pass of `build/batch363_candidates.py` over
`build/task_queue.json` (880266219 bytes;
39,935
`NOT_STARTED` records; 314 narrow candidates and
481 eligible superset tasks cached under gitignored
`build/batch363_candidates.json` / `build/batch363_wide.json`). Filtering kept law id in
{325AC0000000073, 325AC0000000226}, status `NOT_STARTED`, no dependencies,
verifiable kind, empty `unhandled_conditions`, exact coverage + unique ids,
a source path traversing MainProvision only (no 附則), short scoped text
(<800 chars), a threshold marker (以上 / 以下 / 超え / 以内 / をこえ) and a
single kanji numeral >= 2. The caches were built against the CURRENT tree, so needles
already modelled by earlier batches (through batch 361) were excluded. Every
wide-cache entry was itself filtered to `NOT_STARTED` by that single mmap pass;
no second queue read was performed.

Candidates that FAILED the mandatory pre-validation were REPLACED, never
promoted. All 28 not-modelled narrow candidates with a single literal >= 2 were
rejected: the 相続税法 narrow set contributed none (no single numeral >= 2
threshold survived); 地方税法 art. 154 / 448 are 「・」 decimal fractions
(一・五リットル, 〇・〇二／〇・〇五／〇・〇九リットル, 〇・二五／〇・八キロワット)
where a mined `lit` is a numeral-only fragment of a sub-one threshold; art. 314_2 /
321 / 350 carry a `百分のN` rate or two distinct literals >= 2 (十四日以下＋十五日以上,
三分の二＋百分の一・七); art. 349_4 / 349_5 are already modelled; art. 485_4 /
614 / 696 / 700_67 / 729 / 733_25 「二百五十万円以下」 and 「三年以下の拘禁刑」
and art. 609 / 688 / 701_12 / 701_61 / 733_18 「三百万円を超える」 whole-clause
windows are needles or templates already modelled by earlier batches.
`build/batch363_select.py` therefore PASSED ALL GATES: 0. The first broad
pass (`build/batch363_select_wide.py`) was too slow to finish and was replaced by
the semantically equivalent cached pass `build/batch363_select_wide_fast.py`,
which passed 1644 needle/unit pairs. The broader `build/batch363_mine_all.py`
pass produced 324 needles over 108 distinct article+paragraphs; every
needle already present in a module header, every 「・」 decimal (art. 448), every
penalty template containing 「拘禁刑」 / 「罰金に処す」 with the statutory literal
1, every identical trimmed needle across articles, and every needle whose
difflib ratio against an existing needle reached 0.85 was rejected. Only 地方税法
appeared in the fresh wide set, so all five finalised units come from 地方税法.
Every finalised unit carries exactly one statutory literal (>= 2) in the
independent spec, attached to its threshold marker. Needles are short verbatim
substrings of their unit text; a whole-needle search finds some of these short
fragments inside comments or needles of OTHER articles' modules. Those are
different articles and different normative ids — not the same modelled unit.
A difflib near-duplicate sweep of every final needle against all modelled
needles AND pairwise among the five picks is below 0.85 in every case (maximum
pairwise ratio 0.8421, between the art. 192 and art. 530
「超える場合には、情状により」 windows — different articles, different amounts,
different subjects). All five picks are distinct queue units with distinct ids
and distinct articles (192, 530, 314_2, 152, 609).

Each candidate was then pre-validated by importing
`scripts/ci/generate_verification_evidence.py` (module import only, `main()`
NOT run), using `checks_by_module()` (730 modules at selection)
and `tq.build_tasks` for 地方税法 (38,410 tasks)
and 相続税法 (2,775 tasks), and confirming verifiable kind,
empty `unhandled_conditions`, no UNRESOLVED unit, `clause_correspondence` True with basis
`spec numerals / rate ratio in clause`, unit text inside
`scoped_article_text(law, article, needles)`, coverage exact + unique ids, a
MainProvision-only source path, SHA-256 pin, revision match, and verbatim
law/revision/needle presence in the article + paragraph of the raw JSON. All five
units passed (`build/batch363_pick.log`, `MANDATORY_PREVALIDATION_ALL_OK True`),
and the generated modules were re-checked by the same module import
(`build/batch363_final_prevalidation.out`, `MANDATORY_PREVALIDATION_ALL_OK True`,
735 modules at final check).
The generated Spec.lean files were re-checked so that statutory literals live
only inside `def specInScope` before the first `theorem ` marker, with an
independent formula (no implementation identifier), a universal axiom-free
bridge, a Decidable Bool mirror, and 5 distinct kernel-decided boundary
categories in every module. Units are genuine numeric thresholds, never
numeral-only matches; each has one spec literal >= 2 attached to its marker.
「以上」/「以下」/「以内」 are INCLUSIVE; 「を超える」/「超え」 are STRICT. No statutory
literal 1 is used as a threshold value in any spec (single spec literals:
1_000_000, 10_000_000, 28_000, 300_000, 3_000_000). The single-literal `百分のN` rule does not
apply to any of these units. All boundary examples are
kernel-decided (`by unfold ...; decide`, `by decide`), not asserted by prose.
`python scripts/ci/generate_umbrella.py` reported
`wrote 2835 unique imports from 2835 modules`, `--check` reported
`umbrella canonical: OK expected=2835 actual=2835 duplicates=0`, and
`lake.exe build` completed successfully (2838 jobs). The transcription audit
passed 900/900 checks with exit code 0 (5 new scoped yields in
`scripts/ci/transcription_audit.py` and 5 registry entries).

**This document was produced mechanically by a script, not by a human reviewer.
It is a transcription/structure check only and is NOT legal approval.**

### LocalTax192OneMillionStrict.lean

独立再抽出（一次資料）による照合・判定。BY-DESIGN / CONFIRMED。
Mechanical (script-generated), not human; transcription/structure check only, NOT legal approval.

- H/T/D/C/U: H（ONLY the 百万円を超える STRICT threshold on the 免れた税額 (unpaid tax amount exceeding 1,000,000 yen) in 地方税法 art. 192(2). The 罰金の額 computation, the 情状判断 and 他項他条項 are NOT MODELLED.）,
  T（scoped needle 照合 + transcription yield + kernel 境界5区分 + lake build）,
  D（BY-DESIGN / CONFIRMED — mechanical only）,
  C（当該条文の他の数値・算定式・他項他条項は非介入）,
  U（人間の法的レビューなし、当該期間の法的評価・他条項は未判定）。

- law `325AC0000000226` (地方税法), revision `325AC0000000226_20261101_508AC0000000002`,
  raw snapshot `data/raw/325AC0000000226_20261101_508AC0000000002.law.json`, SHA-256 pin `3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53`,
  article Num 192, paragraph 2 (本則),
  `LawBody[2]/MainProvision/MainProvision[1]/Article:192/Article#192/Paragraph#2/ParagraphSentence/Sentence#1`.

- Normative unit `NORM|f8c21bd1525aed20369ab5d6a7441a6cc402a26259c82f56c085e6374426c606` (kind EXCEPTION); dependency-free and `NOT_STARTED`.

- Needle 「百万円を超える場合には、情状により」；
  ONLY the 百万円を超える STRICT threshold on the 免れた税額 (unpaid tax amount exceeding 1,000,000 yen) in 地方税法 art. 192(2). The 罰金の額 computation, the 情状判断 and 他項他条項 are NOT MODELLED. The needle is verbatim inside the pinned article + paragraph
  of the raw snapshot (verbatim scoped hit). Scope verification was scoped to the
  article + paragraph of the source path, not to the whole law text.

- Boundaries: inScopeBool 0 = false (zero), inScopeBool 1 = false (small_input), inScopeBool 999_999 = false (threshold_below), inScopeBool 1_000_000 = false (threshold_at (exclusive)), inScopeBool 1_000_001 = true (threshold_above) — 5 distinct categories, all kernel-decided.

- Independent spec states the boundary from statutory literals only
  (single literal 1_000_000, no impl identifier); universal axiom-free bridge
  (`agree_scope`) by `rfl`. Statutory literals live only in `def specInScope` before
  the first `theorem ` marker. 「百万を超える」 is STRICT (threshold itself does NOT qualify).

### LocalTax530TenMillionStrict.lean

独立再抽出（一次資料）による照合・判定。BY-DESIGN / CONFIRMED。
Mechanical (script-generated), not human; transcription/structure check only, NOT legal approval.

- H/T/D/C/U: H（ONLY the 千万円を超える STRICT threshold on the 免れた税額 (unpaid tax amount exceeding 10,000,000 yen) in 地方税法 art. 530(2). The 罰金の額 computation, the 情状判断 and 他項他条項 are NOT MODELLED.）,
  T（scoped needle 照合 + transcription yield + kernel 境界5区分 + lake build）,
  D（BY-DESIGN / CONFIRMED — mechanical only）,
  C（当該条文の他の数値・算定式・他項他条項は非介入）,
  U（人間の法的レビューなし、当該期間の法的評価・他条項は未判定）。

- law `325AC0000000226` (地方税法), revision `325AC0000000226_20261101_508AC0000000002`,
  raw snapshot `data/raw/325AC0000000226_20261101_508AC0000000002.law.json`, SHA-256 pin `3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53`,
  article Num 530, paragraph 2 (本則),
  `LawBody[2]/MainProvision/MainProvision[2]/Article:530/Article#530/Paragraph#2/ParagraphSentence/Sentence#1`.

- Normative unit `NORM|8ffbb9a5828aeb2721ce17c063519a3788819f51aeee598f97ba8fc4653c570d` (kind EXCEPTION); dependency-free and `NOT_STARTED`.

- Needle 「千万円を超える場合には、情状により、同項の」；
  ONLY the 千万円を超える STRICT threshold on the 免れた税額 (unpaid tax amount exceeding 10,000,000 yen) in 地方税法 art. 530(2). The 罰金の額 computation, the 情状判断 and 他項他条項 are NOT MODELLED. The needle is verbatim inside the pinned article + paragraph
  of the raw snapshot (verbatim scoped hit). Scope verification was scoped to the
  article + paragraph of the source path, not to the whole law text.

- Boundaries: inScopeBool 0 = false (zero), inScopeBool 1 = false (small_input), inScopeBool 9_999_999 = false (threshold_below), inScopeBool 10_000_000 = false (threshold_at (exclusive)), inScopeBool 10_000_001 = true (threshold_above) — 5 distinct categories, all kernel-decided.

- Independent spec states the boundary from statutory literals only
  (single literal 10_000_000, no impl identifier); universal axiom-free bridge
  (`agree_scope`) by `rfl`. Statutory literals live only in `def specInScope` before
  the first `theorem ` marker. 「千万を超える」 is STRICT (threshold itself does NOT qualify).

### LocalTax314_2TwentyEightThousandStrict.lean

独立再抽出（一次資料）による照合・判定。BY-DESIGN / CONFIRMED。
Mechanical (script-generated), not human; transcription/structure check only, NOT legal approval.

- H/T/D/C/U: H（ONLY the 二万八千円を超える STRICT ceiling on the 保険料の合計額 (total premium amount exceeding 28,000 yen) in 地方税法 art. 314_2(1). The 保険料区分 ごとの控除額, the 所得控除計算 and 他項他条項 are NOT MODELLED.）,
  T（scoped needle 照合 + transcription yield + kernel 境界5区分 + lake build）,
  D（BY-DESIGN / CONFIRMED — mechanical only）,
  C（当該条文の他の数値・算定式・他項他条項は非介入）,
  U（人間の法的レビューなし、当該期間の法的評価・他条項は未判定）。

- law `325AC0000000226` (地方税法), revision `325AC0000000226_20261101_508AC0000000002`,
  raw snapshot `data/raw/325AC0000000226_20261101_508AC0000000002.law.json`, SHA-256 pin `3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53`,
  article Num 314_2, paragraph 1 (本則),
  `LawBody[2]/MainProvision/MainProvision[2]/Article:314_2/Article#314_2/Paragraph#1/Item#5/Subitem1#3/Subitem2#3/Subitem2Sentence/Column#2/Sentence#1`.

- Normative unit `NORM|fd0cfc901ce3eaf3085347e59d6539a37dcb37aa7f185d99fa7bff5e98cebbeb` (kind CONDITION); dependency-free and `NOT_STARTED`.

- Needle 「当該合計額が二万八千円を超える場合に」；
  ONLY the 二万八千円を超える STRICT ceiling on the 保険料の合計額 (total premium amount exceeding 28,000 yen) in 地方税法 art. 314_2(1). The 保険料区分 ごとの控除額, the 所得控除計算 and 他項他条項 are NOT MODELLED. The needle is verbatim inside the pinned article + paragraph
  of the raw snapshot (verbatim scoped hit). Scope verification was scoped to the
  article + paragraph of the source path, not to the whole law text.

- Boundaries: inScopeBool 0 = false (zero), inScopeBool 1 = false (small_input), inScopeBool 27_999 = false (threshold_below), inScopeBool 28_000 = false (threshold_at (exclusive)), inScopeBool 28_001 = true (threshold_above) — 5 distinct categories, all kernel-decided.

- Independent spec states the boundary from statutory literals only
  (single literal 28_000, no impl identifier); universal axiom-free bridge
  (`agree_scope`) by `rfl`. Statutory literals live only in `def specInScope` before
  the first `theorem ` marker. 「二万八千を超える」 is STRICT (threshold itself does NOT qualify).

### LocalTax152ThreeHundredThousandInclusive.lean

独立再抽出（一次資料）による照合・判定。BY-DESIGN / CONFIRMED。
Mechanical (script-generated), not human; transcription/structure check only, NOT legal approval.

- H/T/D/C/U: H（ONLY the 三十万円以下 INCLUSIVE ceiling on the 罰金 (fine of at most 300,000 yen) in 地方税法 art. 152(1). The 違反行為の構成要件, the 拘禁刑 and 他項他条項 are NOT MODELLED.）,
  T（scoped needle 照合 + transcription yield + kernel 境界5区分 + lake build）,
  D（BY-DESIGN / CONFIRMED — mechanical only）,
  C（当該条文の他の数値・算定式・他項他条項は非介入）,
  U（人間の法的レビューなし、当該期間の法的評価・他条項は未判定）。

- law `325AC0000000226` (地方税法), revision `325AC0000000226_20261101_508AC0000000002`,
  raw snapshot `data/raw/325AC0000000226_20261101_508AC0000000002.law.json`, SHA-256 pin `3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53`,
  article Num 152, paragraph 1 (本則),
  `LawBody[2]/MainProvision/MainProvision[1]/Article:152/Article#152/Paragraph#1/ParagraphSentence/Sentence#1`.

- Normative unit `NORM|19976396f25451168dba942ecbcf46ece825e70d1a26b2f9afc14de9f0aa603d` (kind REFERENCE); dependency-free and `NOT_STARTED`.

- Needle 「を受けたときは、その違反行為をした者は、三十万円以下の罰金に処す」；
  ONLY the 三十万円以下 INCLUSIVE ceiling on the 罰金 (fine of at most 300,000 yen) in 地方税法 art. 152(1). The 違反行為の構成要件, the 拘禁刑 and 他項他条項 are NOT MODELLED. The needle is verbatim inside the pinned article + paragraph
  of the raw snapshot (verbatim scoped hit). Scope verification was scoped to the
  article + paragraph of the source path, not to the whole law text.

- Boundaries: inScopeBool 0 = true (zero), inScopeBool 1 = true (small_input), inScopeBool 299_999 = true (threshold_below), inScopeBool 300_000 = true (threshold_at (inclusive)), inScopeBool 300_001 = false (threshold_above) — 5 distinct categories, all kernel-decided.

- Independent spec states the boundary from statutory literals only
  (single literal 300_000, no impl identifier); universal axiom-free bridge
  (`agree_scope`) by `rfl`. Statutory literals live only in `def specInScope` before
  the first `theorem ` marker. 「三十万以下」 is INCLUSIVE (threshold itself qualifies).

### LocalTax609ThreeMillionStrict.lean

独立再抽出（一次資料）による照合・判定。BY-DESIGN / CONFIRMED。
Mechanical (script-generated), not human; transcription/structure check only, NOT legal approval.

- H/T/D/C/U: H（ONLY the 三百万円を超える STRICT threshold on the 加算後累積納付税額 (adjusted cumulative paid tax amount exceeding 3,000,000 yen) in 地方税法 art. 609(4). The 控除額算定, the 不申告判断 and 他項他条項 are NOT MODELLED.）,
  T（scoped needle 照合 + transcription yield + kernel 境界5区分 + lake build）,
  D（BY-DESIGN / CONFIRMED — mechanical only）,
  C（当該条文の他の数値・算定式・他項他条項は非介入）,
  U（人間の法的レビューなし、当該期間の法的評価・他条項は未判定）。

- law `325AC0000000226` (地方税法), revision `325AC0000000226_20261101_508AC0000000002`,
  raw snapshot `data/raw/325AC0000000226_20261101_508AC0000000002.law.json`, SHA-256 pin `3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53`,
  article Num 609, paragraph 4 (本則),
  `LawBody[2]/MainProvision/MainProvision[2]/Article:609/Article#609/Paragraph#4/ParagraphSentence/Sentence#1`.

- Normative unit `NORM|3a63650a4f97549850f3c839dc030bed629cf0647c3ec752aa312ade4ccff28f` (kind EXCEPTION); dependency-free and `NOT_STARTED`.

- Needle 「した税額）が三百万円を超えるときは、同項」；
  ONLY the 三百万円を超える STRICT threshold on the 加算後累積納付税額 (adjusted cumulative paid tax amount exceeding 3,000,000 yen) in 地方税法 art. 609(4). The 控除額算定, the 不申告判断 and 他項他条項 are NOT MODELLED. The needle is verbatim inside the pinned article + paragraph
  of the raw snapshot (verbatim scoped hit). Scope verification was scoped to the
  article + paragraph of the source path, not to the whole law text.

- Boundaries: inScopeBool 0 = false (zero), inScopeBool 1 = false (small_input), inScopeBool 2_999_999 = false (threshold_below), inScopeBool 3_000_000 = false (threshold_at (exclusive)), inScopeBool 3_000_001 = true (threshold_above) — 5 distinct categories, all kernel-decided.

- Independent spec states the boundary from statutory literals only
  (single literal 3_000_000, no impl identifier); universal axiom-free bridge
  (`agree_scope`) by `rfl`. Statutory literals live only in `def specInScope` before
  the first `theorem ` marker. 「三百万を超える」 is STRICT (threshold itself does NOT qualify).

