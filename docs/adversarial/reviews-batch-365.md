# Adversarial review — batch 365

Mechanical (not human) independent re-extraction of five dependency-free,
single-statutory-literal normative units from the pinned e-Gov snapshot of
地方税法 (law 325AC0000000226, revision 325AC0000000226_20261101_508AC0000000002).
No human legal approval is recorded here; every unit remains
`LEGAL_REVIEW_PENDING`.

The needles below were re-extracted independently from the primary sources
(一次資料) and matched verbatim against the pinned raw e-Gov JSON, scoped to the
cited article **and paragraph** of the named `source_path` — never accepted as
a number found merely somewhere in the whole law text. The queue records were
filtered with ONE mmap pass of `build/batch365_candidates.py` over
`build/task_queue.json` (880265881 bytes;
39,922
`NOT_STARTED` records; 314 narrow candidates and
476 eligible superset tasks cached under gitignored
`build/batch365_candidates.json` / `build/batch365_wide.json`). Filtering kept law id in
{325AC0000000073, 325AC0000000226}, status `NOT_STARTED`, no dependencies,
verifiable kind, empty `unhandled_conditions`, exact coverage + unique ids,
a source path traversing MainProvision only (no 附則), short scoped text
(<800 chars), a threshold marker (以上 / 以下 / 超え / 以内 / をこえ) and a
single kanji numeral >= 2. The caches were built against the CURRENT tree, so needles
already modelled by earlier batches (through batch 363) were excluded. Every
wide-cache entry was itself filtered to `NOT_STARTED` by that single mmap pass;
no second queue read was performed.

Candidates that FAILED the mandatory pre-validation were REPLACED, never
promoted. The 相続税法 narrow set contributed none of the 27 not-modelled
candidates (no single numeral >= 2 threshold survived). The 地方税法 narrow
set contributed 28 not-modelled single-literal candidates, all rejected:
art. 154 / 448 are 「・」 decimal fractions (一・五リットル, 〇・〇二／〇・〇五／〇・〇九リットル,
〇・二五／〇・八キロワット) where a mined `lit` is a numeral-only fragment of a
sub-one threshold; art. 314_2 / 321 / 350 carry a `百分のN` rate or two distinct
literals >= 2; art. 485_4 / 614 / 696 / 700_67 / 729 / 733_25 「二百五十万円以下」,
「三年以下の拘禁刑」 and 「三百万円を超える」 whole-clause windows are needles or
templates already modelled by earlier batches. `build/batch365_select.py` gates
were applied inside the broader cached pass instead. The broader
`build/batch365_mine_all.py` pass produced 624 needles over 115 distinct
article+paragraphs. Every needle already present in a module header, every
「・」 decimal (art. 448), every penalty template carrying the statutory literal 1
(「一年以下の拘禁刑」), every identical trimmed needle across articles, and every
needle whose difflib ratio against an existing needle reached 0.85 was rejected.
Only 地方税法 appeared in the fresh wide set, so all five finalised units come
from 地方税法. Of 899 needle/unit pairs that passed all gates, the
five finalised units were selected for distinct articles, distinct needles,
low pairwise similarity, diverse statutory literals and modes, and clean
clause windows. A difflib near-duplicate sweep of every final needle against
all modelled needles AND pairwise among the five picks is below 0.85 in every
case (maximum pairwise ratio 0.5333, between the art. 73_11
「三十万円以下の罰金に処する。」 and art. 485_4 「三年以下の拘禁」 windows —
different articles, different subjects, different thresholds). All five picks
are distinct queue units with distinct ids and distinct articles
(314_2, 478, 688, 73_11, 485_4).

Each candidate was then pre-validated by importing
`scripts/ci/generate_verification_evidence.py` (module import only, `main()`
NOT run), using `checks_by_module()` (735 modules at selection)
and `tq.build_tasks` for 地方税法 (38,410 tasks)
and 相続税法 (2,775 tasks), and confirming verifiable kind,
empty `unhandled_conditions`, no UNRESOLVED unit, `clause_correspondence` True with basis
`spec numerals / rate ratio in clause`, unit text inside
`scoped_article_text(law, article, needles)`, coverage exact + unique ids, a
MainProvision-only source path, SHA-256 pin, revision match, and verbatim
law/revision/needle presence in the article + paragraph of the raw JSON. All five
units passed (`build/batch365_pick.log`, `MANDATORY_PREVALIDATION_ALL_OK True`),
and the generated modules were re-checked by the same module import
(`build/batch365_final_prevalidation.out`, `MANDATORY_PREVALIDATION_ALL_OK True`,
735 modules at final check).
The generated Spec.lean files were re-checked so that statutory literals live
only inside `def specInScope` before the first `theorem ` marker, with an
independent formula (no implementation identifier), a universal axiom-free
bridge, a Decidable Bool mirror, and 5 distinct kernel-decided boundary
categories in every module. Units are genuine numeric thresholds, never
numeral-only matches; each has one spec literal >= 2 attached to its marker.
「以上」/「以下」/「以内」 are INCLUSIVE; 「を超える」/「超え」 are STRICT. No statutory
literal 1 is used as a threshold value in any spec (single spec literals:
9_000_000, 500_000, 3_000_000, 300_000, 3). The single-literal `百分のN` rule does not
apply to any of these units. All boundary examples are
kernel-decided (`by unfold ...; decide`, `by decide`), not asserted by prose.
`python scripts/ci/generate_umbrella.py` reported
`wrote 2850 unique imports from 2850 modules`, `--check` reported
`umbrella canonical: OK expected=2850 actual=2850 duplicates=0`, and
`lake.exe build` completed successfully (2853 jobs). The transcription audit
passed 905/905 checks with exit code 0 (5 new scoped yields in
`scripts/ci/transcription_audit.py` and 5 registry entries).

**This document was produced mechanically by a script, not by a human reviewer.
It is a transcription/structure check only and is NOT legal approval.**

### LocalTax314_2NineMillionInclusive.lean

独立再抽出（一次資料）による照合・判定。BY-DESIGN / CONFIRMED。
Mechanical (script-generated), not human; transcription/structure check only, NOT legal approval.

- H/T/D/C/U: H（ONLY the 九百万円以下 INCLUSIVE ceiling on 合計所得金額 (total income not exceeding 9,000,000 yen) in 地方税法 art. 314_2(1). The 所得控除額算定, the 保険料区分 and 他項他条項 are NOT MODELLED.）,
  T（scoped needle 照合 + transcription yield + kernel 境界5区分 + lake build）,
  D（BY-DESIGN / CONFIRMED — mechanical only）,
  C（当該条文の他の数値・算定式・他項他条項は非介入）,
  U（人間の法的レビューなし、当該期間の法的評価・他条項は未判定）。

- law `325AC0000000226` (地方税法), revision `325AC0000000226_20261101_508AC0000000002`,
  raw snapshot `data/raw/325AC0000000226_20261101_508AC0000000002.law.json`, SHA-256 pin `3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53`,
  article Num 314_2, paragraph 1 (本則),
  `LawBody[2]/MainProvision/MainProvision[2]/Article:314_2/Article#314_2/Paragraph#1/Item#10_2/Subitem1#1/Subitem1Sentence/Column#1/Sentence#1`.

- Normative unit `NORM|2f4b77f3f5ac11f807d2a4b98dd6d9995fad3d735b87a5aba237c64368ba5cb5` (kind CONDITION); dependency-free and `NOT_STARTED`.

- Needle 「計所得金額が九百万円以下である場合」；
  ONLY the 九百万円以下 INCLUSIVE ceiling on 合計所得金額 (total income not exceeding 9,000,000 yen) in 地方税法 art. 314_2(1). The 所得控除額算定, the 保険料区分 and 他項他条項 are NOT MODELLED. The needle is verbatim inside the pinned article + paragraph
  of the raw snapshot (verbatim scoped hit). Scope verification was scoped to the
  article + paragraph of the source path, not to the whole law text.

- Boundaries: inScopeBool 0 = true (zero), inScopeBool 1 = true (small_input), inScopeBool 8_999_999 = true (threshold_below), inScopeBool 9_000_000 = true (threshold_at (inclusive)), inScopeBool 9_000_001 = false (threshold_above) — 5 distinct categories, all kernel-decided.

- Independent spec states the boundary from statutory literals only
  (single literal 9_000_000, no impl identifier); universal axiom-free bridge
  (`agree_scope`) by `rfl`. Statutory literals live only in `def specInScope` before
  the first `theorem ` marker. 「九百万以下」 is INCLUSIVE (threshold itself qualifies).

### LocalTax478FiveHundredThousandStrict.lean

独立再抽出（一次資料）による照合・判定。BY-DESIGN / CONFIRMED。
Mechanical (script-generated), not human; transcription/structure check only, NOT legal approval.

- H/T/D/C/U: H（ONLY the 五十万円を超える STRICT threshold on the 免れた税額 (unpaid tax amount exceeding 500,000 yen) in 地方税法 art. 478(5). The 罰金の額 computation, the 情状判断 and 他項他条項 are NOT MODELLED.）,
  T（scoped needle 照合 + transcription yield + kernel 境界5区分 + lake build）,
  D（BY-DESIGN / CONFIRMED — mechanical only）,
  C（当該条文の他の数値・算定式・他項他条項は非介入）,
  U（人間の法的レビューなし、当該期間の法的評価・他条項は未判定）。

- law `325AC0000000226` (地方税法), revision `325AC0000000226_20261101_508AC0000000002`,
  raw snapshot `data/raw/325AC0000000226_20261101_508AC0000000002.law.json`, SHA-256 pin `3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53`,
  article Num 478, paragraph 5 (本則),
  `LawBody[2]/MainProvision/MainProvision[2]/Article:478/Article#478/Paragraph#5/ParagraphSentence/Sentence#1`.

- Normative unit `NORM|c9104ab322056db938984a643aea0782bdf65a409e4a1d1316e8aeb2efa66c4b` (kind EXCEPTION); dependency-free and `NOT_STARTED`.

- Needle 「かかわらず、五十万円を超える額でその免れた税額に」；
  ONLY the 五十万円を超える STRICT threshold on the 免れた税額 (unpaid tax amount exceeding 500,000 yen) in 地方税法 art. 478(5). The 罰金の額 computation, the 情状判断 and 他項他条項 are NOT MODELLED. The needle is verbatim inside the pinned article + paragraph
  of the raw snapshot (verbatim scoped hit). Scope verification was scoped to the
  article + paragraph of the source path, not to the whole law text.

- Boundaries: inScopeBool 0 = false (zero), inScopeBool 1 = false (small_input), inScopeBool 499_999 = false (threshold_below), inScopeBool 500_000 = false (threshold_at (exclusive)), inScopeBool 500_001 = true (threshold_above) — 5 distinct categories, all kernel-decided.

- Independent spec states the boundary from statutory literals only
  (single literal 500_000, no impl identifier); universal axiom-free bridge
  (`agree_scope`) by `rfl`. Statutory literals live only in `def specInScope` before
  the first `theorem ` marker. 「五十万を超える」 is STRICT (threshold itself does NOT qualify).

### LocalTax688ThreeMillionStrict.lean

独立再抽出（一次資料）による照合・判定。BY-DESIGN / CONFIRMED。
Mechanical (script-generated), not human; transcription/structure check only, NOT legal approval.

- H/T/D/C/U: H（ONLY the 三百万円を超える STRICT threshold on the 控除後税額 (adjusted tax amount exceeding 3,000,000 yen) in 地方税法 art. 688(4). The 不申告加算金額 算定, the 責めに帰すべき事由判断 and 他項他条項 are NOT MODELLED.）,
  T（scoped needle 照合 + transcription yield + kernel 境界5区分 + lake build）,
  D（BY-DESIGN / CONFIRMED — mechanical only）,
  C（当該条文の他の数値・算定式・他項他条項は非介入）,
  U（人間の法的レビューなし、当該期間の法的評価・他条項は未判定）。

- law `325AC0000000226` (地方税法), revision `325AC0000000226_20261101_508AC0000000002`,
  raw snapshot `data/raw/325AC0000000226_20261101_508AC0000000002.law.json`, SHA-256 pin `3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53`,
  article Num 688, paragraph 4 (本則),
  `LawBody[2]/MainProvision/MainProvision[2]/Article:688/Article#688/Paragraph#4/ParagraphSentence/Sentence#1`.

- Normative unit `NORM|6d0dd28c85a52ff62787ddf36660afc577cedf379946dc4bcfd20ed947861f80` (kind EXCEPTION); dependency-free and `NOT_STARTED`.

- Needle 「て政令で定めるところにより計算した金額を控除した税額）が三百万円を超えるときは」；
  ONLY the 三百万円を超える STRICT threshold on the 控除後税額 (adjusted tax amount exceeding 3,000,000 yen) in 地方税法 art. 688(4). The 不申告加算金額 算定, the 責めに帰すべき事由判断 and 他項他条項 are NOT MODELLED. The needle is verbatim inside the pinned article + paragraph
  of the raw snapshot (verbatim scoped hit). Scope verification was scoped to the
  article + paragraph of the source path, not to the whole law text.

- Boundaries: inScopeBool 0 = false (zero), inScopeBool 1 = false (small_input), inScopeBool 2_999_999 = false (threshold_below), inScopeBool 3_000_000 = false (threshold_at (exclusive)), inScopeBool 3_000_001 = true (threshold_above) — 5 distinct categories, all kernel-decided.

- Independent spec states the boundary from statutory literals only
  (single literal 3_000_000, no impl identifier); universal axiom-free bridge
  (`agree_scope`) by `rfl`. Statutory literals live only in `def specInScope` before
  the first `theorem ` marker. 「三百万を超える」 is STRICT (threshold itself does NOT qualify).

### LocalTax73_11ThreeHundredThousandInclusive.lean

独立再抽出（一次資料）による照合・判定。BY-DESIGN / CONFIRMED。
Mechanical (script-generated), not human; transcription/structure check only, NOT legal approval.

- H/T/D/C/U: H（ONLY the 三十万円以下 INCLUSIVE ceiling on the 罰金 (fine of at most 300,000 yen) in 地方税法 art. 73_11(1). The 違反行為の構成要件 and 他項他条項 are NOT MODELLED.）,
  T（scoped needle 照合 + transcription yield + kernel 境界5区分 + lake build）,
  D（BY-DESIGN / CONFIRMED — mechanical only）,
  C（当該条文の他の数値・算定式・他項他条項は非介入）,
  U（人間の法的レビューなし、当該期間の法的評価・他条項は未判定）。

- law `325AC0000000226` (地方税法), revision `325AC0000000226_20261101_508AC0000000002`,
  raw snapshot `data/raw/325AC0000000226_20261101_508AC0000000002.law.json`, SHA-256 pin `3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53`,
  article Num 73_11, paragraph 1 (本則),
  `LawBody[2]/MainProvision/MainProvision[1]/Article:73_11/Article#73_11/Paragraph#1/ParagraphSentence/Sentence#1`.

- Normative unit `NORM|44ddbba371918b0b53cee10327d4a97a4dce75b61f95e59e461b09562839982b` (kind REFERENCE); dependency-free and `NOT_STARTED`.

- Needle 「違反行為をした者は、三十万円以下の罰金に処する。」；
  ONLY the 三十万円以下 INCLUSIVE ceiling on the 罰金 (fine of at most 300,000 yen) in 地方税法 art. 73_11(1). The 違反行為の構成要件 and 他項他条項 are NOT MODELLED. The needle is verbatim inside the pinned article + paragraph
  of the raw snapshot (verbatim scoped hit). Scope verification was scoped to the
  article + paragraph of the source path, not to the whole law text.

- Boundaries: inScopeBool 0 = true (zero), inScopeBool 1 = true (small_input), inScopeBool 299_999 = true (threshold_below), inScopeBool 300_000 = true (threshold_at (inclusive)), inScopeBool 300_001 = false (threshold_above) — 5 distinct categories, all kernel-decided.

- Independent spec states the boundary from statutory literals only
  (single literal 300_000, no impl identifier); universal axiom-free bridge
  (`agree_scope`) by `rfl`. Statutory literals live only in `def specInScope` before
  the first `theorem ` marker. 「三十万以下」 is INCLUSIVE (threshold itself qualifies).

### LocalTax485_4ThreeInclusive.lean

独立再抽出（一次資料）による照合・判定。BY-DESIGN / CONFIRMED。
Mechanical (script-generated), not human; transcription/structure check only, NOT legal approval.

- H/T/D/C/U: H（ONLY the 三年以下 INCLUSIVE ceiling on the 拘禁刑 (imprisonment of at most three years) in 地方税法 art. 485_4(1). The 滞納処分費増大行為の構成要件, the 罰金 and 他項他条項 are NOT MODELLED.）,
  T（scoped needle 照合 + transcription yield + kernel 境界5区分 + lake build）,
  D（BY-DESIGN / CONFIRMED — mechanical only）,
  C（当該条文の他の数値・算定式・他項他条項は非介入）,
  U（人間の法的レビューなし、当該期間の法的評価・他条項は未判定）。

- law `325AC0000000226` (地方税法), revision `325AC0000000226_20261101_508AC0000000002`,
  raw snapshot `data/raw/325AC0000000226_20261101_508AC0000000002.law.json`, SHA-256 pin `3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53`,
  article Num 485_4, paragraph 1 (本則),
  `LawBody[2]/MainProvision/MainProvision[2]/Article:485_4/Article#485_4/Paragraph#1/ParagraphSentence/Sentence#1`.

- Normative unit `NORM|8e3b73ee73d4745711ec731f825a1a3c3008debcebd3801edd417378cbdfa00a` (kind CONDITION); dependency-free and `NOT_STARTED`.

- Needle 「行為をしたときは、その者は、三年以下の拘禁」；
  ONLY the 三年以下 INCLUSIVE ceiling on the 拘禁刑 (imprisonment of at most three years) in 地方税法 art. 485_4(1). The 滞納処分費増大行為の構成要件, the 罰金 and 他項他条項 are NOT MODELLED. The needle is verbatim inside the pinned article + paragraph
  of the raw snapshot (verbatim scoped hit). Scope verification was scoped to the
  article + paragraph of the source path, not to the whole law text.

- Boundaries: inScopeBool 0 = true (zero), inScopeBool 1 = true (small_input), inScopeBool 2 = true (threshold_below), inScopeBool 3 = true (threshold_at (inclusive)), inScopeBool 4 = false (threshold_above) — 5 distinct categories, all kernel-decided.

- Independent spec states the boundary from statutory literals only
  (single literal 3, no impl identifier); universal axiom-free bridge
  (`agree_scope`) by `rfl`. Statutory literals live only in `def specInScope` before
  the first `theorem ` marker. 「三以下」 is INCLUSIVE (threshold itself qualifies).

