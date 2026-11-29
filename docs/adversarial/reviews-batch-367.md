# Adversarial review — batch 367

Mechanical (not human) independent re-extraction of five dependency-free,
single-statutory-literal normative units from the pinned e-Gov snapshot of
地方税法 (law 325AC0000000226, revision 325AC0000000226_20261101_508AC0000000002).
No human legal approval is recorded here; every unit remains
`LEGAL_REVIEW_PENDING`.

The needles below were re-extracted independently from the primary sources
(一次資料) and matched verbatim against the pinned raw e-Gov JSON, scoped to the
cited article **and paragraph** of the named `source_path` — never accepted as
a number found merely somewhere in the whole law text. The queue records were
filtered with ONE mmap pass of `build/batch367_candidates.py` over
`build/task_queue.json` (880265673 bytes;
39,914
`NOT_STARTED` records; 312 narrow candidates and
468 eligible superset tasks cached under gitignored
`build/batch367_candidates.json` / `build/batch367_wide.json`). Filtering kept law id in
{325AC0000000073, 325AC0000000226}, status `NOT_STARTED`, no dependencies,
verifiable kind, empty `unhandled_conditions`, exact coverage + unique ids,
a source path traversing MainProvision only (no 附則), short scoped text
(<800 chars), a threshold marker (以上 / 以下 / 超え / 以内 / をこえ) and a
single kanji numeral >= 2. The caches were built against the CURRENT tree, so needles
already modelled by earlier batches (through batch 365) were excluded. Every
wide-cache entry was itself filtered to `NOT_STARTED` by that single mmap pass;
no second queue read was performed.

Candidates that FAILED the mandatory pre-validation were REPLACED, never
promoted. The 相続税法 narrow set contributed 27 not-modelled candidates but
none with a single kanji numeral >= 2 threshold (its 「以下」 clauses carry
rates or multiple numerals). The 地方税法 narrow set contributed 27 not-modelled
single-literal candidates; these were superseded by the wider cached miner
because many were 「・」 decimal fractions (art. 448 「〇二／〇五／〇九リットル」, where a
mined numeral is only a fragment of a sub-one threshold), `百分のN` rates,
or penalty templates already modelled verbatim (or as a substring of a
modelled needle) in the current tree. The broader
`build/batch367_mine_all.py` pass produced 596 needles over 112 distinct
article+paragraphs. Every needle already present in a module header, every
「・」 decimal, every threshold carrying the statutory literal 1
(「一年以下の拘禁刑」), every identical trimmed needle, and every needle whose
difflib ratio against an existing needle reached 0.85 was rejected.
Only 地方税法 appeared in the fresh wide set, so all five finalised units come
from 地方税法. Of 698 needle/unit pairs that passed all gates, the
five finalised units were selected for distinct articles, distinct needles,
low pairwise similarity, diverse statutory literals and modes, and clean
clause windows. A difflib near-duplicate sweep of every final needle against
all modelled needles AND pairwise among the five picks is below 0.85 in every
case (maximum pairwise ratio 0.5306, between the art. 542
「違反行為をした者は、二年以下の拘禁」 and art. 462
「当する場合には、その違反行為をした者は、三十万円以下の罰金に処す」 windows —
different articles, different subjects, different thresholds). All five picks
are distinct queue units with distinct ids and distinct articles
(542, 462, 604, 614, 72_60).

Each candidate was then pre-validated by importing
`scripts/ci/generate_verification_evidence.py` (module import only, `main()`
NOT run), using `checks_by_module()` (740 modules at selection)
and `tq.build_tasks` for 地方税法 (38,410 tasks)
and 相続税法 (2,775 tasks), and confirming verifiable kind,
empty `unhandled_conditions`, no UNRESOLVED unit, `clause_correspondence` True with basis
`spec numerals / rate ratio in clause`, unit text inside
`scoped_article_text(law, article, needles)`, coverage exact + unique ids, a
MainProvision-only source path, SHA-256 pin, revision match, and verbatim
law/revision/needle presence in the article + paragraph of the raw JSON. All five
units passed (`build/batch367_pick.log`, `MANDATORY_PREVALIDATION_ALL_OK True`),
and the generated modules were re-checked by the same module import
(`build/batch367_final_prevalidation.out`, `MANDATORY_PREVALIDATION_ALL_OK True`,
740 modules at final check).
The generated Spec.lean files were re-checked so that statutory literals live
only inside `def specInScope` before the first `theorem ` marker, with an
independent formula (no implementation identifier), a universal axiom-free
bridge, a Decidable Bool mirror, and 5 distinct kernel-decided boundary
categories in every module. Units are genuine numeric thresholds, never
numeral-only matches; each has one spec literal >= 2 attached to its marker.
「以上」/「以下」/「以内」 are INCLUSIVE; 「を超える」/「超え」 are STRICT. No statutory
literal 1 is used as a threshold value in any spec (single spec literals:
2, 300_000, 500_000, 2_500_000, 10_000_000). The single-literal `百分のN` rule does not
apply to any of these units. All boundary examples are
kernel-decided (`by unfold ...; decide`, `by decide`), not asserted by prose.
`python scripts/ci/generate_umbrella.py` reported
`wrote 2865 unique imports from 2865 modules`, `--check` reported
`umbrella canonical: OK expected=2865 actual=2865 duplicates=0`, and
`lake.exe build` completed successfully (2868 jobs). The transcription audit
passed 910/910 checks with exit code 0 (5 new scoped yields in
`scripts/ci/transcription_audit.py` and 5 registry entries).

**This document was produced mechanically by a script, not by a human reviewer.
It is a transcription/structure check only and is NOT legal approval.**

### LocalTax542TwoInclusive.lean

独立再抽出（一次資料）による照合・判定。BY-DESIGN / CONFIRMED。
Mechanical (script-generated), not human; transcription/structure check only, NOT legal approval.

- H/T/D/C/U: H（ONLY the 二年以下 INCLUSIVE ceiling on the 拘禁刑 (imprisonment for at most two years) in 地方税法 art. 542(3). The 百五十万円以下 fine, the 違反行為の構成要件 and 他項他条項 are NOT MODELLED.）,
  T（scoped needle 照合 + transcription yield + kernel 境界5区分 + lake build）,
  D（BY-DESIGN / CONFIRMED — mechanical only）,
  C（当該条文の他の数値・算定式・他項他条項は非介入）,
  U（人間の法的レビューなし、当該期間の法的評価・他条項は未判定）。

- law `325AC0000000226` (地方税法), revision `325AC0000000226_20261101_508AC0000000002`,
  raw snapshot `data/raw/325AC0000000226_20261101_508AC0000000002.law.json`, SHA-256 pin `3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53`,
  article Num 542, paragraph 3 (本則),
  `LawBody[2]/MainProvision/MainProvision[2]/Article:542/Article#542/Paragraph#3/ParagraphSentence/Sentence#1`.

- Normative unit `NORM|cdc082a72fd8d5d35d5656534619781fe3a1c3e9277e572267bdd0a2147b2433` (kind CONDITION); dependency-free and `NOT_STARTED`.

- Needle 「違反行為をした者は、二年以下の拘禁」；
  ONLY the 二年以下 INCLUSIVE ceiling on the 拘禁刑 (imprisonment for at most two years) in 地方税法 art. 542(3). The 百五十万円以下 fine, the 違反行為の構成要件 and 他項他条項 are NOT MODELLED. The needle is verbatim inside the pinned article + paragraph
  of the raw snapshot (verbatim scoped hit). Scope verification was scoped to the
  article + paragraph of the source path, not to the whole law text.

- Boundaries: inScopeBool 0 = true (zero), inScopeBool 1 = true (small_input), inScopeBool 1 = true (threshold_below), inScopeBool 2 = true (threshold_at (inclusive)), inScopeBool 3 = false (threshold_above) — 5 distinct categories, all kernel-decided.

- Independent spec states the boundary from statutory literals only
  (single literal 2, no impl identifier); universal axiom-free bridge
  (`agree_scope`) by `rfl`. Statutory literals live only in `def specInScope` before
  the first `theorem ` marker. 「二以下」 is INCLUSIVE (threshold itself qualifies).

### LocalTax462ThreeHundredThousandInclusive.lean

独立再抽出（一次資料）による照合・判定。BY-DESIGN / CONFIRMED。
Mechanical (script-generated), not human; transcription/structure check only, NOT legal approval.

- H/T/D/C/U: H（ONLY the 三十万円以下 INCLUSIVE ceiling on the 罰金 (fine of at most 300,000 yen) in 地方税法 art. 462(1). The 違反行為の構成要件 and 他項他条項 are NOT MODELLED.）,
  T（scoped needle 照合 + transcription yield + kernel 境界5区分 + lake build）,
  D（BY-DESIGN / CONFIRMED — mechanical only）,
  C（当該条文の他の数値・算定式・他項他条項は非介入）,
  U（人間の法的レビューなし、当該期間の法的評価・他条項は未判定）。

- law `325AC0000000226` (地方税法), revision `325AC0000000226_20261101_508AC0000000002`,
  raw snapshot `data/raw/325AC0000000226_20261101_508AC0000000002.law.json`, SHA-256 pin `3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53`,
  article Num 462, paragraph 1 (本則),
  `LawBody[2]/MainProvision/MainProvision[2]/Article:462/Article#462/Paragraph#1/ParagraphSentence/Sentence#1`.

- Normative unit `NORM|e412684cbd433c6f436132385f6aaf7f3081c01f6206e74a383923e33edf1a64` (kind CONDITION); dependency-free and `NOT_STARTED`.

- Needle 「当する場合には、その違反行為をした者は、三十万円以下の罰金に処す」；
  ONLY the 三十万円以下 INCLUSIVE ceiling on the 罰金 (fine of at most 300,000 yen) in 地方税法 art. 462(1). The 違反行為の構成要件 and 他項他条項 are NOT MODELLED. The needle is verbatim inside the pinned article + paragraph
  of the raw snapshot (verbatim scoped hit). Scope verification was scoped to the
  article + paragraph of the source path, not to the whole law text.

- Boundaries: inScopeBool 0 = true (zero), inScopeBool 1 = true (small_input), inScopeBool 299_999 = true (threshold_below), inScopeBool 300_000 = true (threshold_at (inclusive)), inScopeBool 300_001 = false (threshold_above) — 5 distinct categories, all kernel-decided.

- Independent spec states the boundary from statutory literals only
  (single literal 300_000, no impl identifier); universal axiom-free bridge
  (`agree_scope`) by `rfl`. Statutory literals live only in `def specInScope` before
  the first `theorem ` marker. 「三十万以下」 is INCLUSIVE (threshold itself qualifies).

### LocalTax604FiveHundredThousandStrict.lean

独立再抽出（一次資料）による照合・判定。BY-DESIGN / CONFIRMED。
Mechanical (script-generated), not human; transcription/structure check only, NOT legal approval.

- H/T/D/C/U: H（ONLY the 五十万円を超える STRICT threshold on the 免れた税額 (unpaid tax amount exceeding 500,000 yen) that raises the 罰金 ceiling in 地方税法 art. 604(4). The 情状判断, the 罰金の上限 computation and 他項他条項 are NOT MODELLED.）,
  T（scoped needle 照合 + transcription yield + kernel 境界5区分 + lake build）,
  D（BY-DESIGN / CONFIRMED — mechanical only）,
  C（当該条文の他の数値・算定式・他項他条項は非介入）,
  U（人間の法的レビューなし、当該期間の法的評価・他条項は未判定）。

- law `325AC0000000226` (地方税法), revision `325AC0000000226_20261101_508AC0000000002`,
  raw snapshot `data/raw/325AC0000000226_20261101_508AC0000000002.law.json`, SHA-256 pin `3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53`,
  article Num 604, paragraph 4 (本則),
  `LawBody[2]/MainProvision/MainProvision[2]/Article:604/Article#604/Paragraph#4/ParagraphSentence/Sentence#1`.

- Normative unit `NORM|f914e92055e3794b905a57bc13878966352081173d6ca77e42e9cb4cc94a9955` (kind EXCEPTION); dependency-free and `NOT_STARTED`.

- Needle 「は、同項の規定にかかわらず、五十万円を超える額でその免れた税額に相当する額以下の額と」；
  ONLY the 五十万円を超える STRICT threshold on the 免れた税額 (unpaid tax amount exceeding 500,000 yen) that raises the 罰金 ceiling in 地方税法 art. 604(4). The 情状判断, the 罰金の上限 computation and 他項他条項 are NOT MODELLED. The needle is verbatim inside the pinned article + paragraph
  of the raw snapshot (verbatim scoped hit). Scope verification was scoped to the
  article + paragraph of the source path, not to the whole law text.

- Boundaries: inScopeBool 0 = false (zero), inScopeBool 1 = false (small_input), inScopeBool 499_999 = false (threshold_below), inScopeBool 500_000 = false (threshold_at (exclusive)), inScopeBool 500_001 = true (threshold_above) — 5 distinct categories, all kernel-decided.

- Independent spec states the boundary from statutory literals only
  (single literal 500_000, no impl identifier); universal axiom-free bridge
  (`agree_scope`) by `rfl`. Statutory literals live only in `def specInScope` before
  the first `theorem ` marker. 「五十万を超える」 is STRICT (threshold itself does NOT qualify).

### LocalTax614TwoMillionFiveHundredThousandInclusive.lean

独立再抽出（一次資料）による照合・判定。BY-DESIGN / CONFIRMED。
Mechanical (script-generated), not human; transcription/structure check only, NOT legal approval.

- H/T/D/C/U: H（ONLY the 二百五十万円以下 INCLUSIVE ceiling on the 罰金 (fine of at most 2,500,000 yen) in 地方税法 art. 614(1). The 滞納処分費増大行為の構成要件, the 拘禁刑 and 他項他条項 are NOT MODELLED.）,
  T（scoped needle 照合 + transcription yield + kernel 境界5区分 + lake build）,
  D（BY-DESIGN / CONFIRMED — mechanical only）,
  C（当該条文の他の数値・算定式・他項他条項は非介入）,
  U（人間の法的レビューなし、当該期間の法的評価・他条項は未判定）。

- law `325AC0000000226` (地方税法), revision `325AC0000000226_20261101_508AC0000000002`,
  raw snapshot `data/raw/325AC0000000226_20261101_508AC0000000002.law.json`, SHA-256 pin `3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53`,
  article Num 614, paragraph 1 (本則),
  `LawBody[2]/MainProvision/MainProvision[2]/Article:614/Article#614/Paragraph#1/ParagraphSentence/Sentence#1`.

- Normative unit `NORM|4a3086f01a3ad4552fed278d8f11c8735df745e6b113c0a9f3494d4a7d44d071` (kind CONDITION); dependency-free and `NOT_STARTED`.

- Needle 「しくは二百五十万円以下の罰金に処し」；
  ONLY the 二百五十万円以下 INCLUSIVE ceiling on the 罰金 (fine of at most 2,500,000 yen) in 地方税法 art. 614(1). The 滞納処分費増大行為の構成要件, the 拘禁刑 and 他項他条項 are NOT MODELLED. The needle is verbatim inside the pinned article + paragraph
  of the raw snapshot (verbatim scoped hit). Scope verification was scoped to the
  article + paragraph of the source path, not to the whole law text.

- Boundaries: inScopeBool 0 = true (zero), inScopeBool 1 = true (small_input), inScopeBool 2_499_999 = true (threshold_below), inScopeBool 2_500_000 = true (threshold_at (inclusive)), inScopeBool 2_500_001 = false (threshold_above) — 5 distinct categories, all kernel-decided.

- Independent spec states the boundary from statutory literals only
  (single literal 2_500_000, no impl identifier); universal axiom-free bridge
  (`agree_scope`) by `rfl`. Statutory literals live only in `def specInScope` before
  the first `theorem ` marker. 「二百五十万以下」 is INCLUSIVE (threshold itself qualifies).

### LocalTax72_60TenMillionStrict.lean

独立再抽出（一次資料）による照合・判定。BY-DESIGN / CONFIRMED。
Mechanical (script-generated), not human; transcription/structure check only, NOT legal approval.

- H/T/D/C/U: H（ONLY the 千万円を超える STRICT threshold on the 免れた税額 (unpaid tax amount exceeding 10,000,000 yen) in 地方税法 art. 72_60(2). The 情状判断, the 罰金 ceiling and 他項他条項 are NOT MODELLED.）,
  T（scoped needle 照合 + transcription yield + kernel 境界5区分 + lake build）,
  D（BY-DESIGN / CONFIRMED — mechanical only）,
  C（当該条文の他の数値・算定式・他項他条項は非介入）,
  U（人間の法的レビューなし、当該期間の法的評価・他条項は未判定）。

- law `325AC0000000226` (地方税法), revision `325AC0000000226_20261101_508AC0000000002`,
  raw snapshot `data/raw/325AC0000000226_20261101_508AC0000000002.law.json`, SHA-256 pin `3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53`,
  article Num 72_60, paragraph 2 (本則),
  `LawBody[2]/MainProvision/MainProvision[1]/Article:72_60/Article#72_60/Paragraph#2/ParagraphSentence/Sentence#1`.

- Normative unit `NORM|ac00cce6d3e15b9368160b76d426cf96a9d2dad7f5ac049670ba2604c6d03f52` (kind EXCEPTION); dependency-free and `NOT_STARTED`.

- Needle 「税額が千万円を超える場合には、情」；
  ONLY the 千万円を超える STRICT threshold on the 免れた税額 (unpaid tax amount exceeding 10,000,000 yen) in 地方税法 art. 72_60(2). The 情状判断, the 罰金 ceiling and 他項他条項 are NOT MODELLED. The needle is verbatim inside the pinned article + paragraph
  of the raw snapshot (verbatim scoped hit). Scope verification was scoped to the
  article + paragraph of the source path, not to the whole law text.

- Boundaries: inScopeBool 0 = false (zero), inScopeBool 1 = false (small_input), inScopeBool 9_999_999 = false (threshold_below), inScopeBool 10_000_000 = false (threshold_at (exclusive)), inScopeBool 10_000_001 = true (threshold_above) — 5 distinct categories, all kernel-decided.

- Independent spec states the boundary from statutory literals only
  (single literal 10_000_000, no impl identifier); universal axiom-free bridge
  (`agree_scope`) by `rfl`. Statutory literals live only in `def specInScope` before
  the first `theorem ` marker. 「千万を超える」 is STRICT (threshold itself does NOT qualify).

