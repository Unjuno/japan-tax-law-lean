# Adversarial review — batch 353

Mechanical (not human) independent re-extraction of five dependency-free,
single-statutory-literal normative units from the pinned e-Gov snapshot of
地方税法 (law 325AC0000000226, revision 325AC0000000226_20261101_508AC0000000002).
No human legal approval is recorded here; every unit remains
`LEGAL_REVIEW_PENDING`.

The needles below were re-extracted independently from the primary sources
(一次資料) and matched verbatim against the pinned raw e-Gov JSON, scoped to the
cited article **and paragraph** of the named `source_path` — never accepted as
a number found merely somewhere in the whole law text. The queue records were
filtered with ONE mmap pass of `build/batch353_candidates.py` over
`build/task_queue.json` (880267961 bytes;
40,002
`NOT_STARTED` records; 336 narrow candidates and
529 eligible superset tasks cached under gitignored
`build/batch353_candidates.json` / `build/batch353_wide.json`). Filtering kept law id in
{325AC0000000073, 325AC0000000226}, status `NOT_STARTED`, no dependencies,
verifiable kind, empty `unhandled_conditions`, exact coverage + unique ids,
a source path traversing MainProvision only (no 附則), short scoped text
(<800 chars), a threshold marker (以上 / 以下 / 超え / 以内 / をこえ) and a
single kanji numeral >= 2. The caches were built against the CURRENT tree, so needles
already modelled by earlier batches (through batch 351) were excluded.

Candidates that FAILED the mandatory pre-validation were REPLACED, never
promoted: every 相続税法 (law 325AC0000000073) candidate — art. 38/38/52
「十分の五以上」 (a 5/10 rate, not a standalone statutory literal) and art. 11
「第三節」 / art. 19_2 「第二号」 / art. 42(20) 「一年を超えない範囲内」 /
art. 48の2(2) 「十年を経過する日までに」 (numeral-only references, statutory
literal 1, or no threshold marker attached to the numeral) — was rejected;
地方税法 candidates whose id or needle was already modelled through batch 351,
whose difflib ratio against a modelled needle was >= 0.85, whose short window
contained more than one distinct kanji numeral >= 2, whose unit text was absent
from the pinned article + paragraph, whose literal was a `百分のN` rate, whose
clause carried a `百分のN` rate that poisoned the `spec numerals / rate ratio in clause`
basis, or whose numeral was a 「・」 decimal fraction (e.g. 〇・〇九リットル)
was rejected. The first narrow pass surfaced 19 penalty-clause hits whose trimmed
needles were literally identical (pairwise difflib 1.0), so all of them were
REPLACED by independently re-mined, article-specific short windows
(`build/batch353_mine_wide3.py`, 147 distinct near<0.85 needles over 26 articles).
Each finalised unit carries exactly one statutory literal (>= 2) in the
independent spec, attached to its threshold marker. Needles are short verbatim
substrings of their unit text; a whole-needle search finds some of these short
fragments inside comments of OTHER articles' modules. Those are different
articles and different normative ids — not the same modelled unit. A difflib
near-duplicate sweep of every final needle against all modelled needles AND
pairwise among the five picks is below 0.85 in every case (maximum pairwise
ratio 0.7083).

Each candidate was then pre-validated by importing
`scripts/ci/generate_verification_evidence.py` (module import only, `main()`
NOT run), using `checks_by_module()` (705 modules at selection,
710 after the five transcription yields were added) and `tq.build_tasks` for
地方税法 (38,410 tasks), and confirming verifiable kind,
empty `unhandled_conditions`, no UNRESOLVED unit, `clause_correspondence` True with basis
`spec numerals / rate ratio in clause`, unit text inside
`scoped_article_text(law, article, needles)`, coverage exact + unique ids, a
MainProvision-only source path, SHA-256 pin, revision match, and verbatim
law/revision/needle presence in the article + paragraph of the raw JSON. All five
units passed (`build/batch353_select.log`, `build/batch353_mine.log`,
`build/batch353_pick.log`, `build/batch353_final_prevalidation.out`,
`MANDATORY_PREVALIDATION_ALL_OK True`).
The generated Spec.lean files were re-checked so that statutory literals live
only inside `def specInScope` before the first `theorem ` marker, with an
independent formula (no implementation identifier), a universal axiom-free
bridge, a Decidable Bool mirror, and 5 distinct kernel-decided boundary
categories in every module. Units are genuine numeric thresholds, never
numeral-only matches; each has one spec literal >= 2 attached to its marker.
「以上」/「以下」/「以内」 are INCLUSIVE; 「を超える」/「超え」 are STRICT. No statutory
literal 1 is used as a threshold value in any spec (single spec literals:
3_000_000, 2, 3, 2_500_000, 1_500_000). The single-literal `百分のN` rule does not
apply to any of these units. All boundary examples are kernel-decided
(`by unfold ...; decide`, `by decide`), not asserted by prose.
`python scripts/ci/generate_umbrella.py` reported
`wrote 2760 unique imports from 2760 modules`, `--check` reported
`umbrella canonical: OK expected=2760 actual=2760 duplicates=0`, and
`lake.exe build` completed successfully (2763 jobs). The transcription audit
passed 875/875 checks with exit code 0 (5 new scoped yields in
`scripts/ci/transcription_audit.py` and 5 registry entries).

**This document was produced mechanically by a script, not by a human reviewer.
It is a transcription/structure check only and is NOT legal approval.**

### LocalTax278ThreeMillionStrict.lean

独立再抽出（一次資料）による照合・判定。BY-DESIGN / CONFIRMED。
Mechanical (script-generated), not human; transcription/structure check only, NOT legal approval.

- H/T/D/C/U: H（ONLY the 三百万円を超える STRICT ceiling on the 加算後累積税額 (unreported additional tax total exceeding 3,000,000 yen) in 地方税法 art. 278(4). The 不申告加算金額 computation, the 各号区分 and 他項他条項 are NOT MODELLED.）,
  T（scoped needle 照合 + transcription yield + kernel 境界5区分 + lake build）,
  D（BY-DESIGN / CONFIRMED — mechanical only）,
  C（当該条文の他の数値・算定式・他項他条項は非介入）,
  U（人間の法的レビューなし、当該期間の法的評価・他条項は未判定）。

- law `325AC0000000226` (地方税法), revision `325AC0000000226_20261101_508AC0000000002`,
  raw snapshot `data/raw/325AC0000000226_20261101_508AC0000000002.law.json`, SHA-256 pin `3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53`,
  article Num 278, paragraph 4 (本則),
  `LawBody[2]/MainProvision/MainProvision[1]/Article:278/Article#278/Paragraph#4/ParagraphSentence/Sentence#1`.

- Normative unit `NORM|741e69d052ab52c9235c5547f4e13c24f6fb2b5117586be0857c7b4f72eda601` (kind EXCEPTION); dependency-free and `NOT_STARTED`.

- Needle 「算した金額を控除した税額）が三百万円を超えるときは」；
  ONLY the 三百万円を超える STRICT ceiling on the 加算後累積税額 (unreported additional tax total exceeding 3,000,000 yen) in 地方税法 art. 278(4). The 不申告加算金額 computation, the 各号区分 and 他項他条項 are NOT MODELLED. The needle is verbatim inside the pinned article + paragraph
  of the raw snapshot (verbatim scoped hit). Scope verification was scoped to the
  article + paragraph of the source path, not to the whole law text.

- Boundaries: inScopeBool 0 = false (zero), inScopeBool 1 = false (small_input), inScopeBool 2_999_999 = false (threshold_below), inScopeBool 3_000_000 = false (threshold_at (exclusive)), inScopeBool 3_000_001 = true (threshold_above) — 5 distinct categories, all kernel-decided.

- Independent spec states the boundary from statutory literals only
  (single literal 3_000_000, no impl identifier); universal axiom-free bridge
  (`agree_scope`) by `rfl`. Statutory literals live only in `def specInScope` before
  the first `theorem ` marker. 「三百万を超える」 is STRICT (threshold itself does NOT qualify).

### LocalTax74_28TwoYearsInclusive.lean

独立再抽出（一次資料）による照合・判定。BY-DESIGN / CONFIRMED。
Mechanical (script-generated), not human; transcription/structure check only, NOT legal approval.

- H/T/D/C/U: H（ONLY the 二年以下 (an imprisonment term of at most two years for an accomplice to a たばこ税 violation) INCLUSIVE ceiling in 地方税法 art. 74_28(3). The 前二項の行為, the 第三者要件 and 他項他条項 are NOT MODELLED.）,
  T（scoped needle 照合 + transcription yield + kernel 境界5区分 + lake build）,
  D（BY-DESIGN / CONFIRMED — mechanical only）,
  C（当該条文の他の数値・算定式・他項他条項は非介入）,
  U（人間の法的レビューなし、当該期間の法的評価・他条項は未判定）。

- law `325AC0000000226` (地方税法), revision `325AC0000000226_20261101_508AC0000000002`,
  raw snapshot `data/raw/325AC0000000226_20261101_508AC0000000002.law.json`, SHA-256 pin `3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53`,
  article Num 74_28, paragraph 3 (本則),
  `LawBody[2]/MainProvision/MainProvision[1]/Article:74_28/Article#74_28/Paragraph#3/ParagraphSentence/Sentence#1`.

- Normative unit `NORM|28df8134b79ada27a12be369d836e4cde9cd3b604afa23b37a9ac78c27bacf47` (kind CONDITION); dependency-free and `NOT_STARTED`.

- Needle 「をした者は、二年以下の拘禁刑若し」；
  ONLY the 二年以下 (an imprisonment term of at most two years for an accomplice to a たばこ税 violation) INCLUSIVE ceiling in 地方税法 art. 74_28(3). The 前二項の行為, the 第三者要件 and 他項他条項 are NOT MODELLED. The needle is verbatim inside the pinned article + paragraph
  of the raw snapshot (verbatim scoped hit). Scope verification was scoped to the
  article + paragraph of the source path, not to the whole law text.

- Boundaries: inScopeBool 0 = true (zero), inScopeBool 1 = true (small_input), inScopeBool 1 = true (threshold_below), inScopeBool 2 = true (threshold_at (inclusive)), inScopeBool 3 = false (threshold_above) — 5 distinct categories, all kernel-decided.

- Independent spec states the boundary from statutory literals only
  (single literal 2, no impl identifier); universal axiom-free bridge
  (`agree_scope`) by `rfl`. Statutory literals live only in `def specInScope` before
  the first `theorem ` marker. 「二以下」 is INCLUSIVE (threshold itself qualifies).

### LocalTax73_37ThreeYearsInclusive.lean

独立再抽出（一次資料）による照合・判定。BY-DESIGN / CONFIRMED。
Mechanical (script-generated), not human; transcription/structure check only, NOT legal approval.

- H/T/D/C/U: H（ONLY the 三年以下 (an imprisonment term of at most three years for concealing property to evade 不動産取得税 collection) INCLUSIVE ceiling in 地方税法 art. 73_37(1). The 財産隠蔽手段, the 罰金 amount and 他項他条項 are NOT MODELLED.）,
  T（scoped needle 照合 + transcription yield + kernel 境界5区分 + lake build）,
  D（BY-DESIGN / CONFIRMED — mechanical only）,
  C（当該条文の他の数値・算定式・他項他条項は非介入）,
  U（人間の法的レビューなし、当該期間の法的評価・他条項は未判定）。

- law `325AC0000000226` (地方税法), revision `325AC0000000226_20261101_508AC0000000002`,
  raw snapshot `data/raw/325AC0000000226_20261101_508AC0000000002.law.json`, SHA-256 pin `3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53`,
  article Num 73_37, paragraph 1 (本則),
  `LawBody[2]/MainProvision/MainProvision[1]/Article:73_37/Article#73_37/Paragraph#1/ParagraphSentence/Sentence#1`.

- Normative unit `NORM|4ee7773a795ea9fd981c49683690e206766d6d2368f2a64e130a55413ce41e6f` (kind CONDITION); dependency-free and `NOT_STARTED`.

- Needle 「を増大させる行為をしたときは、その者は、三年以下」；
  ONLY the 三年以下 (an imprisonment term of at most three years for concealing property to evade 不動産取得税 collection) INCLUSIVE ceiling in 地方税法 art. 73_37(1). The 財産隠蔽手段, the 罰金 amount and 他項他条項 are NOT MODELLED. The needle is verbatim inside the pinned article + paragraph
  of the raw snapshot (verbatim scoped hit). Scope verification was scoped to the
  article + paragraph of the source path, not to the whole law text.

- Boundaries: inScopeBool 0 = true (zero), inScopeBool 1 = true (small_input), inScopeBool 2 = true (threshold_below), inScopeBool 3 = true (threshold_at (inclusive)), inScopeBool 4 = false (threshold_above) — 5 distinct categories, all kernel-decided.

- Independent spec states the boundary from statutory literals only
  (single literal 3, no impl identifier); universal axiom-free bridge
  (`agree_scope`) by `rfl`. Statutory literals live only in `def specInScope` before
  the first `theorem ` marker. 「三以下」 is INCLUSIVE (threshold itself qualifies).

### LocalTax169TwoMillionFiveHundredThousandInclusive.lean

独立再抽出（一次資料）による照合・判定。BY-DESIGN / CONFIRMED。
Mechanical (script-generated), not human; transcription/structure check only, NOT legal approval.

- H/T/D/C/U: H（ONLY the 二百五十万円以下 (a fine of at most 2,500,000 yen for concealing property to evade 自動車税 collection) INCLUSIVE ceiling in 地方税法 art. 169(1). The 三年以下の拘禁刑, the 財産隠蔽手段 and 他項他条項 are NOT MODELLED.）,
  T（scoped needle 照合 + transcription yield + kernel 境界5区分 + lake build）,
  D（BY-DESIGN / CONFIRMED — mechanical only）,
  C（当該条文の他の数値・算定式・他項他条項は非介入）,
  U（人間の法的レビューなし、当該期間の法的評価・他条項は未判定）。

- law `325AC0000000226` (地方税法), revision `325AC0000000226_20261101_508AC0000000002`,
  raw snapshot `data/raw/325AC0000000226_20261101_508AC0000000002.law.json`, SHA-256 pin `3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53`,
  article Num 169, paragraph 1 (本則),
  `LawBody[2]/MainProvision/MainProvision[1]/Article:169/Article#169/Paragraph#1/ParagraphSentence/Sentence#1`.

- Normative unit `NORM|8b5845f132183041327186cd6d3105be287b6cfeb91b8e3eabbf77c6a5d12f21` (kind CONDITION); dependency-free and `NOT_STARTED`.

- Needle 「禁刑若しくは二百五十万円以下の罰金に処し、又はこ」；
  ONLY the 二百五十万円以下 (a fine of at most 2,500,000 yen for concealing property to evade 自動車税 collection) INCLUSIVE ceiling in 地方税法 art. 169(1). The 三年以下の拘禁刑, the 財産隠蔽手段 and 他項他条項 are NOT MODELLED. The needle is verbatim inside the pinned article + paragraph
  of the raw snapshot (verbatim scoped hit). Scope verification was scoped to the
  article + paragraph of the source path, not to the whole law text.

- Boundaries: inScopeBool 0 = true (zero), inScopeBool 1 = true (small_input), inScopeBool 2_499_999 = true (threshold_below), inScopeBool 2_500_000 = true (threshold_at (inclusive)), inScopeBool 2_500_001 = false (threshold_above) — 5 distinct categories, all kernel-decided.

- Independent spec states the boundary from statutory literals only
  (single literal 2_500_000, no impl identifier); universal axiom-free bridge
  (`agree_scope`) by `rfl`. Statutory literals live only in `def specInScope` before
  the first `theorem ` marker. 「二百五十万以下」 is INCLUSIVE (threshold itself qualifies).

### LocalTax286OneMillionFiveHundredThousandInclusive.lean

独立再抽出（一次資料）による照合・判定。BY-DESIGN / CONFIRMED。
Mechanical (script-generated), not human; transcription/structure check only, NOT legal approval.

- H/T/D/C/U: H（ONLY the 百五十万円以下 (a fine of at most 1,500,000 yen for an accomplice to a 法定外普通税 violation) INCLUSIVE ceiling in 地方税法 art. 286(3). The 二年以下の拘禁刑, the 前二項の行為 and 他項他条項 are NOT MODELLED.）,
  T（scoped needle 照合 + transcription yield + kernel 境界5区分 + lake build）,
  D（BY-DESIGN / CONFIRMED — mechanical only）,
  C（当該条文の他の数値・算定式・他項他条項は非介入）,
  U（人間の法的レビューなし、当該期間の法的評価・他条項は未判定）。

- law `325AC0000000226` (地方税法), revision `325AC0000000226_20261101_508AC0000000002`,
  raw snapshot `data/raw/325AC0000000226_20261101_508AC0000000002.law.json`, SHA-256 pin `3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53`,
  article Num 286, paragraph 3 (本則),
  `LawBody[2]/MainProvision/MainProvision[1]/Article:286/Article#286/Paragraph#3/ParagraphSentence/Sentence#1`.

- Normative unit `NORM|86cd95b5e8dd74d9c32614e7b4c980ef37d33c520dbb04fe5a502e7bc5484ebd` (kind CONDITION); dependency-free and `NOT_STARTED`.

- Needle 「百五十万円以下の罰金に処し、又はこれを併科する。」；
  ONLY the 百五十万円以下 (a fine of at most 1,500,000 yen for an accomplice to a 法定外普通税 violation) INCLUSIVE ceiling in 地方税法 art. 286(3). The 二年以下の拘禁刑, the 前二項の行為 and 他項他条項 are NOT MODELLED. The needle is verbatim inside the pinned article + paragraph
  of the raw snapshot (verbatim scoped hit). Scope verification was scoped to the
  article + paragraph of the source path, not to the whole law text.

- Boundaries: inScopeBool 0 = true (zero), inScopeBool 1 = true (small_input), inScopeBool 1_499_999 = true (threshold_below), inScopeBool 1_500_000 = true (threshold_at (inclusive)), inScopeBool 1_500_001 = false (threshold_above) — 5 distinct categories, all kernel-decided.

- Independent spec states the boundary from statutory literals only
  (single literal 1_500_000, no impl identifier); universal axiom-free bridge
  (`agree_scope`) by `rfl`. Statutory literals live only in `def specInScope` before
  the first `theorem ` marker. 「百五十万以下」 is INCLUSIVE (threshold itself qualifies).

