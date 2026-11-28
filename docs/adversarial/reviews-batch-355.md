# Adversarial review — batch 355

Mechanical (not human) independent re-extraction of five dependency-free,
single-statutory-literal normative units from the pinned e-Gov snapshot of
地方税法 (law 325AC0000000226, revision 325AC0000000226_20261101_508AC0000000002).
No human legal approval is recorded here; every unit remains
`LEGAL_REVIEW_PENDING`.

The needles below were re-extracted independently from the primary sources
(一次資料) and matched verbatim against the pinned raw e-Gov JSON, scoped to the
cited article **and paragraph** of the named `source_path` — never accepted as
a number found merely somewhere in the whole law text. The queue records were
filtered with ONE mmap pass of `build/batch355_candidates.py` over
`build/task_queue.json` (880267623 bytes;
39,989
`NOT_STARTED` records; 330 narrow candidates and
520 eligible superset tasks cached under gitignored
`build/batch355_candidates.json` / `build/batch355_wide.json`). Filtering kept law id in
{325AC0000000073, 325AC0000000226}, status `NOT_STARTED`, no dependencies,
verifiable kind, empty `unhandled_conditions`, exact coverage + unique ids,
a source path traversing MainProvision only (no 附則), short scoped text
(<800 chars), a threshold marker (以上 / 以下 / 超え / 以内 / をこえ) and a
single kanji numeral >= 2. The caches were built against the CURRENT tree, so needles
already modelled by earlier batches (through batch 353) were excluded.

Candidates that FAILED the mandatory pre-validation were REPLACED, never
promoted: every 相続税法 (law 325AC0000000073) threshold candidate was rejected —
art. 38(1)/(2) and art. 52(1) 「十分の五以上」 encode a 5/10 ratio, not a
standalone statutory literal, and the remaining art. 52 hits were either
「政令で定める割合を超える」 delegation clauses with no verifiable numeral or
clauses carrying statutory literal 1. Every 地方税法 art. 448(1) hit was also
rejected: 〇・〇二 / 〇・〇五 / 〇・〇九リットル and 〇・二五 / 〇・六 / 〇・八キロワット
are 「・」 decimal fractions, so the mined `lit` is a numeral-only fragment of
a sub-one decimal threshold, not a genuine standalone literal >= 2. Also
rejected: candidates whose id or needle was already modelled through batch 353,
whose difflib ratio against a modelled needle was >= 0.85, whose short window
contained more than one distinct kanji numeral >= 2, whose unit text was absent
from the pinned article + paragraph, whose literal was a `百分のN` rate (e.g.
art. 314_2, 314_4, 321(3), 350(2)), and whose clause carried a `百分のN` rate
that poisoned the `spec numerals / rate ratio in clause` basis. The first narrow
pass surfaced 14 penalty-clause hits whose trimmed needles were literally
identical (pairwise difflib 1.0), so all of them were REPLACED by independently
re-mined, article-specific short windows (`build/batch355_mine_wide3.py`,
114 distinct near<0.85 needles over 26 articles).
Each finalised unit carries exactly one statutory literal (>= 2) in the
independent spec, attached to its threshold marker. Needles are short verbatim
substrings of their unit text; a whole-needle search finds some of these short
fragments inside comments of OTHER articles' modules. Those are different
articles and different normative ids — not the same modelled unit. A difflib
near-duplicate sweep of every final needle against all modelled needles AND
pairwise among the five picks is below 0.85 in every case (maximum pairwise
ratio 0.3364).

Each candidate was then pre-validated by importing
`scripts/ci/generate_verification_evidence.py` (module import only, `main()`
NOT run), using `checks_by_module()` (710 modules at selection,
715 after the five transcription yields were added) and `tq.build_tasks` for
地方税法 (38,410 tasks), and confirming verifiable kind,
empty `unhandled_conditions`, no UNRESOLVED unit, `clause_correspondence` True with basis
`spec numerals / rate ratio in clause`, unit text inside
`scoped_article_text(law, article, needles)`, coverage exact + unique ids, a
MainProvision-only source path, SHA-256 pin, revision match, and verbatim
law/revision/needle presence in the article + paragraph of the raw JSON. All five
units passed (`build/batch355_select.log`, `build/batch355_mine.log`,
`build/batch355_pick.log`, `build/batch355_final_prevalidation.out`,
`MANDATORY_PREVALIDATION_ALL_OK True`).
The generated Spec.lean files were re-checked so that statutory literals live
only inside `def specInScope` before the first `theorem ` marker, with an
independent formula (no implementation identifier), a universal axiom-free
bridge, a Decidable Bool mirror, and 5 distinct kernel-decided boundary
categories in every module. Units are genuine numeric thresholds, never
numeral-only matches; each has one spec literal >= 2 attached to its marker.
「以上」/「以下」/「以内」 are INCLUSIVE; 「を超える」/「超え」 are STRICT. No statutory
literal 1 is used as a threshold value in any spec (single spec literals:
3_000_000, 3_000_000, 3, 3, 1_500_000). The single-literal `百分のN` rule does not
apply to any of these units. All boundary examples are kernel-decided
(`by unfold ...; decide`, `by decide`), not asserted by prose.
`python scripts/ci/generate_umbrella.py` reported
`wrote 2775 unique imports from 2775 modules`, `--check` reported
`umbrella canonical: OK expected=2775 actual=2775 duplicates=0`, and
`lake.exe build` completed successfully (2778 jobs). The transcription audit
passed 880/880 checks with exit code 0 (5 new scoped yields in
`scripts/ci/transcription_audit.py` and 5 registry entries).

**This document was produced mechanically by a script, not by a human reviewer.
It is a transcription/structure check only and is NOT legal approval.**

### LocalTax328_11ThreeMillionStrict.lean

独立再抽出（一次資料）による照合・判定。BY-DESIGN / CONFIRMED。
Mechanical (script-generated), not human; transcription/structure check only, NOT legal approval.

- H/T/D/C/U: H（ONLY the 三百万円を超える STRICT ceiling on the 加算後累積納入税額 (unreported additional tax total for a 特別徴収義務者 exceeding 3,000,000 yen) in 地方税法 art. 328_11(4). The 不申告加算金額 computation, the 各号区分 and 他項他条項 are NOT MODELLED.）,
  T（scoped needle 照合 + transcription yield + kernel 境界5区分 + lake build）,
  D（BY-DESIGN / CONFIRMED — mechanical only）,
  C（当該条文の他の数値・算定式・他項他条項は非介入）,
  U（人間の法的レビューなし、当該期間の法的評価・他条項は未判定）。

- law `325AC0000000226` (地方税法), revision `325AC0000000226_20261101_508AC0000000002`,
  raw snapshot `data/raw/325AC0000000226_20261101_508AC0000000002.law.json`, SHA-256 pin `3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53`,
  article Num 328_11, paragraph 4 (本則),
  `LawBody[2]/MainProvision/MainProvision[2]/Article:328_11/Article#328_11/Paragraph#4/ParagraphSentence/Sentence#1`.

- Normative unit `NORM|257a0dfa3cd0f976a1d601daf618627a1024b52075ba3493ae1b3096da6841fb` (kind EXCEPTION); dependency-free and `NOT_STARTED`.

- Needle 「て政令で定めるところにより計算した金額を控除した税額）が三百万円を超えるときは、同項に規定する不申告加算金額は、」；
  ONLY the 三百万円を超える STRICT ceiling on the 加算後累積納入税額 (unreported additional tax total for a 特別徴収義務者 exceeding 3,000,000 yen) in 地方税法 art. 328_11(4). The 不申告加算金額 computation, the 各号区分 and 他項他条項 are NOT MODELLED. The needle is verbatim inside the pinned article + paragraph
  of the raw snapshot (verbatim scoped hit). Scope verification was scoped to the
  article + paragraph of the source path, not to the whole law text.

- Boundaries: inScopeBool 0 = false (zero), inScopeBool 1 = false (small_input), inScopeBool 2_999_999 = false (threshold_below), inScopeBool 3_000_000 = false (threshold_at (exclusive)), inScopeBool 3_000_001 = true (threshold_above) — 5 distinct categories, all kernel-decided.

- Independent spec states the boundary from statutory literals only
  (single literal 3_000_000, no impl identifier); universal axiom-free bridge
  (`agree_scope`) by `rfl`. Statutory literals live only in `def specInScope` before
  the first `theorem ` marker. 「三百万を超える」 is STRICT (threshold itself does NOT qualify).

### LocalTax536ThreeMillionStrict.lean

独立再抽出（一次資料）による照合・判定。BY-DESIGN / CONFIRMED。
Mechanical (script-generated), not human; transcription/structure check only, NOT legal approval.

- H/T/D/C/U: H（ONLY the 三百万円を超える STRICT ceiling on the 加算後累積納付税額 (unreported additional tax total exceeding 3,000,000 yen) in 地方税法 art. 536(4). The 不申告加算金額 computation, the 各号区分 and 他項他条項 are NOT MODELLED.）,
  T（scoped needle 照合 + transcription yield + kernel 境界5区分 + lake build）,
  D（BY-DESIGN / CONFIRMED — mechanical only）,
  C（当該条文の他の数値・算定式・他項他条項は非介入）,
  U（人間の法的レビューなし、当該期間の法的評価・他条項は未判定）。

- law `325AC0000000226` (地方税法), revision `325AC0000000226_20261101_508AC0000000002`,
  raw snapshot `data/raw/325AC0000000226_20261101_508AC0000000002.law.json`, SHA-256 pin `3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53`,
  article Num 536, paragraph 4 (本則),
  `LawBody[2]/MainProvision/MainProvision[2]/Article:536/Article#536/Paragraph#4/ParagraphSentence/Sentence#1`.

- Normative unit `NORM|a92bcf0afc7c4cef0e65f0e69b4075dfd2d7764b484221e36b070ccbd435e233` (kind EXCEPTION); dependency-free and `NOT_STARTED`.

- Needle 「累積納付税額（当該加算後累積納付税額の計算の基礎となつた事実のうちに同項各号に規定する申告、決定又は更正前の税額の計算の基礎とされていなかつたことについて当該納税者の責めに帰すべき事由がないと認められるものがあるときは、その事実に基づく税額として政令で定めるところにより計算した金額を控除した税額）が三百万円を超える」；
  ONLY the 三百万円を超える STRICT ceiling on the 加算後累積納付税額 (unreported additional tax total exceeding 3,000,000 yen) in 地方税法 art. 536(4). The 不申告加算金額 computation, the 各号区分 and 他項他条項 are NOT MODELLED. The needle is verbatim inside the pinned article + paragraph
  of the raw snapshot (verbatim scoped hit). Scope verification was scoped to the
  article + paragraph of the source path, not to the whole law text.

- Boundaries: inScopeBool 0 = false (zero), inScopeBool 1 = false (small_input), inScopeBool 2_999_999 = false (threshold_below), inScopeBool 3_000_000 = false (threshold_at (exclusive)), inScopeBool 3_000_001 = true (threshold_above) — 5 distinct categories, all kernel-decided.

- Independent spec states the boundary from statutory literals only
  (single literal 3_000_000, no impl identifier); universal axiom-free bridge
  (`agree_scope`) by `rfl`. Statutory literals live only in `def specInScope` before
  the first `theorem ` marker. 「三百万を超える」 is STRICT (threshold itself does NOT qualify).

### LocalTax374ThreeYearsInclusive.lean

独立再抽出（一次資料）による照合・判定。BY-DESIGN / CONFIRMED。
Mechanical (script-generated), not human; transcription/structure check only, NOT legal approval.

- H/T/D/C/U: H（ONLY the 三年以下 (an imprisonment term of at most three years for concealing property to evade 固定資産税 collection) INCLUSIVE ceiling in 地方税法 art. 374(1). The 財産隠蔽手段, the 罰金 amount and 他項他条項 are NOT MODELLED.）,
  T（scoped needle 照合 + transcription yield + kernel 境界5区分 + lake build）,
  D（BY-DESIGN / CONFIRMED — mechanical only）,
  C（当該条文の他の数値・算定式・他項他条項は非介入）,
  U（人間の法的レビューなし、当該期間の法的評価・他条項は未判定）。

- law `325AC0000000226` (地方税法), revision `325AC0000000226_20261101_508AC0000000002`,
  raw snapshot `data/raw/325AC0000000226_20261101_508AC0000000002.law.json`, SHA-256 pin `3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53`,
  article Num 374, paragraph 1 (本則),
  `LawBody[2]/MainProvision/MainProvision[2]/Article:374/Article#374/Paragraph#1/ParagraphSentence/Sentence#1`.

- Normative unit `NORM|9c847d661bf82f63cfc13c2be3179c49567e0cae71d60fb7765ab9211561c6e5` (kind CONDITION); dependency-free and `NOT_STARTED`.

- Needle 「若しくは市町村の不利益に処分し、その財産に係る負担を偽つて増加する行為をし、又はその現状を改変して、その財産の価額を減損し、若しくはその滞納処分に係る滞納処分費を増大させる行為をしたときは、その者は、三年以下の拘禁刑若し」；
  ONLY the 三年以下 (an imprisonment term of at most three years for concealing property to evade 固定資産税 collection) INCLUSIVE ceiling in 地方税法 art. 374(1). The 財産隠蔽手段, the 罰金 amount and 他項他条項 are NOT MODELLED. The needle is verbatim inside the pinned article + paragraph
  of the raw snapshot (verbatim scoped hit). Scope verification was scoped to the
  article + paragraph of the source path, not to the whole law text.

- Boundaries: inScopeBool 0 = true (zero), inScopeBool 1 = true (small_input), inScopeBool 2 = true (threshold_below), inScopeBool 3 = true (threshold_at (inclusive)), inScopeBool 4 = false (threshold_above) — 5 distinct categories, all kernel-decided.

- Independent spec states the boundary from statutory literals only
  (single literal 3, no impl identifier); universal axiom-free bridge
  (`agree_scope`) by `rfl`. Statutory literals live only in `def specInScope` before
  the first `theorem ` marker. 「三以下」 is INCLUSIVE (threshold itself qualifies).

### LocalTax201ThreeYearsInclusive.lean

独立再抽出（一次資料）による照合・判定。BY-DESIGN / CONFIRMED。
Mechanical (script-generated), not human; transcription/structure check only, NOT legal approval.

- H/T/D/C/U: H（ONLY the 三年以下 (an imprisonment term of at most three years for concealing property to evade 鉱区税 collection) INCLUSIVE ceiling in 地方税法 art. 201(1). The 財産隠蔽手段, the 罰金 amount and 他項他条項 are NOT MODELLED.）,
  T（scoped needle 照合 + transcription yield + kernel 境界5区分 + lake build）,
  D（BY-DESIGN / CONFIRMED — mechanical only）,
  C（当該条文の他の数値・算定式・他項他条項は非介入）,
  U（人間の法的レビューなし、当該期間の法的評価・他条項は未判定）。

- law `325AC0000000226` (地方税法), revision `325AC0000000226_20261101_508AC0000000002`,
  raw snapshot `data/raw/325AC0000000226_20261101_508AC0000000002.law.json`, SHA-256 pin `3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53`,
  article Num 201, paragraph 1 (本則),
  `LawBody[2]/MainProvision/MainProvision[1]/Article:201/Article#201/Paragraph#1/ParagraphSentence/Sentence#1`.

- Normative unit `NORM|b55dd575cc5a5a4d8d01bd7b48f717f59b8177c121327ffe462342b4e10ec140` (kind CONDITION); dependency-free and `NOT_STARTED`.

- Needle 「たときは、その者は、三年以下」；
  ONLY the 三年以下 (an imprisonment term of at most three years for concealing property to evade 鉱区税 collection) INCLUSIVE ceiling in 地方税法 art. 201(1). The 財産隠蔽手段, the 罰金 amount and 他項他条項 are NOT MODELLED. The needle is verbatim inside the pinned article + paragraph
  of the raw snapshot (verbatim scoped hit). Scope verification was scoped to the
  article + paragraph of the source path, not to the whole law text.

- Boundaries: inScopeBool 0 = true (zero), inScopeBool 1 = true (small_input), inScopeBool 2 = true (threshold_below), inScopeBool 3 = true (threshold_at (inclusive)), inScopeBool 4 = false (threshold_above) — 5 distinct categories, all kernel-decided.

- Independent spec states the boundary from statutory literals only
  (single literal 3, no impl identifier); universal axiom-free bridge
  (`agree_scope`) by `rfl`. Statutory literals live only in `def specInScope` before
  the first `theorem ` marker. 「三以下」 is INCLUSIVE (threshold itself qualifies).

### LocalTax701_19OneMillionFiveHundredThousandInclusive.lean

独立再抽出（一次資料）による照合・判定。BY-DESIGN / CONFIRMED。
Mechanical (script-generated), not human; transcription/structure check only, NOT legal approval.

- H/T/D/C/U: H（ONLY the 百五十万円以下 (a fine of at most 1,500,000 yen for an accomplice to the offence in 前二項) INCLUSIVE ceiling in 地方税法 art. 701_19(3). The 二年以下の拘禁刑, the 前二項の行為 and 他項他条項 are NOT MODELLED.）,
  T（scoped needle 照合 + transcription yield + kernel 境界5区分 + lake build）,
  D（BY-DESIGN / CONFIRMED — mechanical only）,
  C（当該条文の他の数値・算定式・他項他条項は非介入）,
  U（人間の法的レビューなし、当該期間の法的評価・他条項は未判定）。

- law `325AC0000000226` (地方税法), revision `325AC0000000226_20261101_508AC0000000002`,
  raw snapshot `data/raw/325AC0000000226_20261101_508AC0000000002.law.json`, SHA-256 pin `3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53`,
  article Num 701_19, paragraph 3 (本則),
  `LawBody[2]/MainProvision/MainProvision[3]/Article:701_19/Article#701_19/Paragraph#3/ParagraphSentence/Sentence#1`.

- Normative unit `NORM|b26858c213d939b9c4c9f39560deca0be8966126befe4c44d7707f6cbcda8681` (kind CONDITION); dependency-free and `NOT_STARTED`.

- Needle 「以下の拘禁刑若しくは百五十万円以下の罰金に処し」；
  ONLY the 百五十万円以下 (a fine of at most 1,500,000 yen for an accomplice to the offence in 前二項) INCLUSIVE ceiling in 地方税法 art. 701_19(3). The 二年以下の拘禁刑, the 前二項の行為 and 他項他条項 are NOT MODELLED. The needle is verbatim inside the pinned article + paragraph
  of the raw snapshot (verbatim scoped hit). Scope verification was scoped to the
  article + paragraph of the source path, not to the whole law text.

- Boundaries: inScopeBool 0 = true (zero), inScopeBool 1 = true (small_input), inScopeBool 1_499_999 = true (threshold_below), inScopeBool 1_500_000 = true (threshold_at (inclusive)), inScopeBool 1_500_001 = false (threshold_above) — 5 distinct categories, all kernel-decided.

- Independent spec states the boundary from statutory literals only
  (single literal 1_500_000, no impl identifier); universal axiom-free bridge
  (`agree_scope`) by `rfl`. Statutory literals live only in `def specInScope` before
  the first `theorem ` marker. 「百五十万以下」 is INCLUSIVE (threshold itself qualifies).

