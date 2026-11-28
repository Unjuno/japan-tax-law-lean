# Adversarial review — batch 357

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
filtered with ONE mmap pass of `build/batch357_candidates.py` over
`build/task_queue.json` (880267623 bytes;
39,989
`NOT_STARTED` records; 330 narrow candidates and
520 eligible superset tasks cached under gitignored
`build/batch357_candidates.json` / `build/batch357_wide.json`). Filtering kept law id in
{325AC0000000073, 325AC0000000226}, status `NOT_STARTED`, no dependencies,
verifiable kind, empty `unhandled_conditions`, exact coverage + unique ids,
a source path traversing MainProvision only (no 附則), short scoped text
(<800 chars), a threshold marker (以上 / 以下 / 超え / 以内 / をこえ) and a
single kanji numeral >= 2. The caches were built against the CURRENT tree, so needles
already modelled by earlier batches (through batch 355) were excluded.

Candidates that FAILED the mandatory pre-validation were REPLACED, never
promoted. Every 地方税法 art. 448 hit was rejected: 〇・〇二 / 〇・〇九リットル
and 〇・二五キロワット are 「・」 decimal fractions, so a mined `lit` such as
9 or 2 is a numeral-only fragment of a sub-one decimal threshold, not a
genuine standalone literal >= 2. The art. 294_3 「受益者が二以上ある場合」
candidate was rejected because its queue record is not `NOT_STARTED`. The
art. 349_4 / 349_5 / 350 / 321 / 365 / 314_2 / 314_4 candidates were rejected
because their clauses carry a `百分のN` rate that poisons the
`spec numerals / rate ratio in clause` basis. All art. 169 / 201 / 286 / 374 /
74_28 penalty candidates were rejected because their normative ids are already
modelled in the tree. Twelve art. 461 / 485_4 / 542 / 614 / 696 / 700_67 /
701_19 / 701_66 / 729 / 733_25 「二百五十万円以下」 hits shared an identical
trimmed needle, so only ONE was kept (art. 542). Two long 「三百万円を超える」
windows (art. 483 and art. 609) had pairwise difflib >= 0.85, so the art. 609
window was replaced by a distinct short art. 721 window. Every finalised unit
carries exactly one statutory literal (>= 2) in the independent spec, attached
to its threshold marker. Needles are short verbatim substrings of their unit
text; a whole-needle search finds some of these short fragments inside comments
of OTHER articles' modules. Those are different articles and different
normative ids — not the same modelled unit. A difflib near-duplicate sweep of
every final needle against all modelled needles AND pairwise among the five
picks is below 0.85 in every case (maximum pairwise ratio
0.4706).

Each candidate was then pre-validated by importing
`scripts/ci/generate_verification_evidence.py` (module import only, `main()`
NOT run), using `checks_by_module()` (715 modules at selection)
and `tq.build_tasks` for 地方税法 (38,410 tasks)
and 相続税法 (2,775 tasks), and confirming verifiable kind,
empty `unhandled_conditions`, no UNRESOLVED unit, `clause_correspondence` True with basis
`spec numerals / rate ratio in clause`, unit text inside
`scoped_article_text(law, article, needles)`, coverage exact + unique ids, a
MainProvision-only source path, SHA-256 pin, revision match, and verbatim
law/revision/needle presence in the article + paragraph of the raw JSON. All five
units passed (`build/batch357_candidates.log`, `build/batch357_mine.log`,
`build/batch357_pick.log`, `MANDATORY_PREVALIDATION_ALL_OK True`).
The generated Spec.lean files were re-checked so that statutory literals live
only inside `def specInScope` before the first `theorem ` marker, with an
independent formula (no implementation identifier), a universal axiom-free
bridge, a Decidable Bool mirror, and 5 distinct kernel-decided boundary
categories in every module. Units are genuine numeric thresholds, never
numeral-only matches; each has one spec literal >= 2 attached to its marker.
「以上」/「以下」/「以内」 are INCLUSIVE; 「を超える」/「超え」 are STRICT. No statutory
literal 1 is used as a threshold value in any spec (single spec literals:
3, 2_500_000, 3_000_000, 3_000_000, 5). The single-literal `百分のN` rule does not
apply to any of these units; the 相続税法 art. 52 unit states the 十分の五
(five-tenths) ratio as a Nat count of tenths, so the spec literal 5 is the
exact numerator of the clause's 十分 denominator. All boundary examples are
kernel-decided (`by unfold ...; decide`, `by decide`), not asserted by prose.
`python scripts/ci/generate_umbrella.py` reported
`wrote 2790 unique imports from 2790 modules`, `--check` reported
`umbrella canonical: OK expected=2790 actual=2790 duplicates=0`, and
`lake.exe build` completed successfully (2793 jobs). The transcription audit
passed 885/885 checks with exit code 0 (5 new scoped yields in
`scripts/ci/transcription_audit.py` and 5 registry entries).

**This document was produced mechanically by a script, not by a human reviewer.
It is a transcription/structure check only and is NOT legal approval.**

### LocalTax461ThreeYearsInclusive.lean

独立再抽出（一次資料）による照合・判定。BY-DESIGN / CONFIRMED。
Mechanical (script-generated), not human; transcription/structure check only, NOT legal approval.

- H/T/D/C/U: H（ONLY the 三年以下 (an imprisonment term of at most three years for concealing property to evade 軽自動車税 collection) INCLUSIVE ceiling in 地方税法 art. 461(1). The 財産隠蔽手段, the 罰金 amount and 他項他条項 are NOT MODELLED.）,
  T（scoped needle 照合 + transcription yield + kernel 境界5区分 + lake build）,
  D（BY-DESIGN / CONFIRMED — mechanical only）,
  C（当該条文の他の数値・算定式・他項他条項は非介入）,
  U（人間の法的レビューなし、当該期間の法的評価・他条項は未判定）。

- law `325AC0000000226` (地方税法), revision `325AC0000000226_20261101_508AC0000000002`,
  raw snapshot `data/raw/325AC0000000226_20261101_508AC0000000002.law.json`, SHA-256 pin `3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53`,
  article Num 461, paragraph 1 (本則),
  `LawBody[2]/MainProvision/MainProvision[2]/Article:461/Article#461/Paragraph#1/ParagraphSentence/Sentence#1`.

- Normative unit `NORM|1564272958735451890bd3fc96acc7ab805236273b7169ff169994539a063632` (kind CONDITION); dependency-free and `NOT_STARTED`.

- Needle 「、その者は、三年以下の拘禁刑若し」；
  ONLY the 三年以下 (an imprisonment term of at most three years for concealing property to evade 軽自動車税 collection) INCLUSIVE ceiling in 地方税法 art. 461(1). The 財産隠蔽手段, the 罰金 amount and 他項他条項 are NOT MODELLED. The needle is verbatim inside the pinned article + paragraph
  of the raw snapshot (verbatim scoped hit). Scope verification was scoped to the
  article + paragraph of the source path, not to the whole law text.

- Boundaries: inScopeBool 0 = true (zero), inScopeBool 1 = true (small_input), inScopeBool 2 = true (threshold_below), inScopeBool 3 = true (threshold_at (inclusive)), inScopeBool 4 = false (threshold_above) — 5 distinct categories, all kernel-decided.

- Independent spec states the boundary from statutory literals only
  (single literal 3, no impl identifier); universal axiom-free bridge
  (`agree_scope`) by `rfl`. Statutory literals live only in `def specInScope` before
  the first `theorem ` marker. 「三以下」 is INCLUSIVE (threshold itself qualifies).

### LocalTax542TwoMillionFiveHundredThousandInclusive.lean

独立再抽出（一次資料）による照合・判定。BY-DESIGN / CONFIRMED。
Mechanical (script-generated), not human; transcription/structure check only, NOT legal approval.

- H/T/D/C/U: H（ONLY the 二百五十万円以下 (a fine of at most 2,500,000 yen for concealing property to evade 鉱産税 collection) INCLUSIVE ceiling in 地方税法 art. 542(1). The 財産隠蔽手段, the 拘禁刑 term and 他項他条項 are NOT MODELLED.）,
  T（scoped needle 照合 + transcription yield + kernel 境界5区分 + lake build）,
  D（BY-DESIGN / CONFIRMED — mechanical only）,
  C（当該条文の他の数値・算定式・他項他条項は非介入）,
  U（人間の法的レビューなし、当該期間の法的評価・他条項は未判定）。

- law `325AC0000000226` (地方税法), revision `325AC0000000226_20261101_508AC0000000002`,
  raw snapshot `data/raw/325AC0000000226_20261101_508AC0000000002.law.json`, SHA-256 pin `3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53`,
  article Num 542, paragraph 1 (本則),
  `LawBody[2]/MainProvision/MainProvision[2]/Article:542/Article#542/Paragraph#1/ParagraphSentence/Sentence#1`.

- Normative unit `NORM|9659f1b98f4bb539c17f6fb906129b954d892aaacd76e67716929753c0bf31a1` (kind CONDITION); dependency-free and `NOT_STARTED`.

- Needle 「以下の拘禁刑若しくは二百五十万円以下」；
  ONLY the 二百五十万円以下 (a fine of at most 2,500,000 yen for concealing property to evade 鉱産税 collection) INCLUSIVE ceiling in 地方税法 art. 542(1). The 財産隠蔽手段, the 拘禁刑 term and 他項他条項 are NOT MODELLED. The needle is verbatim inside the pinned article + paragraph
  of the raw snapshot (verbatim scoped hit). Scope verification was scoped to the
  article + paragraph of the source path, not to the whole law text.

- Boundaries: inScopeBool 0 = true (zero), inScopeBool 1 = true (small_input), inScopeBool 2_499_999 = true (threshold_below), inScopeBool 2_500_000 = true (threshold_at (inclusive)), inScopeBool 2_500_001 = false (threshold_above) — 5 distinct categories, all kernel-decided.

- Independent spec states the boundary from statutory literals only
  (single literal 2_500_000, no impl identifier); universal axiom-free bridge
  (`agree_scope`) by `rfl`. Statutory literals live only in `def specInScope` before
  the first `theorem ` marker. 「二百五十万以下」 is INCLUSIVE (threshold itself qualifies).

### LocalTax483ThreeMillionStrict.lean

独立再抽出（一次資料）による照合・判定。BY-DESIGN / CONFIRMED。
Mechanical (script-generated), not human; transcription/structure check only, NOT legal approval.

- H/T/D/C/U: H（ONLY the 三百万円を超える STRICT ceiling on the 加算後累積納付税額 (unreported additional tax total for a 申告納税者 exceeding 3,000,000 yen) in 地方税法 art. 483(4). The 不申告加算金額 computation, the 各号区分 and 他項他条項 are NOT MODELLED.）,
  T（scoped needle 照合 + transcription yield + kernel 境界5区分 + lake build）,
  D（BY-DESIGN / CONFIRMED — mechanical only）,
  C（当該条文の他の数値・算定式・他項他条項は非介入）,
  U（人間の法的レビューなし、当該期間の法的評価・他条項は未判定）。

- law `325AC0000000226` (地方税法), revision `325AC0000000226_20261101_508AC0000000002`,
  raw snapshot `data/raw/325AC0000000226_20261101_508AC0000000002.law.json`, SHA-256 pin `3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53`,
  article Num 483, paragraph 4 (本則),
  `LawBody[2]/MainProvision/MainProvision[2]/Article:483/Article#483/Paragraph#4/ParagraphSentence/Sentence#1`.

- Normative unit `NORM|3513081c528f3779748fb1f24cb1d23b0675b82ffe3d74bab288d44d63049aa7` (kind EXCEPTION); dependency-free and `NOT_STARTED`.

- Needle 「、決定又は更正前の税額（還付金の額に相当する税額を含む。）の計算の基礎とされていなかつたことについて当該申告納税者の責めに帰すべき事由がないと認められるものがあるときは、その事実に基づく税額として政令で定めるところにより計算した金額を控除した税額）が三百万円を超えるときは、同項に規定する不申告加算金額は、」；
  ONLY the 三百万円を超える STRICT ceiling on the 加算後累積納付税額 (unreported additional tax total for a 申告納税者 exceeding 3,000,000 yen) in 地方税法 art. 483(4). The 不申告加算金額 computation, the 各号区分 and 他項他条項 are NOT MODELLED. The needle is verbatim inside the pinned article + paragraph
  of the raw snapshot (verbatim scoped hit). Scope verification was scoped to the
  article + paragraph of the source path, not to the whole law text.

- Boundaries: inScopeBool 0 = false (zero), inScopeBool 1 = false (small_input), inScopeBool 2_999_999 = false (threshold_below), inScopeBool 3_000_000 = false (threshold_at (exclusive)), inScopeBool 3_000_001 = true (threshold_above) — 5 distinct categories, all kernel-decided.

- Independent spec states the boundary from statutory literals only
  (single literal 3_000_000, no impl identifier); universal axiom-free bridge
  (`agree_scope`) by `rfl`. Statutory literals live only in `def specInScope` before
  the first `theorem ` marker. 「三百万を超える」 is STRICT (threshold itself does NOT qualify).

### LocalTax721ThreeMillionStrict.lean

独立再抽出（一次資料）による照合・判定。BY-DESIGN / CONFIRMED。
Mechanical (script-generated), not human; transcription/structure check only, NOT legal approval.

- H/T/D/C/U: H（ONLY the 三百万円を超える STRICT ceiling on the 加算後累積納入税額 (unreported additional tax total for a 特別徴収義務者 exceeding 3,000,000 yen) in 地方税法 art. 721(4). The 不申告加算金額 computation, the 各号区分 and 他項他条項 are NOT MODELLED.）,
  T（scoped needle 照合 + transcription yield + kernel 境界5区分 + lake build）,
  D（BY-DESIGN / CONFIRMED — mechanical only）,
  C（当該条文の他の数値・算定式・他項他条項は非介入）,
  U（人間の法的レビューなし、当該期間の法的評価・他条項は未判定）。

- law `325AC0000000226` (地方税法), revision `325AC0000000226_20261101_508AC0000000002`,
  raw snapshot `data/raw/325AC0000000226_20261101_508AC0000000002.law.json`, SHA-256 pin `3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53`,
  article Num 721, paragraph 4 (本則),
  `LawBody[2]/MainProvision/MainProvision[3]/Article:721/Article#721/Paragraph#4/ParagraphSentence/Sentence#1`.

- Normative unit `NORM|f8cdf738a240adcc0a670695211c9f4593aa86e3dc6c32a5500a5076cf802a95` (kind EXCEPTION); dependency-free and `NOT_STARTED`.

- Needle 「三百万円を超えるときは、同項に規定す」；
  ONLY the 三百万円を超える STRICT ceiling on the 加算後累積納入税額 (unreported additional tax total for a 特別徴収義務者 exceeding 3,000,000 yen) in 地方税法 art. 721(4). The 不申告加算金額 computation, the 各号区分 and 他項他条項 are NOT MODELLED. The needle is verbatim inside the pinned article + paragraph
  of the raw snapshot (verbatim scoped hit). Scope verification was scoped to the
  article + paragraph of the source path, not to the whole law text.

- Boundaries: inScopeBool 0 = false (zero), inScopeBool 1 = false (small_input), inScopeBool 2_999_999 = false (threshold_below), inScopeBool 3_000_000 = false (threshold_at (exclusive)), inScopeBool 3_000_001 = true (threshold_above) — 5 distinct categories, all kernel-decided.

- Independent spec states the boundary from statutory literals only
  (single literal 3_000_000, no impl identifier); universal axiom-free bridge
  (`agree_scope`) by `rfl`. Statutory literals live only in `def specInScope` before
  the first `theorem ` marker. 「三百万を超える」 is STRICT (threshold itself does NOT qualify).

### InheritanceTax52FiveTenthsInclusive.lean

独立再抽出（一次資料）による照合・判定。BY-DESIGN / CONFIRMED。
Mechanical (script-generated), not human; transcription/structure check only, NOT legal approval.

- H/T/D/C/U: H（ONLY the 十分の五以上 (five-tenths or more) INCLUSIVE ratio threshold for the 延納相続税額 in 相続税法 art. 52(1). The spec variable is the number of tenths; the statutory 十分 denominator is fixed by the clause. The 延納税額 computation, the 担保供与 and 他項他条項 are NOT MODELLED.）,
  T（scoped needle 照合 + transcription yield + kernel 境界5区分 + lake build）,
  D（BY-DESIGN / CONFIRMED — mechanical only）,
  C（当該条文の他の数値・算定式・他項他条項は非介入）,
  U（人間の法的レビューなし、当該期間の法的評価・他条項は未判定）。

- law `325AC0000000073` (相続税法), revision `325AC0000000073_20260401_506AC0000000008`,
  raw snapshot `data/raw/325AC0000000073_20260401_506AC0000000008.law.json`, SHA-256 pin `c01bb9be910ce849c82e26f1dd5d262ddf5bb55a1bf042512451460f275043a7`,
  article Num 52, paragraph 1 (本則),
  `LawBody[3]/MainProvision/MainProvision[6]/Article:52/Article#52/Paragraph#1/Item#1/Subitem1#1/Subitem1Sentence/Column#1/Sentence#1`.

- Normative unit `NORM|5e2d9b512699ffec1f3d55b8b23435a27d7812af9e1618b095b3f002e67b738a` (kind CONDITION); dependency-free and `NOT_STARTED`.

- Needle 「五以上である場合における延納相続税額」；
  ONLY the 十分の五以上 (five-tenths or more) INCLUSIVE ratio threshold for the 延納相続税額 in 相続税法 art. 52(1). The spec variable is the number of tenths; the statutory 十分 denominator is fixed by the clause. The 延納税額 computation, the 担保供与 and 他項他条項 are NOT MODELLED. The needle is verbatim inside the pinned article + paragraph
  of the raw snapshot (verbatim scoped hit). Scope verification was scoped to the
  article + paragraph of the source path, not to the whole law text.

- Boundaries: inScopeBool 0 = false (zero), inScopeBool 1 = false (small_input), inScopeBool 4 = false (threshold_below), inScopeBool 5 = true (threshold_at (inclusive)), inScopeBool 6 = true (threshold_above) — 5 distinct categories, all kernel-decided.

- Independent spec states the boundary from statutory literals only
  (single literal 5, no impl identifier); universal axiom-free bridge
  (`agree_scope`) by `rfl`. Statutory literals live only in `def specInScope` before
  the first `theorem ` marker. 「五以上」 is INCLUSIVE (threshold itself qualifies).

