# Adversarial review — batch 359

Mechanical (not human) independent re-extraction of five dependency-free,
single-statutory-literal normative units from the pinned e-Gov snapshots of
地方税法 (law 325AC0000000226, revision 325AC0000000226_20261101_508AC0000000002)
and 相続税法 (law 325AC0000000073, revision 325AC0000000073_20260401_506AC0000000008).
No human legal approval is recorded here; every unit remains
`LEGAL_REVIEW_PENDING`.

The needles below were re-extracted independently from the primary sources
(一次資料) and matched verbatim against the pinned raw e-Gov JSON, scoped to the
cited article **and paragraph** of the named `source_path` — never accepted as
a number found merely somewhere in the whole law text. The queue records were
filtered with ONE mmap pass of `build/batch359_candidates.py` over
`build/task_queue.json` (880266895 bytes;
39,961
`NOT_STARTED` records; 322 narrow candidates and
498 eligible superset tasks cached under gitignored
`build/batch359_candidates.json` / `build/batch359_wide.json`). Filtering kept law id in
{325AC0000000073, 325AC0000000226}, status `NOT_STARTED`, no dependencies,
verifiable kind, empty `unhandled_conditions`, exact coverage + unique ids,
a source path traversing MainProvision only (no 附則), short scoped text
(<800 chars), a threshold marker (以上 / 以下 / 超え / 以内 / をこえ) and a
single kanji numeral >= 2. The caches were built against the CURRENT tree, so needles
already modelled by earlier batches (through batch 357) were excluded.

Candidates that FAILED the mandatory pre-validation were REPLACED, never
promoted. Every 地方税法 art. 448 hit was rejected: 〇・〇二 / 〇・〇五 /
〇・〇九リットル and 〇・二五 / 〇・八キロワット are 「・」 decimal fractions, so a
mined `lit` such as 9, 5 or 2 is a numeral-only fragment of a sub-one decimal
threshold, not a genuine standalone literal >= 2. All art. 461 / 485_4 / 542 /
614 / 696 / 700_67 / 701_66 / 729 / 733_25 「二百五十万円以下」 and
「三年以下の拘禁刑」 hits were rejected because their normative ids or trimmed
needles are already modelled by earlier batches. The 相続税法 art. 52
「五以上である場合における延」 window was rejected because its article and
literal are already modelled (InheritanceTax52FiveTenthsInclusive); art. 38 was
kept instead as a distinct article and kind. The art. 609 / 688 / 701_12 /
701_61 / 733_18 「三百万円を超える」 windows were rejected because their
difflib ratios against the modelled LocalTax483 / LocalTax721 needles are
>= 0.82. All 「一年以下」 penalty hits were rejected because the spec rule
forbids a statutory literal 1, and every `百分のN` rate clause was rejected
because it poisons the `spec numerals / rate ratio in clause` basis. The
105 wide-validated units collapsed to only 14 distinct trimmed needles because
many articles share one template (e.g. 「前項の免れた税額が…」 or
「情状により、同項の罰金の額は、同項の規定にかかわらず、…」); pairwise
difflib inside a template is 0.88–0.94, so at most ONE needle per template was
kept. The art. 724 「情状により、当該各項の…百万円を超える」 window was
rejected after it scored 0.8767 against the selected art. 144_41 window.
Every finalised unit carries exactly one statutory literal (>= 2) in the
independent spec, attached to its threshold marker. Needles are short verbatim
substrings of their unit text; a whole-needle search finds some of these short
fragments inside comments of OTHER articles' modules. Those are different
articles and different normative ids — not the same modelled unit. A difflib
near-duplicate sweep of every final needle against all modelled needles AND
pairwise among the five picks is below 0.85 in every case (maximum pairwise
ratio 0.6316). Four picks are wide-cache-only tasks
whose short `norm_fragment` carries no threshold marker; their `NOT_STARTED`,
dependency-free status was confirmed by one targeted mmap pass in
`build/batch359_status.py` (cached under `build/batch359_status.json`).

Each candidate was then pre-validated by importing
`scripts/ci/generate_verification_evidence.py` (module import only, `main()`
NOT run), using `checks_by_module()` (720 modules at selection)
and `tq.build_tasks` for 地方税法 (38,410 tasks)
and 相続税法 (2,775 tasks), and confirming verifiable kind,
empty `unhandled_conditions`, no UNRESOLVED unit, `clause_correspondence` True with basis
`spec numerals / rate ratio in clause`, unit text inside
`scoped_article_text(law, article, needles)`, coverage exact + unique ids, a
MainProvision-only source path, SHA-256 pin, revision match, and verbatim
law/revision/needle presence in the article + paragraph of the raw JSON. All five
units passed (`build/batch359_candidates.log`, `build/batch359_mine.log`,
`build/batch359_status.log`, `build/batch359_pick.log`,
`MANDATORY_PREVALIDATION_ALL_OK True`), and the generated modules were
re-checked by the same module import (`build/batch359_final_prevalidation.out`,
`MANDATORY_PREVALIDATION_ALL_OK True`).
The generated Spec.lean files were re-checked so that statutory literals live
only inside `def specInScope` before the first `theorem ` marker, with an
independent formula (no implementation identifier), a universal axiom-free
bridge, a Decidable Bool mirror, and 5 distinct kernel-decided boundary
categories in every module. Units are genuine numeric thresholds, never
numeral-only matches; each has one spec literal >= 2 attached to its marker.
「以上」/「以下」/「以内」 are INCLUSIVE; 「を超える」/「超え」 are STRICT. No statutory
literal 1 is used as a threshold value in any spec (single spec literals:
5, 300_000, 500_000, 5_000_000, 2_000_000). The single-literal `百分のN` rule does not
apply to any of these units; the 相続税法 art. 38 unit states the 十分の五
(five-tenths) ratio as a Nat count of tenths, so the spec literal 5 is the
exact numerator of the clause's 十分 denominator. All boundary examples are
kernel-decided (`by unfold ...; decide`, `by decide`), not asserted by prose.
`python scripts/ci/generate_umbrella.py` reported
`wrote 2805 unique imports from 2805 modules`, `--check` reported
`umbrella canonical: OK expected=2805 actual=2805 duplicates=0`, and
`lake.exe build` completed successfully (2808 jobs). The transcription audit
passed 890/890 checks with exit code 0 (5 new scoped yields in
`scripts/ci/transcription_audit.py` and 5 registry entries).

**This document was produced mechanically by a script, not by a human reviewer.
It is a transcription/structure check only and is NOT legal approval.**

### InheritanceTax38FiveTenthsInclusive.lean

独立再抽出（一次資料）による照合・判定。BY-DESIGN / CONFIRMED。
Mechanical (script-generated), not human; transcription/structure check only, NOT legal approval.

- H/T/D/C/U: H（ONLY the 十分の五以上 (five-tenths or more) INCLUSIVE ratio threshold for the 延納年割額 division in 相続税法 art. 38(2). The spec variable is the number of tenths; the statutory 十分 denominator is fixed by the clause. The 延納税額 computation and 他項他条項 are NOT MODELLED.）,
  T（scoped needle 照合 + transcription yield + kernel 境界5区分 + lake build）,
  D（BY-DESIGN / CONFIRMED — mechanical only）,
  C（当該条文の他の数値・算定式・他項他条項は非介入）,
  U（人間の法的レビューなし、当該期間の法的評価・他条項は未判定）。

- law `325AC0000000073` (相続税法), revision `325AC0000000073_20260401_506AC0000000008`,
  raw snapshot `data/raw/325AC0000000073_20260401_506AC0000000008.law.json`, SHA-256 pin `c01bb9be910ce849c82e26f1dd5d262ddf5bb55a1bf042512451460f275043a7`,
  article Num 38, paragraph 2 (本則),
  `LawBody[3]/MainProvision/MainProvision[5]/Article:38/Article#38/Paragraph#2/ParagraphSentence/Sentence#1`.

- Normative unit `NORM|14895b5a37272601c3b08d05bca8d37d6a111634b926807c4c5375f179de1131` (kind DELEGATION); dependency-free and `NOT_STARTED`.

- Needle 「五以上である場合には、延納税額を不動産等の価額」；
  ONLY the 十分の五以上 (five-tenths or more) INCLUSIVE ratio threshold for the 延納年割額 division in 相続税法 art. 38(2). The spec variable is the number of tenths; the statutory 十分 denominator is fixed by the clause. The 延納税額 computation and 他項他条項 are NOT MODELLED. The needle is verbatim inside the pinned article + paragraph
  of the raw snapshot (verbatim scoped hit). Scope verification was scoped to the
  article + paragraph of the source path, not to the whole law text.

- Boundaries: inScopeBool 0 = false (zero), inScopeBool 1 = false (small_input), inScopeBool 4 = false (threshold_below), inScopeBool 5 = true (threshold_at (inclusive)), inScopeBool 6 = true (threshold_above) — 5 distinct categories, all kernel-decided.

- Independent spec states the boundary from statutory literals only
  (single literal 5, no impl identifier); universal axiom-free bridge
  (`agree_scope`) by `rfl`. Statutory literals live only in `def specInScope` before
  the first `theorem ` marker. 「五以上」 is INCLUSIVE (threshold itself qualifies).

### LocalTax80ThreeHundredThousandInclusive.lean

独立再抽出（一次資料）による照合・判定。BY-DESIGN / CONFIRMED。
Mechanical (script-generated), not human; transcription/structure check only, NOT legal approval.

- H/T/D/C/U: H（ONLY the 三十万円以下 (a fine of at most 300,000 yen for a false declaration of a 納税管理人) INCLUSIVE ceiling in 地方税法 art. 80(1). The 虚偽の申告手段, the 承認・認定 and 他項他条項 are NOT MODELLED.）,
  T（scoped needle 照合 + transcription yield + kernel 境界5区分 + lake build）,
  D（BY-DESIGN / CONFIRMED — mechanical only）,
  C（当該条文の他の数値・算定式・他項他条項は非介入）,
  U（人間の法的レビューなし、当該期間の法的評価・他条項は未判定）。

- law `325AC0000000226` (地方税法), revision `325AC0000000226_20261101_508AC0000000002`,
  raw snapshot `data/raw/325AC0000000226_20261101_508AC0000000002.law.json`, SHA-256 pin `3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53`,
  article Num 80, paragraph 1 (本則),
  `LawBody[2]/MainProvision/MainProvision[1]/Article:80/Article#80/Paragraph#1/ParagraphSentence/Sentence#1`.

- Normative unit `NORM|ed044a065878357c3acee071aadacee640d0f397e5adadd44dc0926e1fb5e67a` (kind REFERENCE); dependency-free and `NOT_STARTED`.

- Needle 「その違反行為をした者は、三十万円以下」；
  ONLY the 三十万円以下 (a fine of at most 300,000 yen for a false declaration of a 納税管理人) INCLUSIVE ceiling in 地方税法 art. 80(1). The 虚偽の申告手段, the 承認・認定 and 他項他条項 are NOT MODELLED. The needle is verbatim inside the pinned article + paragraph
  of the raw snapshot (verbatim scoped hit). Scope verification was scoped to the
  article + paragraph of the source path, not to the whole law text.

- Boundaries: inScopeBool 0 = true (zero), inScopeBool 1 = true (small_input), inScopeBool 299_999 = true (threshold_below), inScopeBool 300_000 = true (threshold_at (inclusive)), inScopeBool 300_001 = false (threshold_above) — 5 distinct categories, all kernel-decided.

- Independent spec states the boundary from statutory literals only
  (single literal 300_000, no impl identifier); universal axiom-free bridge
  (`agree_scope`) by `rfl`. Statutory literals live only in `def specInScope` before
  the first `theorem ` marker. 「三十万以下」 is INCLUSIVE (threshold itself qualifies).

### LocalTax281FiveHundredThousandStrict.lean

独立再抽出（一次資料）による照合・判定。BY-DESIGN / CONFIRMED。
Mechanical (script-generated), not human; transcription/structure check only, NOT legal approval.

- H/T/D/C/U: H（ONLY the 五十万円を超える STRICT threshold on the 免れた税額 (unpaid tax amount exceeding 500,000 yen) in 地方税法 art. 281(5). The 罰金の額 computation, the 情状判断 and 他項他条項 are NOT MODELLED.）,
  T（scoped needle 照合 + transcription yield + kernel 境界5区分 + lake build）,
  D（BY-DESIGN / CONFIRMED — mechanical only）,
  C（当該条文の他の数値・算定式・他項他条項は非介入）,
  U（人間の法的レビューなし、当該期間の法的評価・他条項は未判定）。

- law `325AC0000000226` (地方税法), revision `325AC0000000226_20261101_508AC0000000002`,
  raw snapshot `data/raw/325AC0000000226_20261101_508AC0000000002.law.json`, SHA-256 pin `3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53`,
  article Num 281, paragraph 5 (本則),
  `LawBody[2]/MainProvision/MainProvision[1]/Article:281/Article#281/Paragraph#5/ParagraphSentence/Sentence#1`.

- Normative unit `NORM|c3cf28b90515e2f1918b436ec5422e3902b838352bddbd6f8962a3092f017fa0` (kind EXCEPTION); dependency-free and `NOT_STARTED`.

- Needle 「前項の免れた税額が五十万円を超える」；
  ONLY the 五十万円を超える STRICT threshold on the 免れた税額 (unpaid tax amount exceeding 500,000 yen) in 地方税法 art. 281(5). The 罰金の額 computation, the 情状判断 and 他項他条項 are NOT MODELLED. The needle is verbatim inside the pinned article + paragraph
  of the raw snapshot (verbatim scoped hit). Scope verification was scoped to the
  article + paragraph of the source path, not to the whole law text.

- Boundaries: inScopeBool 0 = false (zero), inScopeBool 1 = false (small_input), inScopeBool 499_999 = false (threshold_below), inScopeBool 500_000 = false (threshold_at (exclusive)), inScopeBool 500_001 = true (threshold_above) — 5 distinct categories, all kernel-decided.

- Independent spec states the boundary from statutory literals only
  (single literal 500_000, no impl identifier); universal axiom-free bridge
  (`agree_scope`) by `rfl`. Statutory literals live only in `def specInScope` before
  the first `theorem ` marker. 「五十万を超える」 is STRICT (threshold itself does NOT qualify).

### LocalTax144_41FiveMillionStrict.lean

独立再抽出（一次資料）による照合・判定。BY-DESIGN / CONFIRMED。
Mechanical (script-generated), not human; transcription/structure check only, NOT legal approval.

- H/T/D/C/U: H（ONLY the 五百万円を超える STRICT threshold on the 罰金の額上限 (a fine ceiling exceeding 5,000,000 yen) in 地方税法 art. 144_41(6). The 免れた税額 computation, the 情状判断 and 他項他条項 are NOT MODELLED.）,
  T（scoped needle 照合 + transcription yield + kernel 境界5区分 + lake build）,
  D（BY-DESIGN / CONFIRMED — mechanical only）,
  C（当該条文の他の数値・算定式・他項他条項は非介入）,
  U（人間の法的レビューなし、当該期間の法的評価・他条項は未判定）。

- law `325AC0000000226` (地方税法), revision `325AC0000000226_20261101_508AC0000000002`,
  raw snapshot `data/raw/325AC0000000226_20261101_508AC0000000002.law.json`, SHA-256 pin `3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53`,
  article Num 144_41, paragraph 6 (本則),
  `LawBody[2]/MainProvision/MainProvision[1]/Article:144_41/Article#144_41/Paragraph#6/ParagraphSentence/Sentence#1`.

- Normative unit `NORM|778b1b94075c1b9084357eb24abf76dff53bb7e17d18fb885e00014de989b384` (kind EXCEPTION); dependency-free and `NOT_STARTED`.

- Needle 「情状により、同項の罰金の額は、同項の規定にかかわらず、五百万円を超える」；
  ONLY the 五百万円を超える STRICT threshold on the 罰金の額上限 (a fine ceiling exceeding 5,000,000 yen) in 地方税法 art. 144_41(6). The 免れた税額 computation, the 情状判断 and 他項他条項 are NOT MODELLED. The needle is verbatim inside the pinned article + paragraph
  of the raw snapshot (verbatim scoped hit). Scope verification was scoped to the
  article + paragraph of the source path, not to the whole law text.

- Boundaries: inScopeBool 0 = false (zero), inScopeBool 1 = false (small_input), inScopeBool 4_999_999 = false (threshold_below), inScopeBool 5_000_000 = false (threshold_at (exclusive)), inScopeBool 5_000_001 = true (threshold_above) — 5 distinct categories, all kernel-decided.

- Independent spec states the boundary from statutory literals only
  (single literal 5_000_000, no impl identifier); universal axiom-free bridge
  (`agree_scope`) by `rfl`. Statutory literals live only in `def specInScope` before
  the first `theorem ` marker. 「五百万を超える」 is STRICT (threshold itself does NOT qualify).

### LocalTax324TwoMillionStrict.lean

独立再抽出（一次資料）による照合・判定。BY-DESIGN / CONFIRMED。
Mechanical (script-generated), not human; transcription/structure check only, NOT legal approval.

- H/T/D/C/U: H（ONLY the 二百万円を超える STRICT threshold on the 納入しなかつた金額 (unpaid amount exceeding 2,000,000 yen) in 地方税法 art. 324(4). The 罰金の額計算, the 情状判断 and 他項他条項 are NOT MODELLED.）,
  T（scoped needle 照合 + transcription yield + kernel 境界5区分 + lake build）,
  D（BY-DESIGN / CONFIRMED — mechanical only）,
  C（当該条文の他の数値・算定式・他項他条項は非介入）,
  U（人間の法的レビューなし、当該期間の法的評価・他条項は未判定）。

- law `325AC0000000226` (地方税法), revision `325AC0000000226_20261101_508AC0000000002`,
  raw snapshot `data/raw/325AC0000000226_20261101_508AC0000000002.law.json`, SHA-256 pin `3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53`,
  article Num 324, paragraph 4 (本則),
  `LawBody[2]/MainProvision/MainProvision[2]/Article:324/Article#324/Paragraph#4/ParagraphSentence/Sentence#1`.

- Normative unit `NORM|774efd73c5d3e8ab66cd17e7d1631f9d4d002fdebee3b8df4220822a7f6d1bde` (kind EXCEPTION); dependency-free and `NOT_STARTED`.

- Needle 「前項の納入しなかつた金額が二百万円を超える」；
  ONLY the 二百万円を超える STRICT threshold on the 納入しなかつた金額 (unpaid amount exceeding 2,000,000 yen) in 地方税法 art. 324(4). The 罰金の額計算, the 情状判断 and 他項他条項 are NOT MODELLED. The needle is verbatim inside the pinned article + paragraph
  of the raw snapshot (verbatim scoped hit). Scope verification was scoped to the
  article + paragraph of the source path, not to the whole law text.

- Boundaries: inScopeBool 0 = false (zero), inScopeBool 1 = false (small_input), inScopeBool 1_999_999 = false (threshold_below), inScopeBool 2_000_000 = false (threshold_at (exclusive)), inScopeBool 2_000_001 = true (threshold_above) — 5 distinct categories, all kernel-decided.

- Independent spec states the boundary from statutory literals only
  (single literal 2_000_000, no impl identifier); universal axiom-free bridge
  (`agree_scope`) by `rfl`. Statutory literals live only in `def specInScope` before
  the first `theorem ` marker. 「二百万を超える」 is STRICT (threshold itself does NOT qualify).

