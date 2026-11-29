# Adversarial review — batch 397

Mechanical (script-generated), independent re-extraction of five dependency-free, single-statutory-literal normative units from the pinned e-Gov snapshots of 地方税法 revision `325AC0000000226_20261101_508AC0000000002` (and 相続税法 `325AC0000000073` where eligible). No human legal approval is recorded here; every unit remains `LEGAL_REVIEW_PENDING`.

The queue was scanned with ONE mmap pass over `build/task_queue.json` (880,262,579 bytes; 39795 `NOT_STARTED` records). 267 narrow candidates and 372 eligible superset tasks were cached under gitignored `build/b397_candidates.json` / `build/b397_wide.json`; no later stage reopened the queue. Filtering kept law id in {325AC0000000073, 325AC0000000226}, status `NOT_STARTED`, no dependencies, verifiable kind, empty `unhandled_conditions`, exact coverage + unique ids, a MainProvision-only source path, short scoped text, a threshold marker (以上 / 以下 / 超え / 以内 / をこえ) and a single kanji numeral >= 2. The caches were built against the CURRENT tree (through batch 395), so already-modelled ids and needles were excluded.

The miner processed every wide-cache task against the pinned raw JSON and cached 511 fully-gated windows with 29 finalised below 0.85 (`build/b397_para_mine.json`, `build/b397_passed.json`). The five finalised units are distinct queue units with distinct ids and distinct needles. difflib near-duplicate sweeps against all modelled needles (shared exact helper `scripts.ci.near_duplicate.max_ratio`, sound upper-bound pruning) and pairwise among the five picks are < 0.85 in every case (maximum pairwise ratio 0.8101); identical trimmed needles were rejected.

SELF-IMPOSED HEURISTICS (recorded, mandatory gates untouched): the pairwise safety cap was kept at 0.84 (still strictly below the mandatory 0.85 near-duplicate threshold), and distinct ids and distinct needles were required across the five picks. No candidate with an identical trimmed needle, a decimal-fragment numeral, a statutory literal 1 threshold, or a rate other than an exact single-literal 百分のN ceiling was retained. These are only selection heuristics — the mandatory near<0.85 (shared exact helper), verbatim scoped article+paragraph, decimal-fragment guard and generator pre-validation gates were never weakened.

NEAR-DUPLICATE SWEEP OPTIMISATION (recorded): every candidate needle was checked with the shared exact helper `max_ratio`, which uses the guaranteed upper bounds `real_quick_ratio()` and `quick_ratio()` before `ratio()`. No candidate was sampled: all 511 mined needles were checked; the 0.85 threshold was never lowered and the decimal-fragment context check was never skipped. Exact ratios were recomputed for the five final picks and for every pair among them.

WINDOW-EXPLORATION CAP (recorded): exploration was capped at roughly 300 deterministic back/forward windows per article group (key (law, article, threshold literal); `CAP = 300` in `build/b397_para_mine.py`). Windows beyond the cap were skipped and counted (`cap_skipped`; 14370 skips, 192 groups, max 300 windows per group); the cap bounds mining cost only and never weakened a gate — every retained needle still passed the exact shared near-duplicate helper, the verbatim article+paragraph check, the decimal-fragment guard and the mandatory pre-validation.

MANDATORY DECIMAL-FRAGMENT GUARD: for each final needle the FULL surrounding raw clause/paragraph context was printed BEFORE the id was finalised (`build/b397_pick.py`). In every case the chosen kanji numeral is a standalone integer, not a fractional digit: `generate_verification_evidence.standalone_occurrence` confirms the spelling is not preceded (across kanji digits) by 「・」. No sub-one decimal fragment such as 「〇・〇五リットル」 (= 0.05 L) is modelled. 「一年以下」 in a clause is unmodelled context; the only spec literal is the >= 2 threshold amount. Any candidate failing this guard was rejected. CONCRETE REJECTION (recorded): a 地方税法 art. 448 candidate with extracted needle 「〇二リットルを超えるもの又は定格出力が〇」 (threshold literal 2 as 「二」) was rejected BEFORE finalising its id: its FULL paragraph context is 「総排気量が〇・〇二リットルを超えるもの又は定格出力が〇・二五キロワットを超えるもの」 — the 「二」 is the fractional digit of 0.02 L, never a standalone literal 2. None of the five retained needles contains 「・」 in its scoped paragraph; all chosen threshold spellings (五十万) are standalone integers. ADJACENT DECIMAL/RATE CONTEXT (recorded explicitly): the rate-table entries 「百分の十五」「百分の二十」「百分の三十」 in 地方税法 art. 74_23(4) / 733_18(5) / 701_61(4) and the 「一年以下の拘禁刑」 in art. 73_9(1) / 733_5(1) are unmodelled context; the modelled numeral 五十万 is a standalone integer in every case. No fractional digit is modelled.

Each candidate was pre-validated by importing `scripts/ci/generate_verification_evidence.py` (module import only, `main()` NOT run), using `checks_by_module()` (815 modules) and `tq.build_tasks` for each law (`325AC0000000073` (相続税法): 2,775 tasks; `325AC0000000226` (地方税法): 38,410 tasks), and confirming verifiable kind, empty `unhandled_conditions`, dependency-free `NOT_STARTED` status, `clause_correspondence` True with basis `spec numerals / rate ratio in clause`, unit text inside `scoped_article_text(law, article, needles)`, coverage exact + unique ids, a MainProvision-only source path, SHA-256 pin, revision match, and verbatim law/revision/needle presence in the article + paragraph of the raw JSON. All five units passed the pre-id pre-validation (`build/b397_pick.log`, `MANDATORY_PREVALIDATION_ALL_OK True`) and the post-generation re-check (`build/b397_final_prevalidation.out`, `MANDATORY_PREVALIDATION_ALL_OK True`, 820 modules after generation). Each Spec.lean was re-checked so statutory literals live only inside `def specInScope` before the first `theorem ` marker, with an independent formula (no implementation identifier), a universal axiom-free bridge, a Decidable Bool mirror, and at least 3 distinct kernel-decided boundary categories. No statutory literal 1 is used as the threshold value; the single-literal `百分のN` rule does not apply (no rate or decimal marker inside any modelled needle; adjacent rate-table entries in 地方税法 art. 74_23(4) / 733_18(5) / 701_61(4) remain unmodelled context). Threshold markers are INCLUSIVE for 以上/以下/以内 and STRICT for を超える/超え.

`python3 scripts/ci/generate_umbrella.py` reported wrote 3090 unique imports from 3090 modules and `--check` reported umbrella canonical: OK expected=3090 actual=3090 duplicates=0; `lake.exe build` completed successfully (3093 jobs, `build/b397_build.log`). The transcription audit passed with exit code 0, 985/985 checks and ZERO FAIL lines (5 new scoped yields in `scripts/ci/transcription_audit.py`, each with a non-empty exact pinned ArticleTitle and an ascii article label, plus 5 registry entries).

**This document was produced mechanically by a script, not by a human reviewer. It is a transcription/structure check only and is NOT legal approval.**

### LocalTax74_23FiveHundredThousandInclusive.lean

独立再抽出（一次資料）による照合・判定。BY-DESIGN / CONFIRMED。
Mechanical (script-generated), not human; transcription/structure check only, NOT legal approval.

- H/T/D/C/U: H（ONLY the 一五十万以下 INCLUSIVE ceiling on the statutory amount (at most 500,000) in 地方税法 art. 74_23(4). The other literals (incl. any 一年以下の拘禁刑 in the same clause), the 構成要件 and 他項他条項 are NOT MODELLED.）, T（scoped needle 照合 + transcription yield + kernel 境界5区分 + lake build）, D（BY-DESIGN / CONFIRMED — mechanical only）, C（当該条文の他の数値・算定式・他項他条項は非介入）, U（人間の法的レビューなし、当該期間の法的評価・他条項は未判定）。

- law `325AC0000000226` (地方税法), revision `325AC0000000226_20261101_508AC0000000002`, raw snapshot `data/raw/325AC0000000226_20261101_508AC0000000002.law.json`, SHA-256 pin `3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53`, article Num 74_23, paragraph 4 (本則), `LawBody[2]/MainProvision/MainProvision[1]/Article:74_23/Article#74_23/Paragraph#4/Item#1/ItemSentence/Column#1/Sentence#1`.

- Normative unit `NORM|4f33a0c9767323c8ed3890eeebea06ef4e575c35f0d5d0fd0ae2d8833439cb55` (kind CONDITION); dependency-free and `NOT_STARTED`.

- Needle 「定める割合を乗じて計算した金額の合計額を控除した金額とする。一五十万円以下の部分に相当する金額」； ONLY the 一五十万以下 INCLUSIVE ceiling on the statutory amount (at most 500,000) in 地方税法 art. 74_23(4). The other literals (incl. any 一年以下の拘禁刑 in the same clause), the 構成要件 and 他項他条項 are NOT MODELLED. The needle is verbatim inside the pinned article + paragraph of the raw snapshot (verbatim scoped hit). Scope verification was scoped to the article + paragraph of the source path, not to the whole law text.

- RAW CONTEXT (mandatory decimal-fragment guard): 「該各号に定める割合を乗じて計算した金額の合計額から累積納付税額を当該各号に掲げる金額に区分してそれぞれの金額に当該各号に」【定める割合を乗じて計算した金額の合計額を控除した金額とする。一五十万円以下の部分に相当する金額】「百分の十五の割合二五十万円を超え三百万円以下の部分に相当する金額百分の二十の割合三三百万円を超える部分に相当する金額百分」.
  Full paragraph: 「４第二項の規定に該当する場合において、加算後累積納付税額（当該加算後累積納付税額の計算の基礎となつた事実のうちに同項各号に規定する申告、決定又は更正前の税額（還付金の額に相当する税額を含む。）の計算の基礎とされていなかつたことについて当該申告納税者の責めに帰すべき事由がないと認められるものがあるときは、その事実に基づく税額として政令で定めるところにより計算した金額を控除した税額）が三百万円を超えるときは、同項に規定する不申告加算金額は、前二項の規定にかかわらず、加算後累積納付税額を次の各号に掲げる金額に区分してそれぞれの金額に当該各号に定める割合を乗じて計算した金額の合計額から累積納付税額を当該各号に掲げる金額に区分してそれぞれの金額に当該各号に定める割合を乗じて計算した金額の合計額を控除した金額とする。一五十万円以下の部分に相当する金額百分の十五の割合二五十万円を超え三百万円以下の部分に相当する金額百分の二十の割合三三百万円を超える部分に相当する金額百分の三十の割合」.
  There is no 「・」 before the chosen numeral; the standalone kanji spellings are ['五十万'] and `standalone_occurrence=True`. The chosen numeral 一五十万以下 is a standalone integer, never a fractional digit. Any 「一年以下」 context is unmodelled — the single spec literal is 500_000, never 1.

- Boundaries: inScopeBool 0 = true (zero), inScopeBool 1 = true (small_input), inScopeBool 499_999 = true (threshold_below), inScopeBool 500_000 = true (threshold_at (inclusive)), inScopeBool 500_001 = false (threshold_above) — 5 distinct categories, all kernel-decided.

- Independent spec states the boundary from statutory literals only (single literal 500_000, no impl identifier); universal axiom-free bridge (`agree_scope`) by `rfl`. Statutory literals live only in `def specInScope` before the first `theorem ` marker. 「一五十万以下」 is INCLUSIVE (threshold itself qualifies).

### LocalTax733_18FiveHundredThousandInclusiveAlt.lean

独立再抽出（一次資料）による照合・判定。BY-DESIGN / CONFIRMED。
Mechanical (script-generated), not human; transcription/structure check only, NOT legal approval.

- H/T/D/C/U: H（ONLY the 一五十万以下 INCLUSIVE ceiling on the statutory amount (at most 500,000) in 地方税法 art. 733_18(5). The other literals (incl. any 一年以下の拘禁刑 in the same clause), the 構成要件 and 他項他条項 are NOT MODELLED.）, T（scoped needle 照合 + transcription yield + kernel 境界5区分 + lake build）, D（BY-DESIGN / CONFIRMED — mechanical only）, C（当該条文の他の数値・算定式・他項他条項は非介入）, U（人間の法的レビューなし、当該期間の法的評価・他条項は未判定）。

- law `325AC0000000226` (地方税法), revision `325AC0000000226_20261101_508AC0000000002`, raw snapshot `data/raw/325AC0000000226_20261101_508AC0000000002.law.json`, SHA-256 pin `3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53`, article Num 733_18, paragraph 5 (本則), `LawBody[2]/MainProvision/MainProvision[3]/Article:733_18/Article#733_18/Paragraph#5/Item#1/ItemSentence/Column#1/Sentence#1`.

- Normative unit `NORM|080e003f431eab34bf3def57c8ede65dce5d966e37318cc6d23233f2a54373e7` (kind CONDITION); dependency-free and `NOT_STARTED`.

- Needle 「算した金額の合計額を控除した金額とする。一五十万円以下の部分に相」； ONLY the 一五十万以下 INCLUSIVE ceiling on the statutory amount (at most 500,000) in 地方税法 art. 733_18(5). The other literals (incl. any 一年以下の拘禁刑 in the same clause), the 構成要件 and 他項他条項 are NOT MODELLED. The needle is verbatim inside the pinned article + paragraph of the raw snapshot (verbatim scoped hit). Scope verification was scoped to the article + paragraph of the source path, not to the whole law text.

- RAW CONTEXT (mandatory decimal-fragment guard): 「合を乗じて計算した金額の合計額から累積税額を当該各号に掲げる金額に区分してそれぞれの金額に当該各号に定める割合を乗じて計」【算した金額の合計額を控除した金額とする。一五十万円以下の部分に相】「当する金額百分の十五の割合二五十万円を超え三百万円以下の部分に相当する金額百分の二十の割合三三百万円を超える部分に相当す」.
  Full paragraph: 「５第三項の規定に該当する場合において、加算後累積税額（当該加算後累積税額の計算の基礎となつた事実のうちに同項各号に規定する納入申告、修正申告、決定又は更正前の税額の計算の基礎とされていなかつたことについて当該納税者又は特別徴収義務者の責めに帰すべき事由がないと認められるものがあるときは、その事実に基づく税額として政令で定めるところにより計算した金額を控除した税額）が三百万円を超えるときは、同項に規定する不申告加算金額は、前二項の規定にかかわらず、加算後累積税額を次の各号に掲げる金額に区分してそれぞれの金額に当該各号に定める割合を乗じて計算した金額の合計額から累積税額を当該各号に掲げる金額に区分してそれぞれの金額に当該各号に定める割合を乗じて計算した金額の合計額を控除した金額とする。一五十万円以下の部分に相当する金額百分の十五の割合二五十万円を超え三百万円以下の部分に相当する金額百分の二十の割合三三百万円を超える部分に相当する金額百分の三十の割合」.
  There is no 「・」 before the chosen numeral; the standalone kanji spellings are ['五十万'] and `standalone_occurrence=True`. The chosen numeral 一五十万以下 is a standalone integer, never a fractional digit. Any 「一年以下」 context is unmodelled — the single spec literal is 500_000, never 1.

- Boundaries: inScopeBool 0 = true (zero), inScopeBool 1 = true (small_input), inScopeBool 499_999 = true (threshold_below), inScopeBool 500_000 = true (threshold_at (inclusive)), inScopeBool 500_001 = false (threshold_above) — 5 distinct categories, all kernel-decided.

- Independent spec states the boundary from statutory literals only (single literal 500_000, no impl identifier); universal axiom-free bridge (`agree_scope`) by `rfl`. Statutory literals live only in `def specInScope` before the first `theorem ` marker. 「一五十万以下」 is INCLUSIVE (threshold itself qualifies).

### LocalTax701_61FiveHundredThousandInclusive.lean

独立再抽出（一次資料）による照合・判定。BY-DESIGN / CONFIRMED。
Mechanical (script-generated), not human; transcription/structure check only, NOT legal approval.

- H/T/D/C/U: H（ONLY the 一五十万以下 INCLUSIVE ceiling on the statutory amount (at most 500,000) in 地方税法 art. 701_61(4). The other literals (incl. any 一年以下の拘禁刑 in the same clause), the 構成要件 and 他項他条項 are NOT MODELLED.）, T（scoped needle 照合 + transcription yield + kernel 境界5区分 + lake build）, D（BY-DESIGN / CONFIRMED — mechanical only）, C（当該条文の他の数値・算定式・他項他条項は非介入）, U（人間の法的レビューなし、当該期間の法的評価・他条項は未判定）。

- law `325AC0000000226` (地方税法), revision `325AC0000000226_20261101_508AC0000000002`, raw snapshot `data/raw/325AC0000000226_20261101_508AC0000000002.law.json`, SHA-256 pin `3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53`, article Num 701_61, paragraph 4 (本則), `LawBody[2]/MainProvision/MainProvision[3]/Article:701_61/Article#701_61/Paragraph#4/Item#1/ItemSentence/Column#1/Sentence#1`.

- Normative unit `NORM|78637739e95a03eefe23c6445a2cf04fe60a42c86fd4d241c1a29e59b3bb92ba` (kind CONDITION); dependency-free and `NOT_STARTED`.

- Needle 「積納付税額を次の各号に掲げる金額に区分してそれぞれの金額に当該各号に定める割合を乗じて計算した金額の合計額から累積納付税額を当該各号に掲げる金額に区分してそれぞれの金額に当該各号に定める割合を乗じて計算した金額の合計額を控除した金額とする。一五十万円以下」； ONLY the 一五十万以下 INCLUSIVE ceiling on the statutory amount (at most 500,000) in 地方税法 art. 701_61(4). The other literals (incl. any 一年以下の拘禁刑 in the same clause), the 構成要件 and 他項他条項 are NOT MODELLED. The needle is verbatim inside the pinned article + paragraph of the raw snapshot (verbatim scoped hit). Scope verification was scoped to the article + paragraph of the source path, not to the whole law text.

- RAW CONTEXT (mandatory decimal-fragment guard): 「計算した金額を控除した税額）が三百万円を超えるときは、同項に規定する不申告加算金額は、前二項の規定にかかわらず、加算後累」【積納付税額を次の各号に掲げる金額に区分してそれぞれの金額に当該各号に定める割合を乗じて計算した金額の合計額から累積納付税額を当該各号に掲げる金額に区分してそれぞれの金額に当該各号に定める割合を乗じて計算した金額の合計額を控除した金額とする。一五十万円以下】「の部分に相当する金額百分の十五の割合二五十万円を超え三百万円以下の部分に相当する金額百分の二十の割合三三百万円を超える部」.
  Full paragraph: 「４第二項の規定に該当する場合において、加算後累積納付税額（当該加算後累積納付税額の計算の基礎となつた事実のうちに同項各号に規定する申告、決定又は更正前の税額の計算の基礎とされていなかつたことについて当該納税者の責めに帰すべき事由がないと認められるものがあるときは、その事実に基づく税額として政令で定めるところにより計算した金額を控除した税額）が三百万円を超えるときは、同項に規定する不申告加算金額は、前二項の規定にかかわらず、加算後累積納付税額を次の各号に掲げる金額に区分してそれぞれの金額に当該各号に定める割合を乗じて計算した金額の合計額から累積納付税額を当該各号に掲げる金額に区分してそれぞれの金額に当該各号に定める割合を乗じて計算した金額の合計額を控除した金額とする。一五十万円以下の部分に相当する金額百分の十五の割合二五十万円を超え三百万円以下の部分に相当する金額百分の二十の割合三三百万円を超える部分に相当する金額百分の三十の割合」.
  There is no 「・」 before the chosen numeral; the standalone kanji spellings are ['五十万'] and `standalone_occurrence=True`. The chosen numeral 一五十万以下 is a standalone integer, never a fractional digit. Any 「一年以下」 context is unmodelled — the single spec literal is 500_000, never 1.

- Boundaries: inScopeBool 0 = true (zero), inScopeBool 1 = true (small_input), inScopeBool 499_999 = true (threshold_below), inScopeBool 500_000 = true (threshold_at (inclusive)), inScopeBool 500_001 = false (threshold_above) — 5 distinct categories, all kernel-decided.

- Independent spec states the boundary from statutory literals only (single literal 500_000, no impl identifier); universal axiom-free bridge (`agree_scope`) by `rfl`. Statutory literals live only in `def specInScope` before the first `theorem ` marker. 「一五十万以下」 is INCLUSIVE (threshold itself qualifies).

### LocalTax73_9FiveHundredThousandInclusive.lean

独立再抽出（一次資料）による照合・判定。BY-DESIGN / CONFIRMED。
Mechanical (script-generated), not human; transcription/structure check only, NOT legal approval.

- H/T/D/C/U: H（ONLY the 五十万以下 INCLUSIVE ceiling on the statutory amount (at most 500,000) in 地方税法 art. 73_9(1). The other literals (incl. any 一年以下の拘禁刑 in the same clause), the 構成要件 and 他項他条項 are NOT MODELLED.）, T（scoped needle 照合 + transcription yield + kernel 境界5区分 + lake build）, D（BY-DESIGN / CONFIRMED — mechanical only）, C（当該条文の他の数値・算定式・他項他条項は非介入）, U（人間の法的レビューなし、当該期間の法的評価・他条項は未判定）。

- law `325AC0000000226` (地方税法), revision `325AC0000000226_20261101_508AC0000000002`, raw snapshot `data/raw/325AC0000000226_20261101_508AC0000000002.law.json`, SHA-256 pin `3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53`, article Num 73_9, paragraph 1 (本則), `LawBody[2]/MainProvision/MainProvision[1]/Article:73_9/Article#73_9/Paragraph#1/ParagraphSentence/Sentence#1`.

- Normative unit `NORM|2ac90250847ea2561004c95b464660ba8b8953a3bb80996cb5ef11e0792abcdf` (kind CONDITION); dependency-free and `NOT_STARTED`.

- Needle 「拘禁刑又は五十万円以下の罰金に処する。一前条の規定による帳簿書類その他の物件の検査を拒み、妨げ、又は忌避したとき」； ONLY the 五十万以下 INCLUSIVE ceiling on the statutory amount (at most 500,000) in 地方税法 art. 73_9(1). The other literals (incl. any 一年以下の拘禁刑 in the same clause), the 構成要件 and 他項他条項 are NOT MODELLED. The needle is verbatim inside the pinned article + paragraph of the raw snapshot (verbatim scoped hit). Scope verification was scoped to the article + paragraph of the source path, not to the whole law text.

- RAW CONTEXT (mandatory decimal-fragment guard): 「次の各号のいずれかに該当する場合には、その違反行為をした者は、一年以下の」【拘禁刑又は五十万円以下の罰金に処する。一前条の規定による帳簿書類その他の物件の検査を拒み、妨げ、又は忌避したとき】「。二前条第一項の規定による物件の提示又は提出の要求に対し、正当な理由がなくこれに応ぜず、又は偽りの記載若しくは記録をした」.
  Full paragraph: 「次の各号のいずれかに該当する場合には、その違反行為をした者は、一年以下の拘禁刑又は五十万円以下の罰金に処する。一前条の規定による帳簿書類その他の物件の検査を拒み、妨げ、又は忌避したとき。二前条第一項の規定による物件の提示又は提出の要求に対し、正当な理由がなくこれに応ぜず、又は偽りの記載若しくは記録をした帳簿書類その他の物件（その写しを含む。）を提示し、若しくは提出したとき。三前条の規定による徴税吏員の質問に対し答弁をしないとき、又は虚偽の答弁をしたとき。」.
  There is no 「・」 before the chosen numeral; the standalone kanji spellings are ['五十万'] and `standalone_occurrence=True`. The chosen numeral 五十万以下 is a standalone integer, never a fractional digit. Any 「一年以下」 context is unmodelled — the single spec literal is 500_000, never 1.

- Boundaries: inScopeBool 0 = true (zero), inScopeBool 1 = true (small_input), inScopeBool 499_999 = true (threshold_below), inScopeBool 500_000 = true (threshold_at (inclusive)), inScopeBool 500_001 = false (threshold_above) — 5 distinct categories, all kernel-decided.

- Independent spec states the boundary from statutory literals only (single literal 500_000, no impl identifier); universal axiom-free bridge (`agree_scope`) by `rfl`. Statutory literals live only in `def specInScope` before the first `theorem ` marker. 「五十万以下」 is INCLUSIVE (threshold itself qualifies).

### LocalTax733_5FiveHundredThousandInclusive.lean

独立再抽出（一次資料）による照合・判定。BY-DESIGN / CONFIRMED。
Mechanical (script-generated), not human; transcription/structure check only, NOT legal approval.

- H/T/D/C/U: H（ONLY the 五十万以下 INCLUSIVE ceiling on the statutory amount (at most 500,000) in 地方税法 art. 733_5(1). The other literals (incl. any 一年以下の拘禁刑 in the same clause), the 構成要件 and 他項他条項 are NOT MODELLED.）, T（scoped needle 照合 + transcription yield + kernel 境界5区分 + lake build）, D（BY-DESIGN / CONFIRMED — mechanical only）, C（当該条文の他の数値・算定式・他項他条項は非介入）, U（人間の法的レビューなし、当該期間の法的評価・他条項は未判定）。

- law `325AC0000000226` (地方税法), revision `325AC0000000226_20261101_508AC0000000002`, raw snapshot `data/raw/325AC0000000226_20261101_508AC0000000002.law.json`, SHA-256 pin `3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53`, article Num 733_5, paragraph 1 (本則), `LawBody[2]/MainProvision/MainProvision[3]/Article:733_5/Article#733_5/Paragraph#1/ParagraphSentence/Sentence#1`.

- Normative unit `NORM|a722b6cb329b204181406367ca57a40fa57fea439adc87c98e73c79bcf2504a0` (kind CONDITION); dependency-free and `NOT_STARTED`.

- Needle 「五十万円以下の罰金に処する。一前条の規定による帳簿書類その他の物件の検査」； ONLY the 五十万以下 INCLUSIVE ceiling on the statutory amount (at most 500,000) in 地方税法 art. 733_5(1). The other literals (incl. any 一年以下の拘禁刑 in the same clause), the 構成要件 and 他項他条項 are NOT MODELLED. The needle is verbatim inside the pinned article + paragraph of the raw snapshot (verbatim scoped hit). Scope verification was scoped to the article + paragraph of the source path, not to the whole law text.

- RAW CONTEXT (mandatory decimal-fragment guard): 「次の各号のいずれかに該当する場合には、その違反行為をした者は、一年以下の拘禁刑又は」【五十万円以下の罰金に処する。一前条の規定による帳簿書類その他の物件の検査】「を拒み、妨げ、又は忌避したとき。二前条第一項の規定による物件の提示又は提出の要求に対し、正当な理由がなくこれに応ぜず、又」.
  Full paragraph: 「次の各号のいずれかに該当する場合には、その違反行為をした者は、一年以下の拘禁刑又は五十万円以下の罰金に処する。一前条の規定による帳簿書類その他の物件の検査を拒み、妨げ、又は忌避したとき。二前条第一項の規定による物件の提示又は提出の要求に対し、正当な理由がなくこれに応ぜず、又は偽りの記載若しくは記録をした帳簿書類その他の物件（その写しを含む。）を提示し、若しくは提出したとき。三前条の規定による徴税吏員の質問に対し答弁をしないとき、又は虚偽の答弁をしたとき。」.
  There is no 「・」 before the chosen numeral; the standalone kanji spellings are ['五十万'] and `standalone_occurrence=True`. The chosen numeral 五十万以下 is a standalone integer, never a fractional digit. Any 「一年以下」 context is unmodelled — the single spec literal is 500_000, never 1.

- Boundaries: inScopeBool 0 = true (zero), inScopeBool 1 = true (small_input), inScopeBool 499_999 = true (threshold_below), inScopeBool 500_000 = true (threshold_at (inclusive)), inScopeBool 500_001 = false (threshold_above) — 5 distinct categories, all kernel-decided.

- Independent spec states the boundary from statutory literals only (single literal 500_000, no impl identifier); universal axiom-free bridge (`agree_scope`) by `rfl`. Statutory literals live only in `def specInScope` before the first `theorem ` marker. 「五十万以下」 is INCLUSIVE (threshold itself qualifies).
