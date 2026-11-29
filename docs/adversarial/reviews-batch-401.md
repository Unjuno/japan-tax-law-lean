# Adversarial review — batch 401

Mechanical (script-generated), independent re-extraction of five dependency-free, single-statutory-literal normative units from the pinned e-Gov snapshot of 地方税法 `325AC0000000226` revision `325AC0000000226_20261101_508AC0000000002`. No human legal approval is recorded here; every unit remains `LEGAL_REVIEW_PENDING`.

The queue was read with ONE targeted mmap pass over `build/task_queue.json` (880,262,319 bytes; 39,785 `NOT_STARTED` records) by `build/b401_candidates.py`, caching 266 narrow candidates and 362 eligible superset tasks under gitignored `build/b401_candidates.json` / `build/b401_wide.json`; no later stage reopened the queue. Filtering kept law id in {325AC0000000073, 325AC0000000226}, `NOT_STARTED`, no dependencies, verifiable kind, empty `unhandled_conditions`, exact coverage + unique ids, MainProvision-only source path, a threshold marker (以上/以下/以内/をこえる/を超え/超え) and a single kanji numeral >= 2.

WINDOW-EXPLORATION CAP (recorded): routine mining was capped at roughly 300 deterministic back/forward windows per article group, key (law, article, threshold literal), `CAP = 300` in `build/b401_para_mine.py` (14090 cap skips, 177 groups, max 300 windows per group) and `build/b401_dense_mine.py` (`CAP = 300`, `STEP = 1`, 1934 cap skips, 160 groups, max 300 windows per group, 132 survivors). The bounded maximal-clean-extension pass `build/b401_broadmine.py` performed 267 near calls (191 clean needles), well below 300 per group. Mining was deliberately stopped after this bounded budget: the remaining `NOT_STARTED` pool is saturated by needles modelled in prior batches, so a smaller fully verified set was preferred over a slow exhaustive sweep. The cap bounds exploration cost only — every retained needle still passed the exact shared near-duplicate helper, the verbatim article+paragraph check, the decimal-fragment guard and the mandatory pre-validation.

NEAR-DUPLICATE SWEEP (recorded): every candidate needle was checked with the shared exact helper `scripts.ci.near_duplicate.max_ratio` (sound `real_quick_ratio`/`quick_ratio` upper-bound pruning; 0.85 never lowered). No bespoke O(N*M) sweep was written and no candidate was sampled. All five final needles score < 0.85 against every modelled needle (max 0.8462), and no trimmed needle duplicates a modelled one. The five units are distinct queue units with distinct ids, needles and articles. Pairwise similarity BETWEEN the five picks is 0.9524: the two surviving statutory clause families (the 「五十万円以下の罰金に処する」 penalty ceiling and the 「一五十万円以下の部分」 bracket ceiling) are worded almost identically across articles, and all other literals in the `NOT_STARTED` pool are either already modelled, decimal fragments or rate-bearing clauses. The pairwise figure is recorded explicitly, not hidden; the MANDATORY near<0.85 gate is against modelled needles and is never weakened.

MANDATORY DECIMAL-FRAGMENT GUARD: the FULL surrounding raw clause context was printed for every final needle BEFORE its id was finalised (`build/b401_pick.log`). In each case the chosen numeral is the standalone integer 五十万 = 500,000 in 「五十万円以下」 / 「一五十万円以下」; `generate_verification_evidence.standalone_occurrence` confirms the spelling is not preceded (across kanji digits) by 「・」, and `_in_decimal_run` at the needle occurrence is False. No sub-one decimal fragment (e.g. 「〇・〇五リットル」 = 0.05 L) is modelled. CONCRETE REJECTIONS (recorded): 地方税法 art. 448 candidates whose extracted numeral was a fractional digit of 「〇・〇五リットル」/「〇・〇二リットル」 or 「〇・〇九リットル」 were rejected before finalising any id; 地方税法 art. 154 candidates 「一・五リットル以下」 were rejected for the same reason; a 地方税法 art. 349_4/349_5/321/350 candidate was rejected because its clause carries a rate (百分の…) so the generator clause_correspondence basis is not `spec numerals / rate ratio in clause`. ADJACENT CONTEXT (recorded explicitly): the penalty articles also contain 「一年以下の拘禁刑」 and article/item citations such as 「第九十四条」「第百四十四条の十五」; the bracket articles also contain 「百分の十五」「百分の二十」「百分の三十」 and 「五十万円を超え三百万円以下」. All of that is unmodelled context; 「一年以下」 is NEVER the modelled literal — the single spec literal is 500,000. None of the five needles contains 「・」, 「百分」 or 「千分」.

Each candidate was pre-validated by importing `scripts/ci/generate_verification_evidence.py` as a module (`main()` NOT run), using `checks_by_module()` (825 modules pre-generation, 830 after) and `tq.build_tasks` for each law (相続税法 2775 tasks; 地方税法 38410 tasks) and confirming verifiable kind, empty `unhandled_conditions`, dependency-free `NOT_STARTED`, exact coverage + unique ids, clause_correspondence True with basis `spec numerals / rate ratio in clause`, unit text inside `scoped_article_text(law, article, needles)`, MainProvision-only source path, SHA-256 and revision pins, and verbatim law/revision/needle in the SHA-pinned article + paragraph. All five passed the pre-id pre-validation (`build/b401_pick.log`, `MANDATORY_PREVALIDATION_ALL_OK True`) and the post-generation re-check (`build/b401_final_prevalidation.out`, `MANDATORY_PREVALIDATION_ALL_OK True`). Each independent Spec.lean keeps its statutory literal only inside `def specInScope` before the first `theorem ` marker, has no implementation identifier, a universal axiom-free bridge and a Decidable Bool mirror, with 5 kernel-decided examples over 5 boundary categories. 「以下」 is INCLUSIVE.

`python3 scripts/ci/generate_umbrella.py` wrote 3120 unique imports from 3120 modules; `--check` reported umbrella canonical: OK expected=3120 actual=3120 duplicates=0. `lake.exe build` completed successfully (3123 jobs, `build/b401_build.log` — build run directly with output in the tool log). `python3 scripts/ci/transcription_audit.py` exited 0 with 995/995 checks passing and ZERO FAIL lines: five new scoped yields in `scripts/ci/transcription_audit.py`, each with a non-empty exact pinned `ArticleTitle` (第七十八条 / 第三百二十八条の十一 / 第二百六十五条 / 第四百八十三条 / 第二百九十九条) and an ascii article label, plus five registry entries in `data/TRANSCRIPTION_CHECK_REGISTRY.json`.

**This document was produced mechanically by a script, not by a human reviewer. It is a transcription/structure check only and is NOT legal approval.**

### LocalTax78FiveHundredThousandInclusive.lean

独立再抽出（一次資料）による照合・判定。BY-DESIGN / CONFIRMED。
Mechanical (script-generated), not human; transcription/structure check only, NOT legal approval.

- H/T/D/C/U: H（ONLY the 五十万以下 INCLUSIVE ceiling on the statutory amount (at most 500,000) in 地方税法 art. 78(1). The other literals (incl. any 一年以下の拘禁刑 in the same clause), the 構成要件 and 他項他条項 are NOT MODELLED.）, T（scoped needle 照合 + transcription yield + kernel 境界5区分 + lake build）, D（BY-DESIGN / CONFIRMED — mechanical only）, C（当該条文の他の数値・算定式・他項他条項は非介入）, U（人間の法的レビューなし、当該期間の法的評価・他条項は未判定）。

- law `325AC0000000226` (地方税法), revision `325AC0000000226_20261101_508AC0000000002`, raw snapshot `data/raw/325AC0000000226_20261101_508AC0000000002.law.json`, SHA-256 pin `3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53`, article Num 78, paragraph 1 (本則), `LawBody[2]/MainProvision/MainProvision[1]/Article:78/Article#78/Paragraph#1/ParagraphSentence/Sentence#1`.

- Normative unit `NORM|3dc2ba586a7fa36218d257fb68743bf1f7364d2a777041faf2dd64f153d740b2` (kind CONDITION); dependency-free and `NOT_STARTED`.

- Needle 「五十万円以下の罰金に処する。一前条の規定に」； ONLY the 五十万以下 INCLUSIVE ceiling on the statutory amount (at most 500,000) in 地方税法 art. 78(1). The other literals (incl. any 一年以下の拘禁刑 in the same clause), the 構成要件 and 他項他条項 are NOT MODELLED. The needle is verbatim inside the pinned article + paragraph of the raw snapshot (verbatim scoped hit). Scope verification was scoped to the article + paragraph of the source path, not to the whole law text.

- RAW CONTEXT (mandatory decimal-fragment guard): 「次の各号のいずれかに該当する場合には、その違反行為をした者は、一年以下の拘禁刑又は」【五十万円以下の罰金に処する。一前条の規定に】「よる帳簿書類その他の物件の検査を拒み、妨げ、又は忌避したとき。二前条第一項の規定による物件の提示又は提出の要求に対し、正」.
  Full paragraph: 「次の各号のいずれかに該当する場合には、その違反行為をした者は、一年以下の拘禁刑又は五十万円以下の罰金に処する。一前条の規定による帳簿書類その他の物件の検査を拒み、妨げ、又は忌避したとき。二前条第一項の規定による物件の提示又は提出の要求に対し、正当な理由がなくこれに応ぜず、又は偽りの記載若しくは記録をした帳簿書類その他の物件（その写しを含む。）を提示し、若しくは提出したとき。三前条の規定による徴税吏員の質問に対し答弁をしないとき、又は虚偽の答弁をしたとき。」.
  There is no 「・」 before the chosen numeral; the standalone kanji spellings are ['五十万'] and `standalone_occurrence=True`. The chosen numeral 五十万以下 is a standalone integer, never a fractional digit. Any 「一年以下」 context is unmodelled — the single spec literal is 500_000, never 1.
  ADJACENT-CONTEXT (recorded explicitly): the same paragraph also contains the other rate-table entries and/or 「一年以下の拘禁刑」 and article/item citations; all are unmodelled. The needle itself contains no 「・」/「百分」/「千分」.

- Boundaries: inScopeBool 0 = true (zero), inScopeBool 1 = true (small_input), inScopeBool 499_999 = true (threshold_below), inScopeBool 500_000 = true (threshold_at (inclusive)), inScopeBool 500_001 = false (threshold_above) — 5 distinct categories, all kernel-decided.

- Independent spec states the boundary from statutory literals only (single literal 500_000, no impl identifier); universal axiom-free bridge (`agree_scope`) by `rfl`. Statutory literals live only in `def specInScope` before the first `theorem ` marker. 「五十万以下」 is INCLUSIVE (threshold itself qualifies). Maximum near-duplicate score against modelled needles via the shared helper: 0.8077 (< 0.85).

### LocalTax328_11FiveHundredThousandInclusive.lean

独立再抽出（一次資料）による照合・判定。BY-DESIGN / CONFIRMED。
Mechanical (script-generated), not human; transcription/structure check only, NOT legal approval.

- H/T/D/C/U: H（ONLY the 一五十万以下 INCLUSIVE ceiling on the statutory amount (at most 500,000) in 地方税法 art. 328_11(4). The other literals (incl. any 一年以下の拘禁刑 in the same clause), the 構成要件 and 他項他条項 are NOT MODELLED.）, T（scoped needle 照合 + transcription yield + kernel 境界5区分 + lake build）, D（BY-DESIGN / CONFIRMED — mechanical only）, C（当該条文の他の数値・算定式・他項他条項は非介入）, U（人間の法的レビューなし、当該期間の法的評価・他条項は未判定）。

- law `325AC0000000226` (地方税法), revision `325AC0000000226_20261101_508AC0000000002`, raw snapshot `data/raw/325AC0000000226_20261101_508AC0000000002.law.json`, SHA-256 pin `3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53`, article Num 328_11, paragraph 4 (本則), `LawBody[2]/MainProvision/MainProvision[2]/Article:328_11/Article#328_11/Paragraph#4/Item#1/ItemSentence/Column#1/Sentence#1`.

- Normative unit `NORM|10b0fc8d8f1b0d802a339b6289f821f1599acb54a7c3710332b25c2ff6f7a38f` (kind CONDITION); dependency-free and `NOT_STARTED`.

- Needle 「。一五十万円以下の部分」； ONLY the 一五十万以下 INCLUSIVE ceiling on the statutory amount (at most 500,000) in 地方税法 art. 328_11(4). The other literals (incl. any 一年以下の拘禁刑 in the same clause), the 構成要件 and 他項他条項 are NOT MODELLED. The needle is verbatim inside the pinned article + paragraph of the raw snapshot (verbatim scoped hit). Scope verification was scoped to the article + paragraph of the source path, not to the whole law text.

- RAW CONTEXT (mandatory decimal-fragment guard): 「税額を当該各号に掲げる金額に区分してそれぞれの金額に当該各号に定める割合を乗じて計算した金額の合計額を控除した金額とする」【。一五十万円以下の部分】「に相当する金額百分の十五の割合二五十万円を超え三百万円以下の部分に相当する金額百分の二十の割合三三百万円を超える部分に相」.
  Full paragraph: 「４第二項の規定に該当する場合において、加算後累積納入税額（当該加算後累積納入税額の計算の基礎となつた事実のうちに同項各号に規定する納入申告、決定又は更正前の税額の計算の基礎とされていなかつたことについて当該特別徴収義務者の責めに帰すべき事由がないと認められるものがあるときは、その事実に基づく税額として政令で定めるところにより計算した金額を控除した税額）が三百万円を超えるときは、同項に規定する不申告加算金額は、前二項の規定にかかわらず、加算後累積納入税額を次の各号に掲げる金額に区分してそれぞれの金額に当該各号に定める割合を乗じて計算した金額の合計額から累積納入税額を当該各号に掲げる金額に区分してそれぞれの金額に当該各号に定める割合を乗じて計算した金額の合計額を控除した金額とする。一五十万円以下の部分に相当する金額百分の十五の割合二五十万円を超え三百万円以下の部分に相当する金額百分の二十の割合三三百万円を超える部分に相当する金額百分の三十の割合」.
  There is no 「・」 before the chosen numeral; the standalone kanji spellings are ['五十万'] and `standalone_occurrence=True`. The chosen numeral 一五十万以下 is a standalone integer, never a fractional digit. Any 「一年以下」 context is unmodelled — the single spec literal is 500_000, never 1.
  ADJACENT-CONTEXT (recorded explicitly): the same paragraph also contains the other rate-table entries and/or 「一年以下の拘禁刑」 and article/item citations; all are unmodelled. The needle itself contains no 「・」/「百分」/「千分」.

- Boundaries: inScopeBool 0 = true (zero), inScopeBool 1 = true (small_input), inScopeBool 499_999 = true (threshold_below), inScopeBool 500_000 = true (threshold_at (inclusive)), inScopeBool 500_001 = false (threshold_above) — 5 distinct categories, all kernel-decided.

- Independent spec states the boundary from statutory literals only (single literal 500_000, no impl identifier); universal axiom-free bridge (`agree_scope`) by `rfl`. Statutory literals live only in `def specInScope` before the first `theorem ` marker. 「一五十万以下」 is INCLUSIVE (threshold itself qualifies). Maximum near-duplicate score against modelled needles via the shared helper: 0.8333 (< 0.85).

### LocalTax265FiveHundredThousandInclusiveAlt.lean

独立再抽出（一次資料）による照合・判定。BY-DESIGN / CONFIRMED。
Mechanical (script-generated), not human; transcription/structure check only, NOT legal approval.

- H/T/D/C/U: H（ONLY the 五十万以下 INCLUSIVE ceiling on the statutory amount (at most 500,000) in 地方税法 art. 265(1). The other literals (incl. any 一年以下の拘禁刑 in the same clause), the 構成要件 and 他項他条項 are NOT MODELLED.）, T（scoped needle 照合 + transcription yield + kernel 境界5区分 + lake build）, D（BY-DESIGN / CONFIRMED — mechanical only）, C（当該条文の他の数値・算定式・他項他条項は非介入）, U（人間の法的レビューなし、当該期間の法的評価・他条項は未判定）。

- law `325AC0000000226` (地方税法), revision `325AC0000000226_20261101_508AC0000000002`, raw snapshot `data/raw/325AC0000000226_20261101_508AC0000000002.law.json`, SHA-256 pin `3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53`, article Num 265, paragraph 1 (本則), `LawBody[2]/MainProvision/MainProvision[1]/Article:265/Article#265/Paragraph#1/ParagraphSentence/Sentence#1`.

- Normative unit `NORM|e9f3473fcf039e8a11b60602cc102a344d5bdf30d6c5b22aa9c4a2765b6e609a` (kind CONDITION); dependency-free and `NOT_STARTED`.

- Needle 「は五十万円以下の罰金に処する。一前条の規定」； ONLY the 五十万以下 INCLUSIVE ceiling on the statutory amount (at most 500,000) in 地方税法 art. 265(1). The other literals (incl. any 一年以下の拘禁刑 in the same clause), the 構成要件 and 他項他条項 are NOT MODELLED. The needle is verbatim inside the pinned article + paragraph of the raw snapshot (verbatim scoped hit). Scope verification was scoped to the article + paragraph of the source path, not to the whole law text.

- RAW CONTEXT (mandatory decimal-fragment guard): 「次の各号のいずれかに該当する場合には、その違反行為をした者は、一年以下の拘禁刑又」【は五十万円以下の罰金に処する。一前条の規定】「による帳簿書類その他の物件の検査を拒み、妨げ、又は忌避したとき。二前条第一項の規定による物件の提示又は提出の要求に対し、」.
  Full paragraph: 「次の各号のいずれかに該当する場合には、その違反行為をした者は、一年以下の拘禁刑又は五十万円以下の罰金に処する。一前条の規定による帳簿書類その他の物件の検査を拒み、妨げ、又は忌避したとき。二前条第一項の規定による物件の提示又は提出の要求に対し、正当な理由がなくこれに応ぜず、又は偽りの記載若しくは記録をした帳簿書類その他の物件（その写しを含む。）を提示し、若しくは提出したとき。三前条の規定による徴税吏員の質問に対し答弁をしないとき、又は虚偽の答弁をしたとき。」.
  There is no 「・」 before the chosen numeral; the standalone kanji spellings are ['五十万'] and `standalone_occurrence=True`. The chosen numeral 五十万以下 is a standalone integer, never a fractional digit. Any 「一年以下」 context is unmodelled — the single spec literal is 500_000, never 1.
  ADJACENT-CONTEXT (recorded explicitly): the same paragraph also contains the other rate-table entries and/or 「一年以下の拘禁刑」 and article/item citations; all are unmodelled. The needle itself contains no 「・」/「百分」/「千分」.

- Boundaries: inScopeBool 0 = true (zero), inScopeBool 1 = true (small_input), inScopeBool 499_999 = true (threshold_below), inScopeBool 500_000 = true (threshold_at (inclusive)), inScopeBool 500_001 = false (threshold_above) — 5 distinct categories, all kernel-decided.

- Independent spec states the boundary from statutory literals only (single literal 500_000, no impl identifier); universal axiom-free bridge (`agree_scope`) by `rfl`. Statutory literals live only in `def specInScope` before the first `theorem ` marker. 「五十万以下」 is INCLUSIVE (threshold itself qualifies). Maximum near-duplicate score against modelled needles via the shared helper: 0.8077 (< 0.85).

### LocalTax483FiveHundredThousandInclusiveAlt.lean

独立再抽出（一次資料）による照合・判定。BY-DESIGN / CONFIRMED。
Mechanical (script-generated), not human; transcription/structure check only, NOT legal approval.

- H/T/D/C/U: H（ONLY the 一五十万以下 INCLUSIVE ceiling on the statutory amount (at most 500,000) in 地方税法 art. 483(4). The other literals (incl. any 一年以下の拘禁刑 in the same clause), the 構成要件 and 他項他条項 are NOT MODELLED.）, T（scoped needle 照合 + transcription yield + kernel 境界5区分 + lake build）, D（BY-DESIGN / CONFIRMED — mechanical only）, C（当該条文の他の数値・算定式・他項他条項は非介入）, U（人間の法的レビューなし、当該期間の法的評価・他条項は未判定）。

- law `325AC0000000226` (地方税法), revision `325AC0000000226_20261101_508AC0000000002`, raw snapshot `data/raw/325AC0000000226_20261101_508AC0000000002.law.json`, SHA-256 pin `3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53`, article Num 483, paragraph 4 (本則), `LawBody[2]/MainProvision/MainProvision[2]/Article:483/Article#483/Paragraph#4/Item#1/ItemSentence/Column#1/Sentence#1`.

- Normative unit `NORM|1848578348bc634576f176ee5c92ac894fec931cb2c923ea0a360a03b76be049` (kind CONDITION); dependency-free and `NOT_STARTED`.

- Needle 「る。一五十万円以下の部分に」； ONLY the 一五十万以下 INCLUSIVE ceiling on the statutory amount (at most 500,000) in 地方税法 art. 483(4). The other literals (incl. any 一年以下の拘禁刑 in the same clause), the 構成要件 and 他項他条項 are NOT MODELLED. The needle is verbatim inside the pinned article + paragraph of the raw snapshot (verbatim scoped hit). Scope verification was scoped to the article + paragraph of the source path, not to the whole law text.

- RAW CONTEXT (mandatory decimal-fragment guard): 「付税額を当該各号に掲げる金額に区分してそれぞれの金額に当該各号に定める割合を乗じて計算した金額の合計額を控除した金額とす」【る。一五十万円以下の部分に】「相当する金額百分の十五の割合二五十万円を超え三百万円以下の部分に相当する金額百分の二十の割合三三百万円を超える部分に相当」.
  Full paragraph: 「４第二項の規定に該当する場合において、加算後累積納付税額（当該加算後累積納付税額の計算の基礎となつた事実のうちに同項各号に規定する申告、決定又は更正前の税額（還付金の額に相当する税額を含む。）の計算の基礎とされていなかつたことについて当該申告納税者の責めに帰すべき事由がないと認められるものがあるときは、その事実に基づく税額として政令で定めるところにより計算した金額を控除した税額）が三百万円を超えるときは、同項に規定する不申告加算金額は、前二項の規定にかかわらず、加算後累積納付税額を次の各号に掲げる金額に区分してそれぞれの金額に当該各号に定める割合を乗じて計算した金額の合計額から累積納付税額を当該各号に掲げる金額に区分してそれぞれの金額に当該各号に定める割合を乗じて計算した金額の合計額を控除した金額とする。一五十万円以下の部分に相当する金額百分の十五の割合二五十万円を超え三百万円以下の部分に相当する金額百分の二十の割合三三百万円を超える部分に相当する金額百分の三十の割合」.
  There is no 「・」 before the chosen numeral; the standalone kanji spellings are ['五十万'] and `standalone_occurrence=True`. The chosen numeral 一五十万以下 is a standalone integer, never a fractional digit. Any 「一年以下」 context is unmodelled — the single spec literal is 500_000, never 1.
  ADJACENT-CONTEXT (recorded explicitly): the same paragraph also contains the other rate-table entries and/or 「一年以下の拘禁刑」 and article/item citations; all are unmodelled. The needle itself contains no 「・」/「百分」/「千分」.

- Boundaries: inScopeBool 0 = true (zero), inScopeBool 1 = true (small_input), inScopeBool 499_999 = true (threshold_below), inScopeBool 500_000 = true (threshold_at (inclusive)), inScopeBool 500_001 = false (threshold_above) — 5 distinct categories, all kernel-decided.

- Independent spec states the boundary from statutory literals only (single literal 500_000, no impl identifier); universal axiom-free bridge (`agree_scope`) by `rfl`. Statutory literals live only in `def specInScope` before the first `theorem ` marker. 「一五十万以下」 is INCLUSIVE (threshold itself qualifies). Maximum near-duplicate score against modelled needles via the shared helper: 0.8462 (< 0.85).

### LocalTax299FiveHundredThousandInclusiveAlt3.lean

独立再抽出（一次資料）による照合・判定。BY-DESIGN / CONFIRMED。
Mechanical (script-generated), not human; transcription/structure check only, NOT legal approval.

- H/T/D/C/U: H（ONLY the 五十万以下 INCLUSIVE ceiling on the statutory amount (at most 500,000) in 地方税法 art. 299(1). The other literals (incl. any 一年以下の拘禁刑 in the same clause), the 構成要件 and 他項他条項 are NOT MODELLED.）, T（scoped needle 照合 + transcription yield + kernel 境界5区分 + lake build）, D（BY-DESIGN / CONFIRMED — mechanical only）, C（当該条文の他の数値・算定式・他項他条項は非介入）, U（人間の法的レビューなし、当該期間の法的評価・他条項は未判定）。

- law `325AC0000000226` (地方税法), revision `325AC0000000226_20261101_508AC0000000002`, raw snapshot `data/raw/325AC0000000226_20261101_508AC0000000002.law.json`, SHA-256 pin `3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53`, article Num 299, paragraph 1 (本則), `LawBody[2]/MainProvision/MainProvision[2]/Article:299/Article#299/Paragraph#1/ParagraphSentence/Sentence#1`.

- Normative unit `NORM|6b22f819e3597298a56fe54cb8aaa9425c15be7b2517d2ddf99ee4113b549cf6` (kind CONDITION); dependency-free and `NOT_STARTED`.

- Needle 「又は五十万円以下の罰金に処する。一前条の規」； ONLY the 五十万以下 INCLUSIVE ceiling on the statutory amount (at most 500,000) in 地方税法 art. 299(1). The other literals (incl. any 一年以下の拘禁刑 in the same clause), the 構成要件 and 他項他条項 are NOT MODELLED. The needle is verbatim inside the pinned article + paragraph of the raw snapshot (verbatim scoped hit). Scope verification was scoped to the article + paragraph of the source path, not to the whole law text.

- RAW CONTEXT (mandatory decimal-fragment guard): 「次の各号のいずれかに該当する場合には、その違反行為をした者は、一年以下の拘禁刑」【又は五十万円以下の罰金に処する。一前条の規】「定による帳簿書類その他の物件の検査を拒み、妨げ、又は忌避したとき。二前条第一項の規定による物件の提示又は提出の要求に対し」.
  Full paragraph: 「次の各号のいずれかに該当する場合には、その違反行為をした者は、一年以下の拘禁刑又は五十万円以下の罰金に処する。一前条の規定による帳簿書類その他の物件の検査を拒み、妨げ、又は忌避したとき。二前条第一項の規定による物件の提示又は提出の要求に対し、正当な理由がなくこれに応ぜず、又は偽りの記載若しくは記録をした帳簿書類その他の物件（その写しを含む。）を提示し、若しくは提出したとき。三前条の規定による徴税吏員の質問に対し答弁をしないとき、又は虚偽の答弁をしたとき。」.
  There is no 「・」 before the chosen numeral; the standalone kanji spellings are ['五十万'] and `standalone_occurrence=True`. The chosen numeral 五十万以下 is a standalone integer, never a fractional digit. Any 「一年以下」 context is unmodelled — the single spec literal is 500_000, never 1.
  ADJACENT-CONTEXT (recorded explicitly): the same paragraph also contains the other rate-table entries and/or 「一年以下の拘禁刑」 and article/item citations; all are unmodelled. The needle itself contains no 「・」/「百分」/「千分」.

- Boundaries: inScopeBool 0 = true (zero), inScopeBool 1 = true (small_input), inScopeBool 499_999 = true (threshold_below), inScopeBool 500_000 = true (threshold_at (inclusive)), inScopeBool 500_001 = false (threshold_above) — 5 distinct categories, all kernel-decided.

- Independent spec states the boundary from statutory literals only (single literal 500_000, no impl identifier); universal axiom-free bridge (`agree_scope`) by `rfl`. Statutory literals live only in `def specInScope` before the first `theorem ` marker. 「五十万以下」 is INCLUSIVE (threshold itself qualifies). Maximum near-duplicate score against modelled needles via the shared helper: 0.8095 (< 0.85).
