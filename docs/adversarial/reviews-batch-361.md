# Adversarial review — batch 361

Mechanical (not human) independent re-extraction of five dependency-free,
single-statutory-literal normative units from the pinned e-Gov snapshot of
地方税法 (law 325AC0000000226, revision 325AC0000000226_20261101_508AC0000000002).
No human legal approval is recorded here; every unit remains
`LEGAL_REVIEW_PENDING`.

The needles below were re-extracted independently from the primary sources
(一次資料) and matched verbatim against the pinned raw e-Gov JSON, scoped to the
cited article **and paragraph** of the named `source_path` — never accepted as
a number found merely somewhere in the whole law text. The queue records were
filtered with ONE mmap pass of `build/batch361_candidates.py` over
`build/task_queue.json` (880266505 bytes;
39,946
`NOT_STARTED` records; 316 narrow candidates and
487 eligible superset tasks cached under gitignored
`build/batch361_candidates.json` / `build/batch361_wide.json`). Filtering kept law id in
{325AC0000000073, 325AC0000000226}, status `NOT_STARTED`, no dependencies,
verifiable kind, empty `unhandled_conditions`, exact coverage + unique ids,
a source path traversing MainProvision only (no 附則), short scoped text
(<800 chars), a threshold marker (以上 / 以下 / 超え / 以内 / をこえ) and a
single kanji numeral >= 2. The caches were built against the CURRENT tree, so needles
already modelled by earlier batches (through batch 359) were excluded.

Candidates that FAILED the mandatory pre-validation were REPLACED, never
promoted. All 30 not-modelled narrow candidates with a single literal >= 2 were
rejected: 相続税法 art. 38 is already modelled (InheritanceTax38FiveTenthsInclusive);
地方税法 art. 154 / 448 are 「・」 decimal fractions (一・五リットル,
〇・〇二／〇・〇五／〇・〇九リットル, 〇・二五／〇・八キロワット) where a mined
`lit` is a numeral-only fragment of a sub-one threshold; art. 314_2 / 321 / 350
carry a `百分のN` rate or two distinct literals >= 2 (十四日以下＋十五日以上,
三分の二＋百分の一・七); art. 349_4 / 349_5 are already modelled; art. 485_4 /
614 / 696 / 700_67 / 729 / 733_25 「二百五十万円以下」 and 「三年以下の拘禁刑」
and art. 609 / 688 / 701_12 / 701_61 / 733_18 「三百万円を超える」 are needles
or templates already modelled by earlier batches. `build/batch361_select.py`
therefore PASSED ALL GATES: 0. `build/batch361_select_wide.py` passed 52 units,
but they collapsed to only TWO distinct needles: 51 identical
「その違反行為をした者は、一年以下の拘禁刑又は五十万円以下」 windows (rejected —
identical trimmed needles across articles, and the 一年以下 statutory literal 1
is forbidden by the spec rule) and one art. 724(3) window. The broader
`build/batch361_mine_all.py` pass produced 532 needles over 114 distinct
article+paragraphs; every needle already present in a module header
(art. 38, 292, 314_2), every 「・」 decimal (art. 448), every 「三百万円を超える」
template (art. 609 / 688), every already-modelled penalty template (art. 485_4,
art. 73_11 納税管理人 false declaration), and every needle whose difflib ratio
against an existing needle reached 0.85 was rejected. Only 相続税法 art. 38
appeared in the 0073 wide set and it is already modelled, so all five finalised
units come from 地方税法. Every finalised unit carries exactly one statutory
literal (>= 2) in the independent spec, attached to its threshold marker. Needles
are short verbatim substrings of their unit text; a whole-needle search finds some
of these short fragments inside comments or needles of OTHER articles' modules.
Those are different articles and different normative ids — not the same modelled
unit. A difflib near-duplicate sweep of every final needle against all modelled
needles AND pairwise among the five picks is below 0.85 in every case (maximum
pairwise ratio 0.8108, between the art. 455 and art. 71_57
 「情状により…罰金の額」 prefix windows — different articles, different amounts,
different subjects). All five picks are distinct queue units with distinct ids;
their `NOT_STARTED`, dependency-free status was confirmed by one targeted mmap
pass in `build/batch361_status.py` (cached under `build/batch361_status.json`).

Each candidate was then pre-validated by importing
`scripts/ci/generate_verification_evidence.py` (module import only, `main()`
NOT run), using `checks_by_module()` (725 modules at selection)
and `tq.build_tasks` for 地方税法 (38,410 tasks)
and 相続税法 (2,775 tasks), and confirming verifiable kind,
empty `unhandled_conditions`, no UNRESOLVED unit, `clause_correspondence` True with basis
`spec numerals / rate ratio in clause`, unit text inside
`scoped_article_text(law, article, needles)`, coverage exact + unique ids, a
MainProvision-only source path, SHA-256 pin, revision match, and verbatim
law/revision/needle presence in the article + paragraph of the raw JSON. All five
units passed (`build/batch361_pick.log`, `MANDATORY_PREVALIDATION_ALL_OK True`),
and the generated modules were re-checked by the same module import
(`build/batch361_final_prevalidation.out`, `MANDATORY_PREVALIDATION_ALL_OK True`,
730 modules at final check).
The generated Spec.lean files were re-checked so that statutory literals live
only inside `def specInScope` before the first `theorem ` marker, with an
independent formula (no implementation identifier), a universal axiom-free
bridge, a Decidable Bool mirror, and 5 distinct kernel-decided boundary
categories in every module. Units are genuine numeric thresholds, never
numeral-only matches; each has one spec literal >= 2 attached to its marker.
「以上」/「以下」/「以内」 are INCLUSIVE; 「を超える」/「超え」 are STRICT. No statutory
literal 1 is used as a threshold value in any spec (single spec literals:
2, 3, 500_000, 1_000_000, 2_000_000). The single-literal `百分のN` rule does not
apply to any of these units. All boundary examples are
kernel-decided (`by unfold ...; decide`, `by decide`), not asserted by prose.
`python scripts/ci/generate_umbrella.py` reported
`wrote 2820 unique imports from 2820 modules`, `--check` reported
`umbrella canonical: OK expected=2820 actual=2820 duplicates=0`, and
`lake.exe build` completed successfully (2823 jobs). The transcription audit
passed 895/895 checks with exit code 0 (5 new scoped yields in
`scripts/ci/transcription_audit.py` and 5 registry entries).

**This document was produced mechanically by a script, not by a human reviewer.
It is a transcription/structure check only and is NOT legal approval.**

### LocalTax294_3TwoOrMoreBeneficiariesDelegation.lean

独立再抽出（一次資料）による照合・判定。BY-DESIGN / CONFIRMED。
Mechanical (script-generated), not human; transcription/structure check only, NOT legal approval.

- H/T/D/C/U: H（ONLY the 二以上 (two or more) INCLUSIVE count threshold on the 受益者 (beneficiaries) in 地方税法 art. 294_3(3). The 信託財産の給付判定 and 他項他条項 are NOT MODELLED.）,
  T（scoped needle 照合 + transcription yield + kernel 境界5区分 + lake build）,
  D（BY-DESIGN / CONFIRMED — mechanical only）,
  C（当該条文の他の数値・算定式・他項他条項は非介入）,
  U（人間の法的レビューなし、当該期間の法的評価・他条項は未判定）。

- law `325AC0000000226` (地方税法), revision `325AC0000000226_20261101_508AC0000000002`,
  raw snapshot `data/raw/325AC0000000226_20261101_508AC0000000002.law.json`, SHA-256 pin `3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53`,
  article Num 294_3, paragraph 3 (本則),
  `LawBody[2]/MainProvision/MainProvision[2]/Article:294_3/Article#294_3/Paragraph#3/ParagraphSentence/Sentence#1`.

- Normative unit `NORM|ba7653ddfd95b9dee37114d7c6f715c278050149b3cbf7481252dc97e9c771e5` (kind DELEGATION); dependency-free and `NOT_STARTED`.

- Needle 「受益者が二以上ある場合における第一項の規定の適用、前項」；
  ONLY the 二以上 (two or more) INCLUSIVE count threshold on the 受益者 (beneficiaries) in 地方税法 art. 294_3(3). The 信託財産の給付判定 and 他項他条項 are NOT MODELLED. The needle is verbatim inside the pinned article + paragraph
  of the raw snapshot (verbatim scoped hit). Scope verification was scoped to the
  article + paragraph of the source path, not to the whole law text.

- Boundaries: inScopeBool 0 = false (zero), inScopeBool 1 = false (small_input), inScopeBool 1 = false (threshold_below), inScopeBool 2 = true (threshold_at (inclusive)), inScopeBool 3 = true (threshold_above) — 5 distinct categories, all kernel-decided.

- Independent spec states the boundary from statutory literals only
  (single literal 2, no impl identifier); universal axiom-free bridge
  (`agree_scope`) by `rfl`. Statutory literals live only in `def specInScope` before
  the first `theorem ` marker. 「二以上」 is INCLUSIVE (threshold itself qualifies).

### LocalTax72_57_2ThreeMonthsInclusive.lean

独立再抽出（一次資料）による照合・判定。BY-DESIGN / CONFIRMED。
Mechanical (script-generated), not human; transcription/structure check only, NOT legal approval.

- H/T/D/C/U: H（ONLY the 三月以内 (within three months) INCLUSIVE period ceiling for the 徴収の猶予 in 地方税法 art. 72_57_2(2). The 担保徴収要件, the 百万円以下 tax-amount exception and 他項他条項 are NOT MODELLED.）,
  T（scoped needle 照合 + transcription yield + kernel 境界5区分 + lake build）,
  D（BY-DESIGN / CONFIRMED — mechanical only）,
  C（当該条文の他の数値・算定式・他項他条項は非介入）,
  U（人間の法的レビューなし、当該期間の法的評価・他条項は未判定）。

- law `325AC0000000226` (地方税法), revision `325AC0000000226_20261101_508AC0000000002`,
  raw snapshot `data/raw/325AC0000000226_20261101_508AC0000000002.law.json`, SHA-256 pin `3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53`,
  article Num 72_57_2, paragraph 2 (本則),
  `LawBody[2]/MainProvision/MainProvision[1]/Article:72_57_2/Article#72_57_2/Paragraph#2/ParagraphSentence/Sentence#2`.

- Normative unit `NORM|710106ae103c8de229fae30931206a5bdd904fd5efe244dcc6459223440a00d9` (kind EXCEPTION); dependency-free and `NOT_STARTED`.

- Needle 「その猶予の期間が三月以内である場合又は担保を徴することができない」；
  ONLY the 三月以内 (within three months) INCLUSIVE period ceiling for the 徴収の猶予 in 地方税法 art. 72_57_2(2). The 担保徴収要件, the 百万円以下 tax-amount exception and 他項他条項 are NOT MODELLED. The needle is verbatim inside the pinned article + paragraph
  of the raw snapshot (verbatim scoped hit). Scope verification was scoped to the
  article + paragraph of the source path, not to the whole law text.

- Boundaries: inScopeBool 0 = true (zero), inScopeBool 1 = true (small_input), inScopeBool 2 = true (threshold_below), inScopeBool 3 = true (threshold_at (inclusive)), inScopeBool 4 = false (threshold_above) — 5 distinct categories, all kernel-decided.

- Independent spec states the boundary from statutory literals only
  (single literal 3, no impl identifier); universal axiom-free bridge
  (`agree_scope`) by `rfl`. Statutory literals live only in `def specInScope` before
  the first `theorem ` marker. 「三以内」 is INCLUSIVE (threshold itself qualifies).

### LocalTax455FiveHundredThousandStrict.lean

独立再抽出（一次資料）による照合・判定。BY-DESIGN / CONFIRMED。
Mechanical (script-generated), not human; transcription/structure check only, NOT legal approval.

- H/T/D/C/U: H（ONLY the 五十万円を超える STRICT threshold on the 免れた税額 (unpaid tax amount exceeding 500,000 yen) in 地方税法 art. 455(4). The 罰金の額 computation, the 情状判断 and 他項他条項 are NOT MODELLED.）,
  T（scoped needle 照合 + transcription yield + kernel 境界5区分 + lake build）,
  D（BY-DESIGN / CONFIRMED — mechanical only）,
  C（当該条文の他の数値・算定式・他項他条項は非介入）,
  U（人間の法的レビューなし、当該期間の法的評価・他条項は未判定）。

- law `325AC0000000226` (地方税法), revision `325AC0000000226_20261101_508AC0000000002`,
  raw snapshot `data/raw/325AC0000000226_20261101_508AC0000000002.law.json`, SHA-256 pin `3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53`,
  article Num 455, paragraph 4 (本則),
  `LawBody[2]/MainProvision/MainProvision[2]/Article:455/Article#455/Paragraph#4/ParagraphSentence/Sentence#1`.

- Normative unit `NORM|809ee62fc9e883b627ac7c9e5e745807bfbbbe05f08225e704a1190835cc0e18` (kind EXCEPTION); dependency-free and `NOT_STARTED`.

- Needle 「前項の免れた税額が五十万円を超える場合には、情状により、同項の罰金の額」；
  ONLY the 五十万円を超える STRICT threshold on the 免れた税額 (unpaid tax amount exceeding 500,000 yen) in 地方税法 art. 455(4). The 罰金の額 computation, the 情状判断 and 他項他条項 are NOT MODELLED. The needle is verbatim inside the pinned article + paragraph
  of the raw snapshot (verbatim scoped hit). Scope verification was scoped to the
  article + paragraph of the source path, not to the whole law text.

- Boundaries: inScopeBool 0 = false (zero), inScopeBool 1 = false (small_input), inScopeBool 499_999 = false (threshold_below), inScopeBool 500_000 = false (threshold_at (exclusive)), inScopeBool 500_001 = true (threshold_above) — 5 distinct categories, all kernel-decided.

- Independent spec states the boundary from statutory literals only
  (single literal 500_000, no impl identifier); universal axiom-free bridge
  (`agree_scope`) by `rfl`. Statutory literals live only in `def specInScope` before
  the first `theorem ` marker. 「五十万を超える」 is STRICT (threshold itself does NOT qualify).

### LocalTax724OneMillionStrict.lean

独立再抽出（一次資料）による照合・判定。BY-DESIGN / CONFIRMED。
Mechanical (script-generated), not human; transcription/structure check only, NOT legal approval.

- H/T/D/C/U: H（ONLY the 百万円を超える STRICT threshold on the 免れた税額又は納入しなかつた金額 (unpaid amount exceeding 1,000,000 yen) in 地方税法 art. 724(3). The 罰金の額 computation, the 情状判断 and 他項他条項 are NOT MODELLED.）,
  T（scoped needle 照合 + transcription yield + kernel 境界5区分 + lake build）,
  D（BY-DESIGN / CONFIRMED — mechanical only）,
  C（当該条文の他の数値・算定式・他項他条項は非介入）,
  U（人間の法的レビューなし、当該期間の法的評価・他条項は未判定）。

- law `325AC0000000226` (地方税法), revision `325AC0000000226_20261101_508AC0000000002`,
  raw snapshot `data/raw/325AC0000000226_20261101_508AC0000000002.law.json`, SHA-256 pin `3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53`,
  article Num 724, paragraph 3 (本則),
  `LawBody[2]/MainProvision/MainProvision[3]/Article:724/Article#724/Paragraph#3/ParagraphSentence/Sentence#1`.

- Normative unit `NORM|73f9cbafbb751533c51805dce62f3e2143b7b32644557913c3129480e287bae9` (kind EXCEPTION); dependency-free and `NOT_STARTED`.

- Needle 「第一項の免れた税額又は前項の納入しなかつた金額が百万円を超える場合には」；
  ONLY the 百万円を超える STRICT threshold on the 免れた税額又は納入しなかつた金額 (unpaid amount exceeding 1,000,000 yen) in 地方税法 art. 724(3). The 罰金の額 computation, the 情状判断 and 他項他条項 are NOT MODELLED. The needle is verbatim inside the pinned article + paragraph
  of the raw snapshot (verbatim scoped hit). Scope verification was scoped to the
  article + paragraph of the source path, not to the whole law text.

- Boundaries: inScopeBool 0 = false (zero), inScopeBool 1 = false (small_input), inScopeBool 999_999 = false (threshold_below), inScopeBool 1_000_000 = false (threshold_at (exclusive)), inScopeBool 1_000_001 = true (threshold_above) — 5 distinct categories, all kernel-decided.

- Independent spec states the boundary from statutory literals only
  (single literal 1_000_000, no impl identifier); universal axiom-free bridge
  (`agree_scope`) by `rfl`. Statutory literals live only in `def specInScope` before
  the first `theorem ` marker. 「百万を超える」 is STRICT (threshold itself does NOT qualify).

### LocalTax71_57TwoMillionStrict.lean

独立再抽出（一次資料）による照合・判定。BY-DESIGN / CONFIRMED。
Mechanical (script-generated), not human; transcription/structure check only, NOT legal approval.

- H/T/D/C/U: H（ONLY the 二百万円を超える STRICT threshold on the 納入しなかつた金額 (unpaid amount exceeding 2,000,000 yen) in 地方税法 art. 71_57(2). The 罰金の額 computation, the 情状判断 and 他項他条項 are NOT MODELLED.）,
  T（scoped needle 照合 + transcription yield + kernel 境界5区分 + lake build）,
  D（BY-DESIGN / CONFIRMED — mechanical only）,
  C（当該条文の他の数値・算定式・他項他条項は非介入）,
  U（人間の法的レビューなし、当該期間の法的評価・他条項は未判定）。

- law `325AC0000000226` (地方税法), revision `325AC0000000226_20261101_508AC0000000002`,
  raw snapshot `data/raw/325AC0000000226_20261101_508AC0000000002.law.json`, SHA-256 pin `3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53`,
  article Num 71_57, paragraph 2 (本則),
  `LawBody[2]/MainProvision/MainProvision[1]/Article:71_57/Article#71_57/Paragraph#2/ParagraphSentence/Sentence#1`.

- Normative unit `NORM|b265cbf7e7774f8ede360ce146d35494a9a6a42e3e0cf72d679a675202d649c6` (kind EXCEPTION); dependency-free and `NOT_STARTED`.

- Needle 「前項の納入しなかつた金額が二百万円を超える場合には、情状により、同項の罰金の額」；
  ONLY the 二百万円を超える STRICT threshold on the 納入しなかつた金額 (unpaid amount exceeding 2,000,000 yen) in 地方税法 art. 71_57(2). The 罰金の額 computation, the 情状判断 and 他項他条項 are NOT MODELLED. The needle is verbatim inside the pinned article + paragraph
  of the raw snapshot (verbatim scoped hit). Scope verification was scoped to the
  article + paragraph of the source path, not to the whole law text.

- Boundaries: inScopeBool 0 = false (zero), inScopeBool 1 = false (small_input), inScopeBool 1_999_999 = false (threshold_below), inScopeBool 2_000_000 = false (threshold_at (exclusive)), inScopeBool 2_000_001 = true (threshold_above) — 5 distinct categories, all kernel-decided.

- Independent spec states the boundary from statutory literals only
  (single literal 2_000_000, no impl identifier); universal axiom-free bridge
  (`agree_scope`) by `rfl`. Statutory literals live only in `def specInScope` before
  the first `theorem ` marker. 「二百万を超える」 is STRICT (threshold itself does NOT qualify).

