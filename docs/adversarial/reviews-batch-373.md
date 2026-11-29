# Adversarial review — batch 373

Mechanical (not human) independent re-extraction of five dependency-free,
single-statutory-literal normative units from the pinned e-Gov snapshot of
地方税法 (law 325AC0000000226, revision 325AC0000000226_20261101_508AC0000000002).
No human legal approval is recorded here; every unit remains
`LEGAL_REVIEW_PENDING`.

The needles below were re-extracted independently from the primary sources
(一次資料) and matched verbatim against the pinned raw e-Gov JSON, scoped to the
cited article **and paragraph** of the named `source_path` — never accepted as
a number found merely somewhere in the whole law text. The queue records were
filtered with ONE mmap pass of `build/batch373_candidates.py` over
`build/task_queue.json` (880264971 bytes;
39,887
`NOT_STARTED` records; 306 narrow candidates and
448 eligible superset tasks cached under gitignored
`build/batch373_candidates.json` / `build/batch373_wide.json`). Filtering kept law id in
{325AC0000000073, 325AC0000000226}, status `NOT_STARTED`, no dependencies,
verifiable kind, empty `unhandled_conditions`, exact coverage + unique ids,
a source path traversing MainProvision only (no 附則), short scoped text
(<800 chars), a threshold marker (以上 / 以下 / 超え / 以内 / をこえ) and a
single kanji numeral >= 2. The caches were built against the CURRENT tree,
so needles already modelled by earlier batches (through batch 371) were
excluded. Every wide-cache entry was itself filtered to `NOT_STARTED` by that
single mmap pass; no second queue read was performed.

Candidates that FAILED the mandatory pre-validation were REPLACED, never
promoted. The 相続税法 narrow set contributed 27 not-modelled candidates but none
with a single kanji numeral >= 2 threshold (its 「以下」 clauses carry rates or
multiple numerals), and none of its wide-cache entries yielded a passing window.
The 地方税法 narrow set contributed 238 not-modelled candidates, 22 with a single
numeral >= 2 threshold; these were superseded by the wider cached miner because
many were 「・」 decimal fractions, `百分のN` rates, or penalty templates
already modelled verbatim (or as a substring of a modelled needle) in the
current tree. The broader
`build/batch373_mine_all.py` pass produced 435 needles over 95 distinct
article+paragraphs. Every needle already present in a module header, every
「・」 decimal, every sub-one threshold fragment such as art. 448
「〇二／〇五／〇九リットル」 (where the mined numeral is only a fragment of a
0.2 / 0.5 / 0.9-litre decimal, not an integer threshold), every threshold
carrying the statutory literal 1 (「一年以下の拘禁刑」), every identical trimmed
needle, and every needle whose difflib ratio against an existing needle reached
0.85 was rejected. Only 地方税法 appeared in the fresh wide set, so all five
finalised units come from 地方税法. Of 178 needle/unit pairs that
passed all gates, the five finalised units were selected for distinct articles
(700_67, 324, 701_61, 733_21, 733_18), distinct needles, distinct or cleanly separated clause windows, and
low pairwise similarity. Near-duplicate ratios against all modelled needles
were 0.8438, 0.7805, 0.8085, 0.8136, 0.8229 — all strictly below 0.85 — and the maximum pairwise ratio among
the five picks was 0.4444, between the art. 701_61
「ころにより計算した金額を控除した税額）が三百万円を超えるときは、同項に規定す」
and art. 733_18
「納税者又は特別徴収義務者の責めに帰すべき事由がないと認められるものがあるときは、その事実に基づく税額として政令で定めるところにより計算した金額を控除した税額）が三百万円を超える」
windows — different articles, different clause contexts, and different
operational provisions (不申告加算金額 vs. 重加算税).

Each candidate was then pre-validated by importing
`scripts/ci/generate_verification_evidence.py` (module import only, `main()`
NOT run), using `checks_by_module()` (755 modules at selection
and final pre-validation) and `tq.build_tasks` for 地方税法
(38,410 tasks) and 相続税法
(2,775 tasks), and confirming verifiable kind,
empty `unhandled_conditions`, no UNRESOLVED unit, `clause_correspondence` True with basis
`spec numerals / rate ratio in clause`, unit text inside
`scoped_article_text(law, article, needles)`, coverage exact + unique ids, a
MainProvision-only source path, SHA-256 pin, revision match, and verbatim
law/revision/needle presence in the article + paragraph of the raw JSON. All five
units passed (`build/batch373_pick.log`, `MANDATORY_PREVALIDATION_ALL_OK True`,
then `build/batch373_final_prevalidation.out`, again
`MANDATORY_PREVALIDATION_ALL_OK True`). The generated Spec.lean files were
re-checked so that statutory literals live only inside `def specInScope` before
the first `theorem ` marker, with an independent formula (no implementation
identifier), a universal axiom-free bridge, a Decidable Bool mirror, and 5
distinct kernel-decided boundary categories in every module. Units are genuine
numeric thresholds, never numeral-only matches; each has one spec literal >= 2
attached to its marker. 「以上」/「以下」/「以内」 are INCLUSIVE;
「を超える」/「超え」 are STRICT. No statutory literal 1 is used as a threshold
value in any spec (single spec literals: 3, 5_000_000, 3_000_000, 500_000, 3_000_000). The single-literal
`百分のN` rule does not apply to any of these units. All boundary examples are
kernel-decided (`by unfold ...; decide`, `by decide`), not asserted by prose.
`python scripts/ci/generate_umbrella.py` reported
`wrote 2910 unique imports from 2910 modules`, `--check` reported
`umbrella canonical: OK expected=2910 actual=2910 duplicates=0`, and
`lake.exe build` completed successfully (2913 jobs). The transcription audit
passed 925/925 checks with exit code 0 (5 new scoped yields in
`scripts/ci/transcription_audit.py` and 5 registry entries).

**This document was produced mechanically by a script, not by a human reviewer.
It is a transcription/structure check only and is NOT legal approval.**

### LocalTax700_67ThreeInclusive.lean

独立再抽出（一次資料）による照合・判定。BY-DESIGN / CONFIRMED。
Mechanical (script-generated), not human; transcription/structure check only, NOT legal approval.

- H/T/D/C/U: H（ONLY the 三年以下 INCLUSIVE ceiling on the 拘禁刑 (imprisonment for at most three years) in 地方税法 art. 700_67(1). The 財産の価額の減損 / 滞納処分費の増大 conduct elements, the 罰金 and 他項他条項 are NOT MODELLED.）,
  T（scoped needle 照合 + transcription yield + kernel 境界5区分 + lake build）,
  D（BY-DESIGN / CONFIRMED — mechanical only）,
  C（当該条文の他の数値・算定式・他項他条項は非介入）,
  U（人間の法的レビューなし、当該期間の法的評価・他条項は未判定）。

- law `325AC0000000226` (地方税法), revision `325AC0000000226_20261101_508AC0000000002`,
  raw snapshot `data/raw/325AC0000000226_20261101_508AC0000000002.law.json`, SHA-256 pin `3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53`,
  article Num 700_67, paragraph 1 (本則),
  `LawBody[2]/MainProvision/MainProvision[3]/Article:700_67/Article#700_67/Paragraph#1/ParagraphSentence/Sentence#1`.

- Normative unit `NORM|87464945ebc7b4c7252bcd4aea5f816412dfae77e7e900d2ebedf5a2c337fc2f` (kind CONDITION); dependency-free and `NOT_STARTED`.
  Pre-validation: verifiable kind, empty `unhandled_conditions`, coverage exact + unique ids,
  `clause_correspondence` True with basis `spec numerals / rate ratio in clause`,
  unit text in `scoped_article_text`, SHA-256 + revision pins, and verbatim
  law/revision/needle in the scoped article + paragraph — all CONFIRMED mechanically.

- Needle 「し、又はその現状を改変して、その財産の価額を減損し、若しくはその滞納処分に係る滞納処分費を増大させる行為をしたときは、その者は、三年以下の拘禁刑若し」；
  ONLY the 三年以下 INCLUSIVE ceiling on the 拘禁刑 (imprisonment for at most three years) in 地方税法 art. 700_67(1). The 財産の価額の減損 / 滞納処分費の増大 conduct elements, the 罰金 and 他項他条項 are NOT MODELLED. The needle is verbatim inside the pinned article + paragraph
  of the raw snapshot (verbatim scoped hit). Scope verification was scoped to the
  article + paragraph of the source path, not to the whole law text.

- Boundaries: inScopeBool 0 = true (zero), inScopeBool 1 = true (small_input), inScopeBool 2 = true (threshold_below), inScopeBool 3 = true (threshold_at (inclusive)), inScopeBool 4 = false (threshold_above) — 5 distinct categories, all kernel-decided.

- Independent spec states the boundary from statutory literals only
  (single literal 3, no impl identifier); universal axiom-free bridge
  (`agree_scope`) by `rfl`. Statutory literals live only in `def specInScope` before
  the first `theorem ` marker. 「三以下」 is INCLUSIVE (threshold itself qualifies).

### LocalTax324FiveMillionStrict.lean

独立再抽出（一次資料）による照合・判定。BY-DESIGN / CONFIRMED。
Mechanical (script-generated), not human; transcription/structure check only, NOT legal approval.

- H/T/D/C/U: H（ONLY the 五百万円を超える STRICT threshold on the 免れた税額 (unpaid tax amount exceeding 5,000,000 yen) that raises the 罰金 ceiling in 地方税法 art. 324(6). The 情状判断, the 罰金の上限 computation and 他項他条項 are NOT MODELLED.）,
  T（scoped needle 照合 + transcription yield + kernel 境界5区分 + lake build）,
  D（BY-DESIGN / CONFIRMED — mechanical only）,
  C（当該条文の他の数値・算定式・他項他条項は非介入）,
  U（人間の法的レビューなし、当該期間の法的評価・他条項は未判定）。

- law `325AC0000000226` (地方税法), revision `325AC0000000226_20261101_508AC0000000002`,
  raw snapshot `data/raw/325AC0000000226_20261101_508AC0000000002.law.json`, SHA-256 pin `3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53`,
  article Num 324, paragraph 6 (本則),
  `LawBody[2]/MainProvision/MainProvision[2]/Article:324/Article#324/Paragraph#6/ParagraphSentence/Sentence#1`.

- Normative unit `NORM|edabac70c93cd69e7c580064bf449d25e80808d676c22fdd77513461eb6ef740` (kind EXCEPTION); dependency-free and `NOT_STARTED`.
  Pre-validation: verifiable kind, empty `unhandled_conditions`, coverage exact + unique ids,
  `clause_correspondence` True with basis `spec numerals / rate ratio in clause`,
  unit text in `scoped_article_text`, SHA-256 + revision pins, and verbatim
  law/revision/needle in the scoped article + paragraph — all CONFIRMED mechanically.

- Needle 「らず、五百万円を超える額でその免れ」；
  ONLY the 五百万円を超える STRICT threshold on the 免れた税額 (unpaid tax amount exceeding 5,000,000 yen) that raises the 罰金 ceiling in 地方税法 art. 324(6). The 情状判断, the 罰金の上限 computation and 他項他条項 are NOT MODELLED. The needle is verbatim inside the pinned article + paragraph
  of the raw snapshot (verbatim scoped hit). Scope verification was scoped to the
  article + paragraph of the source path, not to the whole law text.

- Boundaries: inScopeBool 0 = false (zero), inScopeBool 1 = false (small_input), inScopeBool 4_999_999 = false (threshold_below), inScopeBool 5_000_000 = false (threshold_at (exclusive)), inScopeBool 5_000_001 = true (threshold_above) — 5 distinct categories, all kernel-decided.

- Independent spec states the boundary from statutory literals only
  (single literal 5_000_000, no impl identifier); universal axiom-free bridge
  (`agree_scope`) by `rfl`. Statutory literals live only in `def specInScope` before
  the first `theorem ` marker. 「五百万を超える」 is STRICT (threshold itself does NOT qualify).

### LocalTax701_61ThreeMillionStrict.lean

独立再抽出（一次資料）による照合・判定。BY-DESIGN / CONFIRMED。
Mechanical (script-generated), not human; transcription/structure check only, NOT legal approval.

- H/T/D/C/U: H（ONLY the 三百万円を超える STRICT threshold on the adjusted 税額 (amount exceeding 3,000,000 yen) that changes the 不申告加算金額 in 地方税法 art. 701_61(4). The 政令で定める computation, the 各号割合 and 他項他条項 are NOT MODELLED.）,
  T（scoped needle 照合 + transcription yield + kernel 境界5区分 + lake build）,
  D（BY-DESIGN / CONFIRMED — mechanical only）,
  C（当該条文の他の数値・算定式・他項他条項は非介入）,
  U（人間の法的レビューなし、当該期間の法的評価・他条項は未判定）。

- law `325AC0000000226` (地方税法), revision `325AC0000000226_20261101_508AC0000000002`,
  raw snapshot `data/raw/325AC0000000226_20261101_508AC0000000002.law.json`, SHA-256 pin `3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53`,
  article Num 701_61, paragraph 4 (本則),
  `LawBody[2]/MainProvision/MainProvision[3]/Article:701_61/Article#701_61/Paragraph#4/ParagraphSentence/Sentence#1`.

- Normative unit `NORM|63a780070e729e4221e7aba77ffd0c2edf4ded0280d4e318c73ca86b3712af72` (kind EXCEPTION); dependency-free and `NOT_STARTED`.
  Pre-validation: verifiable kind, empty `unhandled_conditions`, coverage exact + unique ids,
  `clause_correspondence` True with basis `spec numerals / rate ratio in clause`,
  unit text in `scoped_article_text`, SHA-256 + revision pins, and verbatim
  law/revision/needle in the scoped article + paragraph — all CONFIRMED mechanically.

- Needle 「ころにより計算した金額を控除した税額）が三百万円を超えるときは、同項に規定す」；
  ONLY the 三百万円を超える STRICT threshold on the adjusted 税額 (amount exceeding 3,000,000 yen) that changes the 不申告加算金額 in 地方税法 art. 701_61(4). The 政令で定める computation, the 各号割合 and 他項他条項 are NOT MODELLED. The needle is verbatim inside the pinned article + paragraph
  of the raw snapshot (verbatim scoped hit). Scope verification was scoped to the
  article + paragraph of the source path, not to the whole law text.

- Boundaries: inScopeBool 0 = false (zero), inScopeBool 1 = false (small_input), inScopeBool 2_999_999 = false (threshold_below), inScopeBool 3_000_000 = false (threshold_at (exclusive)), inScopeBool 3_000_001 = true (threshold_above) — 5 distinct categories, all kernel-decided.

- Independent spec states the boundary from statutory literals only
  (single literal 3_000_000, no impl identifier); universal axiom-free bridge
  (`agree_scope`) by `rfl`. Statutory literals live only in `def specInScope` before
  the first `theorem ` marker. 「三百万を超える」 is STRICT (threshold itself does NOT qualify).

### LocalTax733_21FiveHundredThousandStrict.lean

独立再抽出（一次資料）による照合・判定。BY-DESIGN / CONFIRMED。
Mechanical (script-generated), not human; transcription/structure check only, NOT legal approval.

- H/T/D/C/U: H（ONLY the 五十万円を超える STRICT threshold on the 免れた税額 (unpaid tax amount exceeding 500,000 yen) that raises the 罰金 ceiling in 地方税法 art. 733_21(5). The 情状判断, the 罰金の上限 computation and 他項他条項 are NOT MODELLED.）,
  T（scoped needle 照合 + transcription yield + kernel 境界5区分 + lake build）,
  D（BY-DESIGN / CONFIRMED — mechanical only）,
  C（当該条文の他の数値・算定式・他項他条項は非介入）,
  U（人間の法的レビューなし、当該期間の法的評価・他条項は未判定）。

- law `325AC0000000226` (地方税法), revision `325AC0000000226_20261101_508AC0000000002`,
  raw snapshot `data/raw/325AC0000000226_20261101_508AC0000000002.law.json`, SHA-256 pin `3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53`,
  article Num 733_21, paragraph 5 (本則),
  `LawBody[2]/MainProvision/MainProvision[3]/Article:733_21/Article#733_21/Paragraph#5/ParagraphSentence/Sentence#1`.

- Normative unit `NORM|45a781ca691701ef1d0825f7b17d7c27b81ab1d748232803b71b4555af494921` (kind EXCEPTION); dependency-free and `NOT_STARTED`.
  Pre-validation: verifiable kind, empty `unhandled_conditions`, coverage exact + unique ids,
  `clause_correspondence` True with basis `spec numerals / rate ratio in clause`,
  unit text in `scoped_article_text`, SHA-256 + revision pins, and verbatim
  law/revision/needle in the scoped article + paragraph — all CONFIRMED mechanically.

- Needle 「免れた税額が五十万円を超える場合には、情状により」；
  ONLY the 五十万円を超える STRICT threshold on the 免れた税額 (unpaid tax amount exceeding 500,000 yen) that raises the 罰金 ceiling in 地方税法 art. 733_21(5). The 情状判断, the 罰金の上限 computation and 他項他条項 are NOT MODELLED. The needle is verbatim inside the pinned article + paragraph
  of the raw snapshot (verbatim scoped hit). Scope verification was scoped to the
  article + paragraph of the source path, not to the whole law text.

- Boundaries: inScopeBool 0 = false (zero), inScopeBool 1 = false (small_input), inScopeBool 499_999 = false (threshold_below), inScopeBool 500_000 = false (threshold_at (exclusive)), inScopeBool 500_001 = true (threshold_above) — 5 distinct categories, all kernel-decided.

- Independent spec states the boundary from statutory literals only
  (single literal 500_000, no impl identifier); universal axiom-free bridge
  (`agree_scope`) by `rfl`. Statutory literals live only in `def specInScope` before
  the first `theorem ` marker. 「五十万を超える」 is STRICT (threshold itself does NOT qualify).

### LocalTax733_18ThreeMillionStrict.lean

独立再抽出（一次資料）による照合・判定。BY-DESIGN / CONFIRMED。
Mechanical (script-generated), not human; transcription/structure check only, NOT legal approval.

- H/T/D/C/U: H（ONLY the 三百万円を超える STRICT threshold on the adjusted 税額 (amount exceeding 3,000,000 yen) in 地方税法 art. 733_18(5). The 責めに帰すべき事由 判断, the 政令で定める computation and 他項他条項 are NOT MODELLED.）,
  T（scoped needle 照合 + transcription yield + kernel 境界5区分 + lake build）,
  D（BY-DESIGN / CONFIRMED — mechanical only）,
  C（当該条文の他の数値・算定式・他項他条項は非介入）,
  U（人間の法的レビューなし、当該期間の法的評価・他条項は未判定）。

- law `325AC0000000226` (地方税法), revision `325AC0000000226_20261101_508AC0000000002`,
  raw snapshot `data/raw/325AC0000000226_20261101_508AC0000000002.law.json`, SHA-256 pin `3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53`,
  article Num 733_18, paragraph 5 (本則),
  `LawBody[2]/MainProvision/MainProvision[3]/Article:733_18/Article#733_18/Paragraph#5/ParagraphSentence/Sentence#1`.

- Normative unit `NORM|428fb0f683070b415ecd8732e9c28ee13b48c7e54ff0917e6b5326ed9539a273` (kind EXCEPTION); dependency-free and `NOT_STARTED`.
  Pre-validation: verifiable kind, empty `unhandled_conditions`, coverage exact + unique ids,
  `clause_correspondence` True with basis `spec numerals / rate ratio in clause`,
  unit text in `scoped_article_text`, SHA-256 + revision pins, and verbatim
  law/revision/needle in the scoped article + paragraph — all CONFIRMED mechanically.

- Needle 「納税者又は特別徴収義務者の責めに帰すべき事由がないと認められるものがあるときは、その事実に基づく税額として政令で定めるところにより計算した金額を控除した税額）が三百万円を超える」；
  ONLY the 三百万円を超える STRICT threshold on the adjusted 税額 (amount exceeding 3,000,000 yen) in 地方税法 art. 733_18(5). The 責めに帰すべき事由 判断, the 政令で定める computation and 他項他条項 are NOT MODELLED. The needle is verbatim inside the pinned article + paragraph
  of the raw snapshot (verbatim scoped hit). Scope verification was scoped to the
  article + paragraph of the source path, not to the whole law text.

- Boundaries: inScopeBool 0 = false (zero), inScopeBool 1 = false (small_input), inScopeBool 2_999_999 = false (threshold_below), inScopeBool 3_000_000 = false (threshold_at (exclusive)), inScopeBool 3_000_001 = true (threshold_above) — 5 distinct categories, all kernel-decided.

- Independent spec states the boundary from statutory literals only
  (single literal 3_000_000, no impl identifier); universal axiom-free bridge
  (`agree_scope`) by `rfl`. Statutory literals live only in `def specInScope` before
  the first `theorem ` marker. 「三百万を超える」 is STRICT (threshold itself does NOT qualify).

