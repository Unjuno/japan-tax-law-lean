# Adversarial review — batch 371

Mechanical (not human) independent re-extraction of five dependency-free,
single-statutory-literal normative units from the pinned e-Gov snapshot of
地方税法 (law 325AC0000000226, revision 325AC0000000226_20261101_508AC0000000002).
No human legal approval is recorded here; every unit remains
`LEGAL_REVIEW_PENDING`.

The needles below were re-extracted independently from the primary sources
(一次資料) and matched verbatim against the pinned raw e-Gov JSON, scoped to the
cited article **and paragraph** of the named `source_path` — never accepted as
a number found merely somewhere in the whole law text. The queue records were
filtered with ONE mmap pass of `build/batch371_candidates.py` over
`build/task_queue.json` (880265205 bytes;
39,896
`NOT_STARTED` records; 307 narrow candidates and
454 eligible superset tasks cached under gitignored
`build/batch371_candidates.json` / `build/batch371_wide.json`). Filtering kept law id in
{325AC0000000073, 325AC0000000226}, status `NOT_STARTED`, no dependencies,
verifiable kind, empty `unhandled_conditions`, exact coverage + unique ids,
a source path traversing MainProvision only (no 附則), short scoped text
(<800 chars), a threshold marker (以上 / 以下 / 超え / 以内 / をこえ) and a
single kanji numeral >= 2. The caches were built against the CURRENT tree, so needles
already modelled by earlier batches (through batch 369) were excluded. Every
wide-cache entry was itself filtered to `NOT_STARTED` by that single mmap pass;
no second queue read was performed.

Candidates that FAILED the mandatory pre-validation were REPLACED, never
promoted. The 相続税法 narrow set contributed 27 not-modelled candidates but
none with a single kanji numeral >= 2 threshold (its 「以下」 clauses carry
rates or multiple numerals), and none of its 62 wide-cache entries yielded a
passing window. The 地方税法 narrow set contributed 239 not-modelled
candidates, 23 with a single numeral >= 2 threshold; these were superseded by
the wider cached miner because many were 「・」 decimal fractions, `百分のN`
rates, or penalty templates already modelled verbatim (or as a substring of a
modelled needle) in the current tree. The broader
`build/batch371_mine_all.py` pass produced 514 needles over 101 distinct
article+paragraphs. Every needle already present in a module header, every
「・」 decimal, every sub-one threshold fragment such as art. 448
「〇二／〇五／〇九リットル」 (where a mined numeral is only a fragment of a
sub-one threshold), every threshold carrying the statutory literal 1
(「一年以下の拘禁刑」), every identical trimmed needle, and every needle whose
difflib ratio against an existing needle reached 0.85 was rejected.
Only 地方税法 appeared in the fresh wide set, so all five finalised units come
from 地方税法. Of 305 needle/unit pairs that passed all gates, the
five finalised units were selected for distinct articles, distinct needles,
distinct statutory literals, low pairwise similarity, and clean clause windows.
A difflib near-duplicate sweep of every final needle against all modelled needles AND
pairwise among the five picks is below 0.85 in every case (maximum pairwise ratio
0.7928, between the art. 724
「万円を超える場合には、情状により、同項の罰金の額は、同項の規定にかかわらず、五十万円を超える額でその免れた税額に」
and art. 701_56
「前項の免れた税額が百万円を超える場合には、情状により、同項の罰金の額は、同項の規定にかかわらず、百万円を超える」
windows — different articles, different evaded-amount thresholds, and different
clause contexts). All five picks are distinct queue units with distinct ids and
distinct articles (614, 724, 701_56, 701_12, 72_95).

Each candidate was then pre-validated by importing
`scripts/ci/generate_verification_evidence.py` (module import only, `main()`
NOT run), using `checks_by_module()` (750 modules at selection)
and `tq.build_tasks` for 地方税法 (38,410 tasks)
and 相続税法 (2,775 tasks), and confirming verifiable kind,
empty `unhandled_conditions`, no UNRESOLVED unit, `clause_correspondence` True with basis
`spec numerals / rate ratio in clause`, unit text inside
`scoped_article_text(law, article, needles)`, coverage exact + unique ids, a
MainProvision-only source path, SHA-256 pin, revision match, and verbatim
law/revision/needle presence in the article + paragraph of the raw JSON. All five
units passed (`build/batch371_pick.log`, `MANDATORY_PREVALIDATION_ALL_OK True`,
then `build/batch371_final_prevalidation.out`, again
`MANDATORY_PREVALIDATION_ALL_OK True`, 755 modules at final check after the five
transcription yields were added).
The generated Spec.lean files were re-checked so that statutory literals live
only inside `def specInScope` before the first `theorem ` marker, with an
independent formula (no implementation identifier), a universal axiom-free
bridge, a Decidable Bool mirror, and 5 distinct kernel-decided boundary
categories in every module. Units are genuine numeric thresholds, never
numeral-only matches; each has one spec literal >= 2 attached to its marker.
「以上」/「以下」/「以内」 are INCLUSIVE; 「を超える」/「超え」 are STRICT. No statutory
literal 1 is used as a threshold value in any spec (single spec literals:
2, 500_000, 1_000_000, 3_000_000, 5_000_000). The single-literal `百分のN` rule does not
apply to any of these units. All boundary examples are
kernel-decided (`by unfold ...; decide`, `by decide`), not asserted by prose.
`python scripts/ci/generate_umbrella.py` reported
`wrote 2895 unique imports from 2895 modules`, `--check` reported
`umbrella canonical: OK expected=2895 actual=2895 duplicates=0`, and
`lake.exe build` completed successfully (2898 jobs). The transcription audit
passed 920/920 checks with exit code 0 (5 new scoped yields in
`scripts/ci/transcription_audit.py` and 5 registry entries).

**This document was produced mechanically by a script, not by a human reviewer.
It is a transcription/structure check only and is NOT legal approval.**

### LocalTax614TwoInclusive.lean

独立再抽出（一次資料）による照合・判定。BY-DESIGN / CONFIRMED。
Mechanical (script-generated), not human; transcription/structure check only, NOT legal approval.

- H/T/D/C/U: H（ONLY the 二年以下 INCLUSIVE ceiling on the 拘禁刑 (imprisonment for at most two years) in 地方税法 art. 614(3). The 百五十万円以下の罰金, the 違反行為の構成要件 and 他項他条項 are NOT MODELLED.）,
  T（scoped needle 照合 + transcription yield + kernel 境界5区分 + lake build）,
  D（BY-DESIGN / CONFIRMED — mechanical only）,
  C（当該条文の他の数値・算定式・他項他条項は非介入）,
  U（人間の法的レビューなし、当該期間の法的評価・他条項は未判定）。

- law `325AC0000000226` (地方税法), revision `325AC0000000226_20261101_508AC0000000002`,
  raw snapshot `data/raw/325AC0000000226_20261101_508AC0000000002.law.json`, SHA-256 pin `3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53`,
  article Num 614, paragraph 3 (本則),
  `LawBody[2]/MainProvision/MainProvision[2]/Article:614/Article#614/Paragraph#3/ParagraphSentence/Sentence#1`.

- Normative unit `NORM|94c4d1eaed4e8655cc2518b782051d53097b009e465d09d75950e696b16c6ed7` (kind CONDITION); dependency-free and `NOT_STARTED`.

- Needle 「となつたときは、その相手方としてその違反行為をした者は、二年以下の拘禁」；
  ONLY the 二年以下 INCLUSIVE ceiling on the 拘禁刑 (imprisonment for at most two years) in 地方税法 art. 614(3). The 百五十万円以下の罰金, the 違反行為の構成要件 and 他項他条項 are NOT MODELLED. The needle is verbatim inside the pinned article + paragraph
  of the raw snapshot (verbatim scoped hit). Scope verification was scoped to the
  article + paragraph of the source path, not to the whole law text.

- Boundaries: inScopeBool 0 = true (zero), inScopeBool 1 = true (small_input), inScopeBool 1 = true (threshold_below), inScopeBool 2 = true (threshold_at (inclusive)), inScopeBool 3 = false (threshold_above) — 5 distinct categories, all kernel-decided.

- Independent spec states the boundary from statutory literals only
  (single literal 2, no impl identifier); universal axiom-free bridge
  (`agree_scope`) by `rfl`. Statutory literals live only in `def specInScope` before
  the first `theorem ` marker. 「二以下」 is INCLUSIVE (threshold itself qualifies).

### LocalTax724FiveHundredThousandStrict.lean

独立再抽出（一次資料）による照合・判定。BY-DESIGN / CONFIRMED。
Mechanical (script-generated), not human; transcription/structure check only, NOT legal approval.

- H/T/D/C/U: H（ONLY the 五十万円を超える STRICT threshold on the 免れた税額 (unpaid tax amount exceeding 500,000 yen) that raises the 罰金 ceiling in 地方税法 art. 724(5). The 情状判断, the 罰金の上限 computation and 他項他条項 are NOT MODELLED.）,
  T（scoped needle 照合 + transcription yield + kernel 境界5区分 + lake build）,
  D（BY-DESIGN / CONFIRMED — mechanical only）,
  C（当該条文の他の数値・算定式・他項他条項は非介入）,
  U（人間の法的レビューなし、当該期間の法的評価・他条項は未判定）。

- law `325AC0000000226` (地方税法), revision `325AC0000000226_20261101_508AC0000000002`,
  raw snapshot `data/raw/325AC0000000226_20261101_508AC0000000002.law.json`, SHA-256 pin `3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53`,
  article Num 724, paragraph 5 (本則),
  `LawBody[2]/MainProvision/MainProvision[3]/Article:724/Article#724/Paragraph#5/ParagraphSentence/Sentence#1`.

- Normative unit `NORM|0f67383e84be3662229d09ac322080ef449093eb11284655de83424babc43504` (kind EXCEPTION); dependency-free and `NOT_STARTED`.

- Needle 「万円を超える場合には、情状により、同項の罰金の額は、同項の規定にかかわらず、五十万円を超える額でその免れた税額に」；
  ONLY the 五十万円を超える STRICT threshold on the 免れた税額 (unpaid tax amount exceeding 500,000 yen) that raises the 罰金 ceiling in 地方税法 art. 724(5). The 情状判断, the 罰金の上限 computation and 他項他条項 are NOT MODELLED. The needle is verbatim inside the pinned article + paragraph
  of the raw snapshot (verbatim scoped hit). Scope verification was scoped to the
  article + paragraph of the source path, not to the whole law text.

- Boundaries: inScopeBool 0 = false (zero), inScopeBool 1 = false (small_input), inScopeBool 499_999 = false (threshold_below), inScopeBool 500_000 = false (threshold_at (exclusive)), inScopeBool 500_001 = true (threshold_above) — 5 distinct categories, all kernel-decided.

- Independent spec states the boundary from statutory literals only
  (single literal 500_000, no impl identifier); universal axiom-free bridge
  (`agree_scope`) by `rfl`. Statutory literals live only in `def specInScope` before
  the first `theorem ` marker. 「五十万を超える」 is STRICT (threshold itself does NOT qualify).

### LocalTax701_56OneMillionStrict.lean

独立再抽出（一次資料）による照合・判定。BY-DESIGN / CONFIRMED。
Mechanical (script-generated), not human; transcription/structure check only, NOT legal approval.

- H/T/D/C/U: H（ONLY the 百万円を超える STRICT threshold on the 免れた税額 (unpaid tax amount exceeding 1,000,000 yen) that raises the 罰金 ceiling in 地方税法 art. 701_56(2). The 情状判断, the 罰金の上限 computation and 他項他条項 are NOT MODELLED.）,
  T（scoped needle 照合 + transcription yield + kernel 境界5区分 + lake build）,
  D（BY-DESIGN / CONFIRMED — mechanical only）,
  C（当該条文の他の数値・算定式・他項他条項は非介入）,
  U（人間の法的レビューなし、当該期間の法的評価・他条項は未判定）。

- law `325AC0000000226` (地方税法), revision `325AC0000000226_20261101_508AC0000000002`,
  raw snapshot `data/raw/325AC0000000226_20261101_508AC0000000002.law.json`, SHA-256 pin `3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53`,
  article Num 701_56, paragraph 2 (本則),
  `LawBody[2]/MainProvision/MainProvision[3]/Article:701_56/Article#701_56/Paragraph#2/ParagraphSentence/Sentence#1`.

- Normative unit `NORM|8cd88aa80e40e80414d8d2f95637b740ff574ad2c13a93bfc10977608ee49c6a` (kind EXCEPTION); dependency-free and `NOT_STARTED`.

- Needle 「前項の免れた税額が百万円を超える場合には、情状により、同項の罰金の額は、同項の規定にかかわらず、百万円を超える」；
  ONLY the 百万円を超える STRICT threshold on the 免れた税額 (unpaid tax amount exceeding 1,000,000 yen) that raises the 罰金 ceiling in 地方税法 art. 701_56(2). The 情状判断, the 罰金の上限 computation and 他項他条項 are NOT MODELLED. The needle is verbatim inside the pinned article + paragraph
  of the raw snapshot (verbatim scoped hit). Scope verification was scoped to the
  article + paragraph of the source path, not to the whole law text.

- Boundaries: inScopeBool 0 = false (zero), inScopeBool 1 = false (small_input), inScopeBool 999_999 = false (threshold_below), inScopeBool 1_000_000 = false (threshold_at (exclusive)), inScopeBool 1_000_001 = true (threshold_above) — 5 distinct categories, all kernel-decided.

- Independent spec states the boundary from statutory literals only
  (single literal 1_000_000, no impl identifier); universal axiom-free bridge
  (`agree_scope`) by `rfl`. Statutory literals live only in `def specInScope` before
  the first `theorem ` marker. 「百万を超える」 is STRICT (threshold itself does NOT qualify).

### LocalTax701_12ThreeMillionStrict.lean

独立再抽出（一次資料）による照合・判定。BY-DESIGN / CONFIRMED。
Mechanical (script-generated), not human; transcription/structure check only, NOT legal approval.

- H/T/D/C/U: H（ONLY the 三百万円を超える STRICT threshold on the adjusted 加算後総額税款 (amount exceeding 3,000,000 yen) that changes the 不申告加算金額 in 地方税法 art. 701_12(4). The 政令で定める computation, the 各号割合 and 他項他条項 are NOT MODELLED.）,
  T（scoped needle 照合 + transcription yield + kernel 境界5区分 + lake build）,
  D（BY-DESIGN / CONFIRMED — mechanical only）,
  C（当該条文の他の数値・算定式・他項他条項は非介入）,
  U（人間の法的レビューなし、当該期間の法的評価・他条項は未判定）。

- law `325AC0000000226` (地方税法), revision `325AC0000000226_20261101_508AC0000000002`,
  raw snapshot `data/raw/325AC0000000226_20261101_508AC0000000002.law.json`, SHA-256 pin `3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53`,
  article Num 701_12, paragraph 4 (本則),
  `LawBody[2]/MainProvision/MainProvision[3]/Article:701_12/Article#701_12/Paragraph#4/ParagraphSentence/Sentence#1`.

- Normative unit `NORM|583a6f7f99e43ec9cc6f9f6c37560b75abcf334713e1e01ba1bb54249981e858` (kind EXCEPTION); dependency-free and `NOT_STARTED`.

- Needle 「るものがあるときは、その事実に基づく税額として政令で定めるところにより計算した金額を控除した税額）が三百万円を超えるときは、同項に規定する不申告」；
  ONLY the 三百万円を超える STRICT threshold on the adjusted 加算後総額税款 (amount exceeding 3,000,000 yen) that changes the 不申告加算金額 in 地方税法 art. 701_12(4). The 政令で定める computation, the 各号割合 and 他項他条項 are NOT MODELLED. The needle is verbatim inside the pinned article + paragraph
  of the raw snapshot (verbatim scoped hit). Scope verification was scoped to the
  article + paragraph of the source path, not to the whole law text.

- Boundaries: inScopeBool 0 = false (zero), inScopeBool 1 = false (small_input), inScopeBool 2_999_999 = false (threshold_below), inScopeBool 3_000_000 = false (threshold_at (exclusive)), inScopeBool 3_000_001 = true (threshold_above) — 5 distinct categories, all kernel-decided.

- Independent spec states the boundary from statutory literals only
  (single literal 3_000_000, no impl identifier); universal axiom-free bridge
  (`agree_scope`) by `rfl`. Statutory literals live only in `def specInScope` before
  the first `theorem ` marker. 「三百万を超える」 is STRICT (threshold itself does NOT qualify).

### LocalTax72_95FiveMillionStrict.lean

独立再抽出（一次資料）による照合・判定。BY-DESIGN / CONFIRMED。
Mechanical (script-generated), not human; transcription/structure check only, NOT legal approval.

- H/T/D/C/U: H（ONLY the 五百万円を超える STRICT threshold on the 免れた税額 (unpaid tax amount exceeding 5,000,000 yen) that raises the 罰金 ceiling in 地方税法 art. 72_95(5). The 情状判断, the 罰金の上限 computation and 他項他条項 are NOT MODELLED.）,
  T（scoped needle 照合 + transcription yield + kernel 境界5区分 + lake build）,
  D（BY-DESIGN / CONFIRMED — mechanical only）,
  C（当該条文の他の数値・算定式・他項他条項は非介入）,
  U（人間の法的レビューなし、当該期間の法的評価・他条項は未判定）。

- law `325AC0000000226` (地方税法), revision `325AC0000000226_20261101_508AC0000000002`,
  raw snapshot `data/raw/325AC0000000226_20261101_508AC0000000002.law.json`, SHA-256 pin `3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53`,
  article Num 72_95, paragraph 5 (本則),
  `LawBody[2]/MainProvision/MainProvision[1]/Article:72_95/Article#72_95/Paragraph#5/ParagraphSentence/Sentence#1`.

- Normative unit `NORM|ee1a561a0b8d8bcd8d152593ee32368fef2dc6048a27c3d7d18b891ef74f923f` (kind EXCEPTION); dependency-free and `NOT_STARTED`.

- Needle 「項の罰金の額は、同項の規定にかかわらず、五百万円を超える額でその免れた税額に」；
  ONLY the 五百万円を超える STRICT threshold on the 免れた税額 (unpaid tax amount exceeding 5,000,000 yen) that raises the 罰金 ceiling in 地方税法 art. 72_95(5). The 情状判断, the 罰金の上限 computation and 他項他条項 are NOT MODELLED. The needle is verbatim inside the pinned article + paragraph
  of the raw snapshot (verbatim scoped hit). Scope verification was scoped to the
  article + paragraph of the source path, not to the whole law text.

- Boundaries: inScopeBool 0 = false (zero), inScopeBool 1 = false (small_input), inScopeBool 4_999_999 = false (threshold_below), inScopeBool 5_000_000 = false (threshold_at (exclusive)), inScopeBool 5_000_001 = true (threshold_above) — 5 distinct categories, all kernel-decided.

- Independent spec states the boundary from statutory literals only
  (single literal 5_000_000, no impl identifier); universal axiom-free bridge
  (`agree_scope`) by `rfl`. Statutory literals live only in `def specInScope` before
  the first `theorem ` marker. 「五百万を超える」 is STRICT (threshold itself does NOT qualify).

