# Adversarial review — batch 369

Mechanical (not human) independent re-extraction of five dependency-free,
single-statutory-literal normative units from the pinned e-Gov snapshot of
地方税法 (law 325AC0000000226, revision 325AC0000000226_20261101_508AC0000000002).
No human legal approval is recorded here; every unit remains
`LEGAL_REVIEW_PENDING`.

The needles below were re-extracted independently from the primary sources
(一次資料) and matched verbatim against the pinned raw e-Gov JSON, scoped to the
cited article **and paragraph** of the named `source_path` — never accepted as
a number found merely somewhere in the whole law text. The queue records were
filtered with ONE mmap pass of `build/batch369_candidates.py` over
`build/task_queue.json` (880265361 bytes;
39,902
`NOT_STARTED` records; 308 narrow candidates and
459 eligible superset tasks cached under gitignored
`build/batch369_candidates.json` / `build/batch369_wide.json`). Filtering kept law id in
{325AC0000000073, 325AC0000000226}, status `NOT_STARTED`, no dependencies,
verifiable kind, empty `unhandled_conditions`, exact coverage + unique ids,
a source path traversing MainProvision only (no 附則), short scoped text
(<800 chars), a threshold marker (以上 / 以下 / 超え / 以内 / をこえ) and a
single kanji numeral >= 2. The caches were built against the CURRENT tree, so needles
already modelled by earlier batches (through batch 367) were excluded. Every
wide-cache entry was itself filtered to `NOT_STARTED` by that single mmap pass;
no second queue read was performed.

Candidates that FAILED the mandatory pre-validation were REPLACED, never
promoted. The 相続税法 narrow set contributed 27 not-modelled candidates but
none with a single kanji numeral >= 2 threshold (its 「以下」 clauses carry
rates or multiple numerals). The 地方税法 narrow set contributed 240 not-modelled
candidates, 24 with a single numeral >= 2 threshold; these were superseded by
the wider cached miner because many were 「・」 decimal fractions (art. 448
「〇二／〇五／〇九リットル」, where a mined numeral is only a fragment of a sub-one
threshold), `百分のN` rates, or penalty templates already modelled verbatim (or
as a substring of a modelled needle) in the current tree. The broader
`build/batch369_mine_all.py` pass produced 588 needles over 106 distinct
article+paragraphs. Every needle already present in a module header, every
「・」 decimal, every threshold carrying the statutory literal 1
(「一年以下の拘禁刑」), every identical trimmed needle, and every needle whose
difflib ratio against an existing needle reached 0.85 was rejected.
Only 地方税法 appeared in the fresh wide set, so all five finalised units come
from 地方税法. Of 524 needle/unit pairs that passed all gates, the
five finalised units were selected for distinct articles, distinct needles,
low pairwise similarity, diverse statutory literals and modes, and clean
clause windows. A difflib near-duplicate sweep of every final needle against
all modelled needles AND pairwise among the five picks is below 0.85 in every
case (maximum pairwise ratio 0.7619, between the art. 324
「は、同項の規定にかかわらず、千万円を超える額でそ」 and art. 72_60
「の規定にかかわらず、五百万円を超える」 windows — different articles, different
evaded-amount thresholds, and different clause contexts). All five picks are
distinct queue units with distinct ids and distinct articles
(324, 358, 696, 71_21, 72_60).

Each candidate was then pre-validated by importing
`scripts/ci/generate_verification_evidence.py` (module import only, `main()`
NOT run), using `checks_by_module()` (745 modules at selection)
and `tq.build_tasks` for 地方税法 (38,410 tasks)
and 相続税法 (2,775 tasks), and confirming verifiable kind,
empty `unhandled_conditions`, no UNRESOLVED unit, `clause_correspondence` True with basis
`spec numerals / rate ratio in clause`, unit text inside
`scoped_article_text(law, article, needles)`, coverage exact + unique ids, a
MainProvision-only source path, SHA-256 pin, revision match, and verbatim
law/revision/needle presence in the article + paragraph of the raw JSON. All five
units passed (`build/batch369_pick.log`, `MANDATORY_PREVALIDATION_ALL_OK True`),
and the generated modules were re-checked by the same module import
(`build/batch369_final_prevalidation.out`, `MANDATORY_PREVALIDATION_ALL_OK True`,
750 modules at final check).
The generated Spec.lean files were re-checked so that statutory literals live
only inside `def specInScope` before the first `theorem ` marker, with an
independent formula (no implementation identifier), a universal axiom-free
bridge, a Decidable Bool mirror, and 5 distinct kernel-decided boundary
categories in every module. Units are genuine numeric thresholds, never
numeral-only matches; each has one spec literal >= 2 attached to its marker.
「以上」/「以下」/「以内」 are INCLUSIVE; 「を超える」/「超え」 are STRICT. No statutory
literal 1 is used as a threshold value in any spec (single spec literals:
10_000_000, 1_000_000, 3, 500_000, 5_000_000). The single-literal `百分のN` rule does not
apply to any of these units. All boundary examples are
kernel-decided (`by unfold ...; decide`, `by decide`), not asserted by prose.
`python scripts/ci/generate_umbrella.py` reported
`wrote 2880 unique imports from 2880 modules`, `--check` reported
`umbrella canonical: OK expected=2880 actual=2880 duplicates=0`, and
`lake.exe build` completed successfully (2883 jobs). The transcription audit
passed 915/915 checks with exit code 0 (5 new scoped yields in
`scripts/ci/transcription_audit.py` and 5 registry entries).

**This document was produced mechanically by a script, not by a human reviewer.
It is a transcription/structure check only and is NOT legal approval.**

### LocalTax324TenMillionStrict.lean

独立再抽出（一次資料）による照合・判定。BY-DESIGN / CONFIRMED。
Mechanical (script-generated), not human; transcription/structure check only, NOT legal approval.

- H/T/D/C/U: H（ONLY the 千万円を超える STRICT threshold on the 免れた税額 (unpaid tax amount exceeding 10,000,000 yen) that raises the 罰金 ceiling in 地方税法 art. 324(2). The 情状判断, the 罰金の上限 computation and 他項他条項 are NOT MODELLED.）,
  T（scoped needle 照合 + transcription yield + kernel 境界5区分 + lake build）,
  D（BY-DESIGN / CONFIRMED — mechanical only）,
  C（当該条文の他の数値・算定式・他項他条項は非介入）,
  U（人間の法的レビューなし、当該期間の法的評価・他条項は未判定）。

- law `325AC0000000226` (地方税法), revision `325AC0000000226_20261101_508AC0000000002`,
  raw snapshot `data/raw/325AC0000000226_20261101_508AC0000000002.law.json`, SHA-256 pin `3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53`,
  article Num 324, paragraph 2 (本則),
  `LawBody[2]/MainProvision/MainProvision[2]/Article:324/Article#324/Paragraph#2/ParagraphSentence/Sentence#1`.

- Normative unit `NORM|dc0e015321e6bc0748669aa732e8733a1eade9d39ce6096ce557a7cf888690c4` (kind EXCEPTION); dependency-free and `NOT_STARTED`.

- Needle 「は、同項の規定にかかわらず、千万円を超える額でそ」；
  ONLY the 千万円を超える STRICT threshold on the 免れた税額 (unpaid tax amount exceeding 10,000,000 yen) that raises the 罰金 ceiling in 地方税法 art. 324(2). The 情状判断, the 罰金の上限 computation and 他項他条項 are NOT MODELLED. The needle is verbatim inside the pinned article + paragraph
  of the raw snapshot (verbatim scoped hit). Scope verification was scoped to the
  article + paragraph of the source path, not to the whole law text.

- Boundaries: inScopeBool 0 = false (zero), inScopeBool 1 = false (small_input), inScopeBool 9_999_999 = false (threshold_below), inScopeBool 10_000_000 = false (threshold_at (exclusive)), inScopeBool 10_000_001 = true (threshold_above) — 5 distinct categories, all kernel-decided.

- Independent spec states the boundary from statutory literals only
  (single literal 10_000_000, no impl identifier); universal axiom-free bridge
  (`agree_scope`) by `rfl`. Statutory literals live only in `def specInScope` before
  the first `theorem ` marker. 「千万を超える」 is STRICT (threshold itself does NOT qualify).

### LocalTax358OneMillionStrict.lean

独立再抽出（一次資料）による照合・判定。BY-DESIGN / CONFIRMED。
Mechanical (script-generated), not human; transcription/structure check only, NOT legal approval.

- H/T/D/C/U: H（ONLY the 百万円を超える STRICT threshold on the 免れた税額 (unpaid tax amount exceeding 1,000,000 yen) that raises the 罰金 ceiling in 地方税法 art. 358(2). The 情状判断, the 罰金の上限 computation and 他項他条項 are NOT MODELLED.）,
  T（scoped needle 照合 + transcription yield + kernel 境界5区分 + lake build）,
  D（BY-DESIGN / CONFIRMED — mechanical only）,
  C（当該条文の他の数値・算定式・他項他条項は非介入）,
  U（人間の法的レビューなし、当該期間の法的評価・他条項は未判定）。

- law `325AC0000000226` (地方税法), revision `325AC0000000226_20261101_508AC0000000002`,
  raw snapshot `data/raw/325AC0000000226_20261101_508AC0000000002.law.json`, SHA-256 pin `3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53`,
  article Num 358, paragraph 2 (本則),
  `LawBody[2]/MainProvision/MainProvision[2]/Article:358/Article#358/Paragraph#2/ParagraphSentence/Sentence#1`.

- Normative unit `NORM|dc4162e3b8833b1b3221ff8d4289604fd39d2bd842c7f58fa2fd90428cf68f0b` (kind EXCEPTION); dependency-free and `NOT_STARTED`.

- Needle 「百万円を超える額でその免れた税額に相当する」；
  ONLY the 百万円を超える STRICT threshold on the 免れた税額 (unpaid tax amount exceeding 1,000,000 yen) that raises the 罰金 ceiling in 地方税法 art. 358(2). The 情状判断, the 罰金の上限 computation and 他項他条項 are NOT MODELLED. The needle is verbatim inside the pinned article + paragraph
  of the raw snapshot (verbatim scoped hit). Scope verification was scoped to the
  article + paragraph of the source path, not to the whole law text.

- Boundaries: inScopeBool 0 = false (zero), inScopeBool 1 = false (small_input), inScopeBool 999_999 = false (threshold_below), inScopeBool 1_000_000 = false (threshold_at (exclusive)), inScopeBool 1_000_001 = true (threshold_above) — 5 distinct categories, all kernel-decided.

- Independent spec states the boundary from statutory literals only
  (single literal 1_000_000, no impl identifier); universal axiom-free bridge
  (`agree_scope`) by `rfl`. Statutory literals live only in `def specInScope` before
  the first `theorem ` marker. 「百万を超える」 is STRICT (threshold itself does NOT qualify).

### LocalTax696ThreeInclusive.lean

独立再抽出（一次資料）による照合・判定。BY-DESIGN / CONFIRMED。
Mechanical (script-generated), not human; transcription/structure check only, NOT legal approval.

- H/T/D/C/U: H（ONLY the 三年以下 INCLUSIVE ceiling on the 拘禁刑 (imprisonment for at most three years) in 地方税法 art. 696(1). The 財産減損・滞納処分費増大行為の構成要件, the 罰金 and 他項他条項 are NOT MODELLED.）,
  T（scoped needle 照合 + transcription yield + kernel 境界5区分 + lake build）,
  D（BY-DESIGN / CONFIRMED — mechanical only）,
  C（当該条文の他の数値・算定式・他項他条項は非介入）,
  U（人間の法的レビューなし、当該期間の法的評価・他条項は未判定）。

- law `325AC0000000226` (地方税法), revision `325AC0000000226_20261101_508AC0000000002`,
  raw snapshot `data/raw/325AC0000000226_20261101_508AC0000000002.law.json`, SHA-256 pin `3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53`,
  article Num 696, paragraph 1 (本則),
  `LawBody[2]/MainProvision/MainProvision[2]/Article:696/Article#696/Paragraph#1/ParagraphSentence/Sentence#1`.

- Normative unit `NORM|c49f02f95a94ba9c93efc157cddb26322852b33e394a97c70d01a6f491a9f686` (kind CONDITION); dependency-free and `NOT_STARTED`.

- Needle 「に係る滞納処分費を増大させる行為をしたときは、その者は、三年以下の拘禁刑若し」；
  ONLY the 三年以下 INCLUSIVE ceiling on the 拘禁刑 (imprisonment for at most three years) in 地方税法 art. 696(1). The 財産減損・滞納処分費増大行為の構成要件, the 罰金 and 他項他条項 are NOT MODELLED. The needle is verbatim inside the pinned article + paragraph
  of the raw snapshot (verbatim scoped hit). Scope verification was scoped to the
  article + paragraph of the source path, not to the whole law text.

- Boundaries: inScopeBool 0 = true (zero), inScopeBool 1 = true (small_input), inScopeBool 2 = true (threshold_below), inScopeBool 3 = true (threshold_at (inclusive)), inScopeBool 4 = false (threshold_above) — 5 distinct categories, all kernel-decided.

- Independent spec states the boundary from statutory literals only
  (single literal 3, no impl identifier); universal axiom-free bridge
  (`agree_scope`) by `rfl`. Statutory literals live only in `def specInScope` before
  the first `theorem ` marker. 「三以下」 is INCLUSIVE (threshold itself qualifies).

### LocalTax71_21FiveHundredThousandInclusive.lean

独立再抽出（一次資料）による照合・判定。BY-DESIGN / CONFIRMED。
Mechanical (script-generated), not human; transcription/structure check only, NOT legal approval.

- H/T/D/C/U: H（ONLY the 五十万円以下 INCLUSIVE ceiling on the 罰金 (fine of at most 500,000 yen) in 地方税法 art. 71_21(1). The 違反行為の構成要件, the 拘禁刑 and 他項他条項 are NOT MODELLED.）,
  T（scoped needle 照合 + transcription yield + kernel 境界5区分 + lake build）,
  D（BY-DESIGN / CONFIRMED — mechanical only）,
  C（当該条文の他の数値・算定式・他項他条項は非介入）,
  U（人間の法的レビューなし、当該期間の法的評価・他条項は未判定）。

- law `325AC0000000226` (地方税法), revision `325AC0000000226_20261101_508AC0000000002`,
  raw snapshot `data/raw/325AC0000000226_20261101_508AC0000000002.law.json`, SHA-256 pin `3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53`,
  article Num 71_21, paragraph 1 (本則),
  `LawBody[2]/MainProvision/MainProvision[1]/Article:71_21/Article#71_21/Paragraph#1/ParagraphSentence/Sentence#1`.

- Normative unit `NORM|470e97ebf30081b578e686022c45fcbf887094d51fb696f15d9ceebbaa50630c` (kind CONDITION); dependency-free and `NOT_STARTED`.

- Needle 「の拘禁刑又は五十万円以下の罰金」；
  ONLY the 五十万円以下 INCLUSIVE ceiling on the 罰金 (fine of at most 500,000 yen) in 地方税法 art. 71_21(1). The 違反行為の構成要件, the 拘禁刑 and 他項他条項 are NOT MODELLED. The needle is verbatim inside the pinned article + paragraph
  of the raw snapshot (verbatim scoped hit). Scope verification was scoped to the
  article + paragraph of the source path, not to the whole law text.

- Boundaries: inScopeBool 0 = true (zero), inScopeBool 1 = true (small_input), inScopeBool 499_999 = true (threshold_below), inScopeBool 500_000 = true (threshold_at (inclusive)), inScopeBool 500_001 = false (threshold_above) — 5 distinct categories, all kernel-decided.

- Independent spec states the boundary from statutory literals only
  (single literal 500_000, no impl identifier); universal axiom-free bridge
  (`agree_scope`) by `rfl`. Statutory literals live only in `def specInScope` before
  the first `theorem ` marker. 「五十万以下」 is INCLUSIVE (threshold itself qualifies).

### LocalTax72_60FiveMillionStrict.lean

独立再抽出（一次資料）による照合・判定。BY-DESIGN / CONFIRMED。
Mechanical (script-generated), not human; transcription/structure check only, NOT legal approval.

- H/T/D/C/U: H（ONLY the 五百万円を超える STRICT threshold on the 免れた税額 (unpaid tax amount exceeding 5,000,000 yen) that raises the 罰金 ceiling in 地方税法 art. 72_60(4). The 情状判断, the 罰金の上限 computation and 他項他条項 are NOT MODELLED.）,
  T（scoped needle 照合 + transcription yield + kernel 境界5区分 + lake build）,
  D（BY-DESIGN / CONFIRMED — mechanical only）,
  C（当該条文の他の数値・算定式・他項他条項は非介入）,
  U（人間の法的レビューなし、当該期間の法的評価・他条項は未判定）。

- law `325AC0000000226` (地方税法), revision `325AC0000000226_20261101_508AC0000000002`,
  raw snapshot `data/raw/325AC0000000226_20261101_508AC0000000002.law.json`, SHA-256 pin `3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53`,
  article Num 72_60, paragraph 4 (本則),
  `LawBody[2]/MainProvision/MainProvision[1]/Article:72_60/Article#72_60/Paragraph#4/ParagraphSentence/Sentence#1`.

- Normative unit `NORM|a4f35615aead9adb3a32504e3c67e8417ef8a5bca5e827f683e8705ecbd58532` (kind EXCEPTION); dependency-free and `NOT_STARTED`.

- Needle 「の規定にかかわらず、五百万円を超える」；
  ONLY the 五百万円を超える STRICT threshold on the 免れた税額 (unpaid tax amount exceeding 5,000,000 yen) that raises the 罰金 ceiling in 地方税法 art. 72_60(4). The 情状判断, the 罰金の上限 computation and 他項他条項 are NOT MODELLED. The needle is verbatim inside the pinned article + paragraph
  of the raw snapshot (verbatim scoped hit). Scope verification was scoped to the
  article + paragraph of the source path, not to the whole law text.

- Boundaries: inScopeBool 0 = false (zero), inScopeBool 1 = false (small_input), inScopeBool 4_999_999 = false (threshold_below), inScopeBool 5_000_000 = false (threshold_at (exclusive)), inScopeBool 5_000_001 = true (threshold_above) — 5 distinct categories, all kernel-decided.

- Independent spec states the boundary from statutory literals only
  (single literal 5_000_000, no impl identifier); universal axiom-free bridge
  (`agree_scope`) by `rfl`. Statutory literals live only in `def specInScope` before
  the first `theorem ` marker. 「五百万を超える」 is STRICT (threshold itself does NOT qualify).

