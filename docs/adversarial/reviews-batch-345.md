# Adversarial review — batch 345

Mechanical (not human) independent re-extraction of five dependency-free,
single-statutory-literal normative units from the pinned e-Gov snapshot of
地方税法 (law 325AC0000000226, revision 325AC0000000226_20261101_508AC0000000002).
No human legal approval is recorded here; every unit remains
`LEGAL_REVIEW_PENDING`.

The needles below were re-extracted independently from the primary sources
(一次資料) and matched verbatim against the pinned raw e-Gov JSON, scoped to the
cited article **and paragraph** of the named `source_path` — never accepted as
a number found merely somewhere in the whole law text. The queue records were
filtered with ONE mmap pass of `build/batch345_candidates.py` over
`build/task_queue.json` (880269365 bytes;
40,056
`NOT_STARTED` records; 354 candidates cached under gitignored
`build/batch345_candidates.json`). Filtering kept law id in
{325AC0000000073, 325AC0000000226}, status `NOT_STARTED`, no dependencies,
verifiable kind, empty `unhandled_conditions`, exact coverage + unique ids,
a source path traversing MainProvision only (no 附則), short scoped text
(<800 chars), a threshold marker (以上 / 以下 / 超え / 以内 / をこえ) and a
kanji numeral >= 2. The candidate cache was built against the CURRENT tree, so
needles already modelled by earlier batches (through batch 343) were excluded.

Candidates that FAILED the mandatory pre-validation were REPLACED, never
promoted: 相続税法 「十分の五以上」 (a 5/10 ratio, not a standalone statutory
literal), 百分のN / 千分のN rate fragments and ・ decimals (e.g. 一・五リットル
where the literal 5 is not the statute's 1.5), clauses whose unit text contains
a 百分のN rate that the spec literal cannot match under
`source_literals_verified`, impairment/evasion penalty needles that are
near-duplicates (difflib ratio >= 0.85) of already modelled units, and needles
absent from the pinned article + paragraph of the raw JSON.
Each finalised unit carries exactly one statutory literal (>= 2) in the
independent spec, attached to its threshold marker. Needles are short verbatim
substrings of their unit text; a whole-needle search finds some of these short
fragments inside comments of OTHER articles' modules (e.g. the 二年以下 tail
shared with art. 69, the 三百万円を超える tail shared with art. 71_35, the
四万円以下 tail shared with art. 34). Those are different articles and different
normative ids — not the same modelled unit. A difflib near-duplicate sweep of
every final needle against all modelled needles AND pairwise among the five
picks is below 0.85 in every case.

Each candidate was then pre-validated by importing
`scripts/ci/generate_verification_evidence.py` (module import only, `main()`
NOT run), using `checks_by_module()` (685 modules at selection)
and `tq.build_tasks` for 地方税法 (38,410 tasks), and confirming verifiable kind,
empty `unhandled_conditions`, no UNRESOLVED unit, `clause_correspondence` True with basis
`spec numerals / rate ratio in clause`, unit text inside
`scoped_article_text(law, article, needles)`, coverage exact + unique ids, a
source path, SHA-256 pin, revision match, and verbatim law/revision/needle
presence in the article + paragraph of the raw JSON (verbatim scoped hit). All five
units passed (`build/batch345_choose.out`, `MANDATORY_PREVALIDATION_ALL_OK True`;
`build/batch345_final_prevalidation.out`, `MANDATORY_PREVALIDATION_ALL_OK True`).
The generated Spec.lean files were re-checked so that statutory literals live
only inside `def specInScope` before the first `theorem ` marker, with an
independent formula (no implementation identifier), a universal axiom-free
bridge, a Decidable Bool mirror, and 5 distinct kernel-decided boundary
categories in every module. Units are genuine numeric thresholds, never
numeral-only matches; each has one spec literal >= 2 attached to its marker.
「以上」/「以下」/「以内」 are INCLUSIVE; 「を超える」/「超え」 are STRICT. No statutory
literal 1 is used as a threshold value in any spec (single spec literals:
2, 3_000_000, 40_000, 5, 5). The single-literal `百分のN` rule does not
apply to any of these units. All boundary examples are kernel-decided
(`by unfold ...; decide`, `by decide`), not asserted by prose.

**This document was produced mechanically by a script, not by a human reviewer.
It is a transcription/structure check only and is NOT legal approval.**

### LocalTax71_20_3TwoYearsInclusive.lean

独立再抽出（一次資料）による照合・判定。BY-DESIGN / CONFIRMED。
Mechanical (script-generated), not human; transcription/structure check only, NOT legal approval.

- H/T/D/C/U: H（ONLY the 二年以下 (imprisonment for at most two years for the counterparty who knowingly dealt in the 利子割 evasion) INCLUSIVE ceiling in 地方税法 art. 71_20(3). The 百五十万円以下 fine, the 併科 and 他項他条項 are NOT MODELLED.）,
  T（scoped needle 照合 + transcription yield + kernel 境界5区分 + lake build）,
  D（BY-DESIGN / CONFIRMED — mechanical only）,
  C（当該条文の他の数値・算定式・他項他条項は非介入）,
  U（人間の法的レビューなし、当該期間の法的評価・他条項は未判定）。

- law `325AC0000000226` (地方税法), revision `325AC0000000226_20261101_508AC0000000002`,
  raw snapshot `data/raw/325AC0000000226_20261101_508AC0000000002.law.json`, SHA-256 pin `3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53`,
  article Num 71_20, paragraph 3 (本則),
  `LawBody[2]/MainProvision/MainProvision[1]/Article:71_20/Article#71_20/Paragraph#3/ParagraphSentence/Sentence#1`.

- Normative unit `NORM|ff2d44cf255ead4d3306d78f92df14a1c2418b330678256cbc84da033742b68c` (kind CONDITION); dependency-free and `NOT_STARTED`.

- Needle 「相手方としてその違反行為をした者は、二年以下の拘禁刑若し」；
  ONLY the 二年以下 (imprisonment for at most two years for the counterparty who knowingly dealt in the 利子割 evasion) INCLUSIVE ceiling in 地方税法 art. 71_20(3). The 百五十万円以下 fine, the 併科 and 他項他条項 are NOT MODELLED. The needle is verbatim inside the pinned article + paragraph
  of the raw snapshot (verbatim scoped hit). Scope verification was scoped to the
  article + paragraph of the source path, not to the whole law text.

- Boundaries: inScopeBool 0 = true (zero), inScopeBool 1 = true (small_input), inScopeBool 1 = true (threshold_below), inScopeBool 2 = true (threshold_at (inclusive)), inScopeBool 3 = false (threshold_above) — 5 distinct categories, all kernel-decided.

- Independent spec states the boundary from statutory literals only
  (single literal 2, no impl identifier); universal axiom-free bridge
  (`agree_scope`) by `rfl`. Statutory literals live only in `def specInScope` before
  the first `theorem ` marker. 「二年以下」 is INCLUSIVE (threshold itself qualifies).

### LocalTax72_46_4AccumulatedTaxOver3MStrict.lean

独立再抽出（一次資料）による照合・判定。BY-DESIGN / CONFIRMED。
Mechanical (script-generated), not human; transcription/structure check only, NOT legal approval.

- H/T/D/C/U: H（ONLY the 加算後累積納付税額が三百万円を超える (accumulated paid tax amount exceeding 3,000,000 yen) STRICT floor in 地方税法 art. 72_46(4) for the enhanced 不申告加算金額. The 政令 calculation, the 各号区分/割合 and 他項他条項 are NOT MODELLED.）,
  T（scoped needle 照合 + transcription yield + kernel 境界5区分 + lake build）,
  D（BY-DESIGN / CONFIRMED — mechanical only）,
  C（当該条文の他の数値・算定式・他項他条項は非介入）,
  U（人間の法的レビューなし、当該期間の法的評価・他条項は未判定）。

- law `325AC0000000226` (地方税法), revision `325AC0000000226_20261101_508AC0000000002`,
  raw snapshot `data/raw/325AC0000000226_20261101_508AC0000000002.law.json`, SHA-256 pin `3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53`,
  article Num 72_46, paragraph 4 (本則),
  `LawBody[2]/MainProvision/MainProvision[1]/Article:72_46/Article#72_46/Paragraph#4/ParagraphSentence/Sentence#1`.

- Normative unit `NORM|c610a7b0a52b690a4fb1064ade5579e2dbc94dea72c984e5ee78d66b51771241` (kind EXCEPTION); dependency-free and `NOT_STARTED`.

- Needle 「税額）が三百万円を超えるときは、同項に規定する不申告加算金額は」；
  ONLY the 加算後累積納付税額が三百万円を超える (accumulated paid tax amount exceeding 3,000,000 yen) STRICT floor in 地方税法 art. 72_46(4) for the enhanced 不申告加算金額. The 政令 calculation, the 各号区分/割合 and 他項他条項 are NOT MODELLED. The needle is verbatim inside the pinned article + paragraph
  of the raw snapshot (verbatim scoped hit). Scope verification was scoped to the
  article + paragraph of the source path, not to the whole law text.

- Boundaries: inScopeBool 0 = false (zero), inScopeBool 1 = false (small_input), inScopeBool 2_999_999 = false (threshold_below), inScopeBool 3_000_000 = false (threshold_at (exclusive)), inScopeBool 3_000_001 = true (threshold_above) — 5 distinct categories, all kernel-decided.

- Independent spec states the boundary from statutory literals only
  (single literal 3_000_000, no impl identifier); universal axiom-free bridge
  (`agree_scope`) by `rfl`. Statutory literals live only in `def specInScope` before
  the first `theorem ` marker. 「三百万円を超える」 is STRICT (threshold itself does NOT qualify).

### LocalTax314_2OldAnnuityPremiumAtMost40KInclusive.lean

独立再抽出（一次資料）による照合・判定。BY-DESIGN / CONFIRMED。
Mechanical (script-generated), not human; transcription/structure check only, NOT legal approval.

- H/T/D/C/U: H（ONLY the 四万円以下 (old personal annuity premium total at most 40,000 yen) INCLUSIVE ceiling in 地方税法 art. 314_2(1) for the 旧個人年金保険料控除. The 一万五千円 floor, the 控除額算定 and 他項他条項 are NOT MODELLED.）,
  T（scoped needle 照合 + transcription yield + kernel 境界5区分 + lake build）,
  D（BY-DESIGN / CONFIRMED — mechanical only）,
  C（当該条文の他の数値・算定式・他項他条項は非介入）,
  U（人間の法的レビューなし、当該期間の法的評価・他条項は未判定）。

- law `325AC0000000226` (地方税法), revision `325AC0000000226_20261101_508AC0000000002`,
  raw snapshot `data/raw/325AC0000000226_20261101_508AC0000000002.law.json`, SHA-256 pin `3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53`,
  article Num 314_2, paragraph 1 (本則),
  `LawBody[2]/MainProvision/MainProvision[2]/Article:314_2/Article#314_2/Paragraph#1/Item#5/Subitem1#3/Subitem2#2/Subitem3#2/Subitem3Sentence/Column#1/Sentence#1`.

- Normative unit `NORM|68ba13ed8e560dca1b56d59e8db678a7e2f77d6e494c902e155cb8db1f74ce12` (kind CONDITION); dependency-free and `NOT_STARTED`.

- Needle 「を超え四万円以下である場合」；
  ONLY the 四万円以下 (old personal annuity premium total at most 40,000 yen) INCLUSIVE ceiling in 地方税法 art. 314_2(1) for the 旧個人年金保険料控除. The 一万五千円 floor, the 控除額算定 and 他項他条項 are NOT MODELLED. The needle is verbatim inside the pinned article + paragraph
  of the raw snapshot (verbatim scoped hit). Scope verification was scoped to the
  article + paragraph of the source path, not to the whole law text.

- Boundaries: inScopeBool 0 = true (zero), inScopeBool 1 = true (small_input), inScopeBool 39_999 = true (threshold_below), inScopeBool 40_000 = true (threshold_at (inclusive)), inScopeBool 40_001 = false (threshold_above) — 5 distinct categories, all kernel-decided.

- Independent spec states the boundary from statutory literals only
  (single literal 40_000, no impl identifier); universal axiom-free bridge
  (`agree_scope`) by `rfl`. Statutory literals live only in `def specInScope` before
  the first `theorem ` marker. 「四万円以下」 is INCLUSIVE (threshold itself qualifies).

### LocalTax358FixedAssetEvasionFiveYearsInclusive.lean

独立再抽出（一次資料）による照合・判定。BY-DESIGN / CONFIRMED。
Mechanical (script-generated), not human; transcription/structure check only, NOT legal approval.

- H/T/D/C/U: H（ONLY the 五年以下 (imprisonment for at most five years) INCLUSIVE ceiling in 地方税法 art. 358(1) for the 固定資産税 evasion offence. The 百万円以下 fine, the 併科 and 他項他条項 are NOT MODELLED.）,
  T（scoped needle 照合 + transcription yield + kernel 境界5区分 + lake build）,
  D（BY-DESIGN / CONFIRMED — mechanical only）,
  C（当該条文の他の数値・算定式・他項他条項は非介入）,
  U（人間の法的レビューなし、当該期間の法的評価・他条項は未判定）。

- law `325AC0000000226` (地方税法), revision `325AC0000000226_20261101_508AC0000000002`,
  raw snapshot `data/raw/325AC0000000226_20261101_508AC0000000002.law.json`, SHA-256 pin `3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53`,
  article Num 358, paragraph 1 (本則),
  `LawBody[2]/MainProvision/MainProvision[2]/Article:358/Article#358/Paragraph#1/ParagraphSentence/Sentence#1`.

- Normative unit `NORM|a11d691a1a1002a73b4b9d398a48b301b45a67d6926b80fa22f3660c9fc99930` (kind CONDITION); dependency-free and `NOT_STARTED`.

- Needle 「不正の行為により固定資産税の全部又は一部を免れたときは、その違反行為をした者は、五年以下」；
  ONLY the 五年以下 (imprisonment for at most five years) INCLUSIVE ceiling in 地方税法 art. 358(1) for the 固定資産税 evasion offence. The 百万円以下 fine, the 併科 and 他項他条項 are NOT MODELLED. The needle is verbatim inside the pinned article + paragraph
  of the raw snapshot (verbatim scoped hit). Scope verification was scoped to the
  article + paragraph of the source path, not to the whole law text.

- Boundaries: inScopeBool 0 = true (zero), inScopeBool 1 = true (small_input), inScopeBool 4 = true (threshold_below), inScopeBool 5 = true (threshold_at (inclusive)), inScopeBool 6 = false (threshold_above) — 5 distinct categories, all kernel-decided.

- Independent spec states the boundary from statutory literals only
  (single literal 5, no impl identifier); universal axiom-free bridge
  (`agree_scope`) by `rfl`. Statutory literals live only in `def specInScope` before
  the first `theorem ` marker. 「五年以下」 is INCLUSIVE (threshold itself qualifies).

### LocalTax691OrdinanceTaxEvasionFiveYearsInclusive.lean

独立再抽出（一次資料）による照合・判定。BY-DESIGN / CONFIRMED。
Mechanical (script-generated), not human; transcription/structure check only, NOT legal approval.

- H/T/D/C/U: H（ONLY the 五年以下 (imprisonment for at most five years) INCLUSIVE ceiling in 地方税法 art. 691(1) for the 市町村法定外普通税 evasion offence. The 百万円以下 fine, the 併科 and 他項他条項 are NOT MODELLED.）,
  T（scoped needle 照合 + transcription yield + kernel 境界5区分 + lake build）,
  D（BY-DESIGN / CONFIRMED — mechanical only）,
  C（当該条文の他の数値・算定式・他項他条項は非介入）,
  U（人間の法的レビューなし、当該期間の法的評価・他条項は未判定）。

- law `325AC0000000226` (地方税法), revision `325AC0000000226_20261101_508AC0000000002`,
  raw snapshot `data/raw/325AC0000000226_20261101_508AC0000000002.law.json`, SHA-256 pin `3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53`,
  article Num 691, paragraph 1 (本則),
  `LawBody[2]/MainProvision/MainProvision[2]/Article:691/Article#691/Paragraph#1/ParagraphSentence/Sentence#1`.

- Normative unit `NORM|e35021804360a662c5ca71012468b9520a4359cf3842d0f77a697e5b5561194c` (kind CONDITION); dependency-free and `NOT_STARTED`.

- Needle 「為により市町村法定外普通税の全部又は一部を免れたときは、その違反行為をした者は、五年以下」；
  ONLY the 五年以下 (imprisonment for at most five years) INCLUSIVE ceiling in 地方税法 art. 691(1) for the 市町村法定外普通税 evasion offence. The 百万円以下 fine, the 併科 and 他項他条項 are NOT MODELLED. The needle is verbatim inside the pinned article + paragraph
  of the raw snapshot (verbatim scoped hit). Scope verification was scoped to the
  article + paragraph of the source path, not to the whole law text.

- Boundaries: inScopeBool 0 = true (zero), inScopeBool 1 = true (small_input), inScopeBool 4 = true (threshold_below), inScopeBool 5 = true (threshold_at (inclusive)), inScopeBool 6 = false (threshold_above) — 5 distinct categories, all kernel-decided.

- Independent spec states the boundary from statutory literals only
  (single literal 5, no impl identifier); universal axiom-free bridge
  (`agree_scope`) by `rfl`. Statutory literals live only in `def specInScope` before
  the first `theorem ` marker. 「五年以下」 is INCLUSIVE (threshold itself qualifies).

