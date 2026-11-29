# Adversarial review — batch 393

Mechanical (script-generated), independent re-extraction of five dependency-free, single-statutory-literal normative units from the pinned e-Gov snapshots of 地方税法 revision `325AC0000000226_20261101_508AC0000000002` (and 相続税法 `325AC0000000073` where eligible). No human legal approval is recorded here; every unit remains `LEGAL_REVIEW_PENDING`.

The queue was scanned with ONE mmap pass over `build/task_queue.json` (880,262,943 bytes; 39809 `NOT_STARTED` records). 271 narrow candidates and 385 eligible superset tasks were cached under gitignored `build/b393_candidates.json` / `build/b393_wide.json`; no later stage reopened the queue. Filtering kept law id in {325AC0000000073, 325AC0000000226}, status `NOT_STARTED`, no dependencies, verifiable kind, empty `unhandled_conditions`, exact coverage + unique ids, a MainProvision-only source path, short scoped text, a threshold marker (以上 / 以下 / 超え / 以内 / をこえ) and a single kanji numeral >= 2. The caches were built against the CURRENT tree (through batch 391), so already-modelled ids and needles were excluded.

The miner processed every wide-cache task against the pinned raw JSON and cached 63 fully-gated windows with 62 finalised below 0.85 (`build/b393_para_mine.json`, `build/b393_passed.json`). The five finalised units are distinct queue units with distinct ids and distinct needles. difflib near-duplicate sweeps against all modelled needles (shared exact helper `scripts.ci.near_duplicate.max_ratio`, sound upper-bound pruning) and pairwise among the five picks are < 0.85 in every case (maximum pairwise ratio 0.6471); identical trimmed needles were rejected.

SELF-IMPOSED HEURISTICS (recorded, mandatory gates untouched): the pairwise safety cap was kept at 0.84 (still strictly below the mandatory 0.85 near-duplicate threshold), and distinct ids and distinct needles were required across the five picks. No candidate with an identical trimmed needle, a decimal-fragment numeral, a statutory literal 1 threshold, or a rate other than an exact single-literal 百分のN ceiling was retained. These are only selection heuristics — the mandatory near<0.85 (shared exact helper), verbatim scoped article+paragraph, decimal-fragment guard and generator pre-validation gates were never weakened.

NEAR-DUPLICATE SWEEP OPTIMISATION (recorded): every candidate needle was checked with the shared exact helper `max_ratio`, which uses the guaranteed upper bounds `real_quick_ratio()` and `quick_ratio()` before `ratio()`. No candidate was sampled: all 63 mined needles were checked; the 0.85 threshold was never lowered and the decimal-fragment context check was never skipped. Exact ratios were recomputed for the five final picks and for every pair among them.

WINDOW-EXPLORATION CAP (recorded): exploration was capped at roughly 300 deterministic back/forward windows per article group (key (law, article, threshold literal); `CAP = 300` in `build/b393_para_mine.py`). Windows beyond the cap were skipped and counted (`cap_skipped`; 16,010 skips, 200 groups, max 300 windows per group); the cap bounds mining cost only and never weakened a gate — every retained needle still passed the exact shared near-duplicate helper, the verbatim article+paragraph check, the decimal-fragment guard and the mandatory pre-validation.

MANDATORY DECIMAL-FRAGMENT GUARD: for each final needle the FULL surrounding raw clause/paragraph context was printed BEFORE the id was finalised (`build/b393_pick.py`). In every case the chosen kanji numeral is a standalone integer, not a fractional digit: `generate_verification_evidence.standalone_occurrence` confirms the spelling is not preceded (across kanji digits) by 「・」. No sub-one decimal fragment such as 「〇・〇五リットル」 (= 0.05 L) is modelled. 「一年以下」 in a clause is unmodelled context; the only spec literal is the >= 2 threshold amount. Any candidate failing this guard was rejected.

Each candidate was pre-validated by importing `scripts/ci/generate_verification_evidence.py` (module import only, `main()` NOT run), using `checks_by_module()` (805 modules) and `tq.build_tasks` for each law (`325AC0000000073` (相続税法): 2,775 tasks; `325AC0000000226` (地方税法): 38,410 tasks), and confirming verifiable kind, empty `unhandled_conditions`, dependency-free `NOT_STARTED` status, `clause_correspondence` True with basis `spec numerals / rate ratio in clause`, unit text inside `scoped_article_text(law, article, needles)`, coverage exact + unique ids, a MainProvision-only source path, SHA-256 pin, revision match, and verbatim law/revision/needle presence in the article + paragraph of the raw JSON. All five units passed the pre-id pre-validation (`build/b393_pick.log`, `MANDATORY_PREVALIDATION_ALL_OK True`) and the post-generation re-check (`build/b393_final_prevalidation.out`, `MANDATORY_PREVALIDATION_ALL_OK True`). Each Spec.lean was re-checked so statutory literals live only inside `def specInScope` before the first `theorem ` marker, with an independent formula (no implementation identifier), a universal axiom-free bridge, a Decidable Bool mirror, and at least 3 distinct kernel-decided boundary categories. No statutory literal 1 is used as the threshold value; the single-literal `百分のN` rule does not apply (no rate or decimal marker inside any modelled needle; adjacent rate-table entries in 地方税法 art. 314_7(11) remain unmodelled context). Threshold markers are INCLUSIVE for 以上/以下/以内 and STRICT for を超える/超え.

`python3 scripts/ci/generate_umbrella.py` reported wrote 3060 unique imports from 3060 modules and `--check` reported umbrella canonical: OK expected=3060 actual=3060 duplicates=0; `lake.exe build` completed successfully (3063 jobs, `build/b393_build.log`). The transcription audit passed with exit code 0, 975/975 checks and ZERO FAIL lines (5 new scoped yields in `scripts/ci/transcription_audit.py`, each with a non-empty exact pinned ArticleTitle and an ascii article label, plus 5 registry entries).

**This document was produced mechanically by a script, not by a human reviewer. It is a transcription/structure check only and is NOT legal approval.**

### LocalTax314_7OneMillionNineHundredFiftyThousandInclusive.lean

独立再抽出（一次資料）による照合・判定。BY-DESIGN / CONFIRMED。
Mechanical (script-generated), not human; transcription/structure check only, NOT legal approval.

- H/T/D/C/U: H（ONLY the 百九十五万円以下 INCLUSIVE ceiling on the statutory amount (at most 1,950,000) in 地方税法 art. 314_7(11). The other literals (incl. any 一年以下の拘禁刑 in the same clause), the 構成要件 and 他項他条項 are NOT MODELLED.）, T（scoped needle 照合 + transcription yield + kernel 境界5区分 + lake build）, D（BY-DESIGN / CONFIRMED — mechanical only）, C（当該条文の他の数値・算定式・他項他条項は非介入）, U（人間の法的レビューなし、当該期間の法的評価・他条項は未判定）。

- law `325AC0000000226` (地方税法), revision `325AC0000000226_20261101_508AC0000000002`, raw snapshot `data/raw/325AC0000000226_20261101_508AC0000000002.law.json`, SHA-256 pin `3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53`, article Num 314_7, paragraph 11 (本則), `LawBody[2]/MainProvision/MainProvision[2]/Article:314_7/Article#314_7/Paragraph#11/Item#1/TableStruct/Table/TableRow/TableColumn/Sentence#1`.

- Normative unit `NORM|88a93c099a21e89094c2354b86e8382ce55988c53999d1cb8c16d20c7009ef99` (kind CONDITION); dependency-free and `NOT_STARTED`.

- Needle 「いて「人的控除差調整額」という。）を控除した金額が零以上であるとき当該控除後の金額について、次の表の上欄に掲げる金額の区分に応じ、それぞれ同表の下欄に掲げる割合百九十五万円以下」； ONLY the 百九十五万円以下 INCLUSIVE ceiling on the statutory amount (at most 1,950,000) in 地方税法 art. 314_7(11). The other literals (incl. any 一年以下の拘禁刑 in the same clause), the 構成要件 and 他項他条項 are NOT MODELLED. The needle is verbatim inside the pinned article + paragraph of the raw snapshot (verbatim scoped hit). Scope verification was scoped to the article + paragraph of the source path, not to the whole law text.

- RAW CONTEXT (mandatory decimal-fragment guard): 「の額）から四十八万円を控除して得た額（当該控除して得た額が零を下回る場合には、零とする。）との合計額（次号及び第三号にお」【いて「人的控除差調整額」という。）を控除した金額が零以上であるとき当該控除後の金額について、次の表の上欄に掲げる金額の区分に応じ、それぞれ同表の下欄に掲げる割合百九十五万円以下】「の金額百分の八十五百九十五万円を超え三百三十万円以下の金額百分の八十三百三十万円を超え六百九十五万円以下の金額百分の七十」.
  Full paragraph: 「１１第一項の特例控除額は、同項の所得割の納税義務者が前年中に支出した特例控除対象寄附金の額の合計額のうち二千円を超える金額に、次の各号に掲げる場合の区分に応じ、当該各号に定める割合を乗じて得た金額の五分の三（当該納税義務者が指定都市の区域内に住所を有する場合には、五分の四）に相当する金額（当該金額が当該納税義務者の第三百十四条の三及び前条の規定を適用した場合の所得割の額の百分の二十に相当する金額を超えるときは、当該百分の二十に相当する金額）とする。一当該納税義務者が第三百十四条の三第二項に規定する課税総所得金額（以下この項において「課税総所得金額」という。）を有する場合において、当該課税総所得金額から当該納税義務者に係る前条第一号イに掲げる金額と当該納税義務者の前年分の所得税に係る所得税法第八十六条第二項に規定する基礎控除の額（租税特別措置法第四十一条の十六の二第一項の規定の適用がある場合には、その適用後の額）から四十八万円を控除して得た額（当該控除して得た額が零を下回る場合には、零とする。）との合計額（次号及び第三号において「人的控除差調整額」という。）を控除した金額が零以上であるとき当該控除後の金額について、次の表の上欄に掲げる金額の区分に応じ、それぞれ同表の下欄に掲げる割合百九十五万円以下の金額百分の八十五百九十五万円を超え三百三十万円以下の金額百分の八十三百三十万円を超え六百九十五万円以下の金額百分の七十六百九十五万円を超え九百万円以下の金額百分の六十七九百万円を超え千八百万円以下の金額百分の五十七千八百万円を超え四千万円以下の金額百分の五十四千万円を超える金額百分の四十五二当該納税義務者が課税総所得金額を有する場合において、当該課税総所得金額から当該納税義務者に係る人的控除差調整額を控除した金額が零を下回るときであつて、当該納税義務者が第三百十四条の三第二項に規定する課税山林所得金額（次号において「課税山林所得金額」という。）及び同項に規定する課税退職所得金額（同号において「課税退職所得金額」という。）を有しないとき百分の九十三当該納税義務者が課税総所得金額を有する場合において当該課税総所得金額から当該納税義務者に係る人的控除差調整額を控除した金額が零を下回るとき又は当該納税義務者が課税総所得金額を有しない場合であつて、当該納税義務者が課税山林所得金額又は課税退職所得金額を有するとき次のイ又はロに掲げる場合の区分に応じ、それぞれイ又はロに定める割合（イ及びロに掲げる場合のいずれにも該当するときは、当該イ又はロに定める割合のうちいずれか低い割合）イ課税山林所得金額を有する場合当該課税山林所得金額の五分の一に相当する金額について、第一号の表の上欄に掲げる金額の区分に応じ、それぞれ同表の下欄に掲げる割合ロ課税退職所得金額を有する場合当該課税退職所得金額について、第一号の表の上欄に掲げる金額の区分に応じ、それぞれ同表の下欄に掲げる割合」.
  There is no 「・」 before the chosen numeral; the standalone kanji spellings are ['百九十五万'] and `standalone_occurrence=True`. The chosen numeral 百九十五万円以下 is a standalone integer, never a fractional digit. Adjacent 「零以上」 and the neighbouring rate-table literals (百分の八十五 etc.) in the same paragraph are unmodelled context; the single spec literal is 1_950_000, never 1. No decimal fragment such as 「〇・〇五リットル」 (= 0.05 L) is modelled.

- Boundaries: inScopeBool 0 = true (zero), inScopeBool 1 = true (small_input), inScopeBool 1_949_999 = true (threshold_below), inScopeBool 1_950_000 = true (threshold_at (inclusive)), inScopeBool 1_950_001 = false (threshold_above) — 5 distinct categories, all kernel-decided.

- Independent spec states the boundary from statutory literals only (single literal 1_950_000, no impl identifier); universal axiom-free bridge (`agree_scope`) by `rfl`. Statutory literals live only in `def specInScope` before the first `theorem ` marker. 「百九十五万円以下」 is INCLUSIVE (threshold itself qualifies).

### LocalTax150FiveHundredThousandInclusive.lean

独立再抽出（一次資料）による照合・判定。BY-DESIGN / CONFIRMED。
Mechanical (script-generated), not human; transcription/structure check only, NOT legal approval.

- H/T/D/C/U: H（ONLY the 五十万以下 INCLUSIVE ceiling on the statutory amount (at most 500,000) in 地方税法 art. 150(1). The other literals (incl. any 一年以下の拘禁刑 in the same clause), the 構成要件 and 他項他条項 are NOT MODELLED.）, T（scoped needle 照合 + transcription yield + kernel 境界5区分 + lake build）, D（BY-DESIGN / CONFIRMED — mechanical only）, C（当該条文の他の数値・算定式・他項他条項は非介入）, U（人間の法的レビューなし、当該期間の法的評価・他条項は未判定）。

- law `325AC0000000226` (地方税法), revision `325AC0000000226_20261101_508AC0000000002`, raw snapshot `data/raw/325AC0000000226_20261101_508AC0000000002.law.json`, SHA-256 pin `3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53`, article Num 150, paragraph 1 (本則), `LawBody[2]/MainProvision/MainProvision[1]/Article:150/Article#150/Paragraph#1/ParagraphSentence/Sentence#1`.

- Normative unit `NORM|fc8fdb09b889eb98a86495695e97e8fd482d994bbbd747eb4cbae4df59a52407` (kind CONDITION); dependency-free and `NOT_STARTED`.

- Needle 「五十万円以下の罰金に処する。一前条第一項の規定による徴税吏員の帳簿書類その他の物件の検査を拒み、妨げ、」； ONLY the 五十万以下 INCLUSIVE ceiling on the statutory amount (at most 500,000) in 地方税法 art. 150(1). The other literals (incl. any 一年以下の拘禁刑 in the same clause), the 構成要件 and 他項他条項 are NOT MODELLED. The needle is verbatim inside the pinned article + paragraph of the raw snapshot (verbatim scoped hit). Scope verification was scoped to the article + paragraph of the source path, not to the whole law text.

- RAW CONTEXT (mandatory decimal-fragment guard): 「次の各号のいずれかに該当する場合には、その違反行為をした者は、一年以下の拘禁刑又は」【五十万円以下の罰金に処する。一前条第一項の規定による徴税吏員の帳簿書類その他の物件の検査を拒み、妨げ、】「又は忌避したとき。二前条第一項の規定による徴税吏員の物件の提示又は提出の要求に対し、正当な理由がなくこれに応じず、又は偽」.
  Full paragraph: 「次の各号のいずれかに該当する場合には、その違反行為をした者は、一年以下の拘禁刑又は五十万円以下の罰金に処する。一前条第一項の規定による徴税吏員の帳簿書類その他の物件の検査を拒み、妨げ、又は忌避したとき。二前条第一項の規定による徴税吏員の物件の提示又は提出の要求に対し、正当な理由がなくこれに応じず、又は偽りの記載若しくは記録をした帳簿書類その他の物件（その写しを含む。）を提示し、若しくは提出したとき。三前条第一項の規定による徴税吏員の質問に対し答弁をしないとき、又は虚偽の答弁をしたとき。」.
  There is no 「・」 before the chosen numeral; the standalone kanji spellings are ['五十万'] and `standalone_occurrence=True`. The chosen numeral 五十万以下 is a standalone integer, never a fractional digit. Any 「一年以下」 context is unmodelled — the single spec literal is 500_000, never 1.

- Boundaries: inScopeBool 0 = true (zero), inScopeBool 1 = true (small_input), inScopeBool 499_999 = true (threshold_below), inScopeBool 500_000 = true (threshold_at (inclusive)), inScopeBool 500_001 = false (threshold_above) — 5 distinct categories, all kernel-decided.

- Independent spec states the boundary from statutory literals only (single literal 500_000, no impl identifier); universal axiom-free bridge (`agree_scope`) by `rfl`. Statutory literals live only in `def specInScope` before the first `theorem ` marker. 「五十万以下」 is INCLUSIVE (threshold itself qualifies).

### LocalTax71_35FiveHundredThousandInclusive.lean

独立再抽出（一次資料）による照合・判定。BY-DESIGN / CONFIRMED。
Mechanical (script-generated), not human; transcription/structure check only, NOT legal approval.

- H/T/D/C/U: H（ONLY the 一五十万以下 INCLUSIVE ceiling on the statutory amount (at most 500,000) in 地方税法 art. 71_35(5). The other literals (incl. any 一年以下の拘禁刑 in the same clause), the 構成要件 and 他項他条項 are NOT MODELLED.）, T（scoped needle 照合 + transcription yield + kernel 境界5区分 + lake build）, D（BY-DESIGN / CONFIRMED — mechanical only）, C（当該条文の他の数値・算定式・他項他条項は非介入）, U（人間の法的レビューなし、当該期間の法的評価・他条項は未判定）。

- law `325AC0000000226` (地方税法), revision `325AC0000000226_20261101_508AC0000000002`, raw snapshot `data/raw/325AC0000000226_20261101_508AC0000000002.law.json`, SHA-256 pin `3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53`, article Num 71_35, paragraph 5 (本則), `LawBody[2]/MainProvision/MainProvision[1]/Article:71_35/Article#71_35/Paragraph#5/Item#1/ItemSentence/Column#1/Sentence#1`.

- Normative unit `NORM|a0a89c1d0942359bc603c15636c107810316c1aaeb8d7d7f814c40af54fe5e0f` (kind CONDITION); dependency-free and `NOT_STARTED`.

- Needle 「乗じて計算した金額の合計額から累積納入税額を当該各号に掲げる金額に区分してそれぞれの金額に当該各号に定める割合を乗じて計算した金額の合計額を控除した金額とする。一五十万円以下の部分に相」； ONLY the 一五十万以下 INCLUSIVE ceiling on the statutory amount (at most 500,000) in 地方税法 art. 71_35(5). The other literals (incl. any 一年以下の拘禁刑 in the same clause), the 構成要件 and 他項他条項 are NOT MODELLED. The needle is verbatim inside the pinned article + paragraph of the raw snapshot (verbatim scoped hit). Scope verification was scoped to the article + paragraph of the source path, not to the whole law text.

- RAW CONTEXT (mandatory decimal-fragment guard): 「額は、前二項の規定にかかわらず、加算後累積納入税額を次の各号に掲げる金額に区分してそれぞれの金額に当該各号に定める割合を」【乗じて計算した金額の合計額から累積納入税額を当該各号に掲げる金額に区分してそれぞれの金額に当該各号に定める割合を乗じて計算した金額の合計額を控除した金額とする。一五十万円以下の部分に相】「当する金額百分の十五の割合二五十万円を超え三百万円以下の部分に相当する金額百分の二十の割合三三百万円を超える部分に相当す」.
  Full paragraph: 「５第三項の規定に該当する場合において、加算後累積納入税額（当該加算後累積納入税額の計算の基礎となつた事実のうちに同項各号に規定する納入申告、決定又は更正前の税額（還付金の額に相当する税額を含む。）の計算の基礎とされていなかつたことについて当該特別徴収義務者の責めに帰すべき事由がないと認められるものがあるときは、その事実に基づく税額として政令で定めるところにより計算した金額を控除した税額）が三百万円を超えるときは、同項に規定する不申告加算金額は、前二項の規定にかかわらず、加算後累積納入税額を次の各号に掲げる金額に区分してそれぞれの金額に当該各号に定める割合を乗じて計算した金額の合計額から累積納入税額を当該各号に掲げる金額に区分してそれぞれの金額に当該各号に定める割合を乗じて計算した金額の合計額を控除した金額とする。一五十万円以下の部分に相当する金額百分の十五の割合二五十万円を超え三百万円以下の部分に相当する金額百分の二十の割合三三百万円を超える部分に相当する金額百分の三十の割合」.
  There is no 「・」 before the chosen numeral; the standalone kanji spellings are ['五十万'] and `standalone_occurrence=True`. The chosen numeral 一五十万以下 is a standalone integer, never a fractional digit. Any 「一年以下」 context is unmodelled — the single spec literal is 500_000, never 1.

- Boundaries: inScopeBool 0 = true (zero), inScopeBool 1 = true (small_input), inScopeBool 499_999 = true (threshold_below), inScopeBool 500_000 = true (threshold_at (inclusive)), inScopeBool 500_001 = false (threshold_above) — 5 distinct categories, all kernel-decided.

- Independent spec states the boundary from statutory literals only (single literal 500_000, no impl identifier); universal axiom-free bridge (`agree_scope`) by `rfl`. Statutory literals live only in `def specInScope` before the first `theorem ` marker. 「一五十万以下」 is INCLUSIVE (threshold itself qualifies).

### LocalTax74_8FiveHundredThousandInclusive.lean

独立再抽出（一次資料）による照合・判定。BY-DESIGN / CONFIRMED。
Mechanical (script-generated), not human; transcription/structure check only, NOT legal approval.

- H/T/D/C/U: H（ONLY the 五十万以下 INCLUSIVE ceiling on the statutory amount (at most 500,000) in 地方税法 art. 74_8(1). The other literals (incl. any 一年以下の拘禁刑 in the same clause), the 構成要件 and 他項他条項 are NOT MODELLED.）, T（scoped needle 照合 + transcription yield + kernel 境界5区分 + lake build）, D（BY-DESIGN / CONFIRMED — mechanical only）, C（当該条文の他の数値・算定式・他項他条項は非介入）, U（人間の法的レビューなし、当該期間の法的評価・他条項は未判定）。

- law `325AC0000000226` (地方税法), revision `325AC0000000226_20261101_508AC0000000002`, raw snapshot `data/raw/325AC0000000226_20261101_508AC0000000002.law.json`, SHA-256 pin `3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53`, article Num 74_8, paragraph 1 (本則), `LawBody[2]/MainProvision/MainProvision[1]/Article:74_8/Article#74_8/Paragraph#1/ParagraphSentence/Sentence#1`.

- Normative unit `NORM|535936caa7f6f2514d64e234310724b1b14fa088e97a2f1b02feff6ed81c16c3` (kind CONDITION); dependency-free and `NOT_STARTED`.

- Needle 「五十万円以下の罰金に処する。一前条第一項の規定による徴税吏員の質問に対して答弁をせず、又は偽りの陳述を」； ONLY the 五十万以下 INCLUSIVE ceiling on the statutory amount (at most 500,000) in 地方税法 art. 74_8(1). The other literals (incl. any 一年以下の拘禁刑 in the same clause), the 構成要件 and 他項他条項 are NOT MODELLED. The needle is verbatim inside the pinned article + paragraph of the raw snapshot (verbatim scoped hit). Scope verification was scoped to the article + paragraph of the source path, not to the whole law text.

- RAW CONTEXT (mandatory decimal-fragment guard): 「次の各号のいずれかに該当する場合には、その違反行為をした者は、一年以下の拘禁刑又は」【五十万円以下の罰金に処する。一前条第一項の規定による徴税吏員の質問に対して答弁をせず、又は偽りの陳述を】「したとき。二前条第一項の規定による帳簿書類その他の物件の検査又は同条第三項の規定による採取を拒み、妨げ、又は忌避したとき」.
  Full paragraph: 「次の各号のいずれかに該当する場合には、その違反行為をした者は、一年以下の拘禁刑又は五十万円以下の罰金に処する。一前条第一項の規定による徴税吏員の質問に対して答弁をせず、又は偽りの陳述をしたとき。二前条第一項の規定による帳簿書類その他の物件の検査又は同条第三項の規定による採取を拒み、妨げ、又は忌避したとき。三前条第一項の規定による物件の提示又は提出の要求に対し、正当な理由がなくこれに応ぜず、又は偽りの記載若しくは記録をした帳簿書類その他の物件（その写しを含む。）を提示し、若しくは提出したとき。」.
  There is no 「・」 before the chosen numeral; the standalone kanji spellings are ['五十万'] and `standalone_occurrence=True`. The chosen numeral 五十万以下 is a standalone integer, never a fractional digit. Any 「一年以下」 context is unmodelled — the single spec literal is 500_000, never 1.

- Boundaries: inScopeBool 0 = true (zero), inScopeBool 1 = true (small_input), inScopeBool 499_999 = true (threshold_below), inScopeBool 500_000 = true (threshold_at (inclusive)), inScopeBool 500_001 = false (threshold_above) — 5 distinct categories, all kernel-decided.

- Independent spec states the boundary from statutory literals only (single literal 500_000, no impl identifier); universal axiom-free bridge (`agree_scope`) by `rfl`. Statutory literals live only in `def specInScope` before the first `theorem ` marker. 「五十万以下」 is INCLUSIVE (threshold itself qualifies).

### LocalTax85FiveHundredThousandInclusive.lean

独立再抽出（一次資料）による照合・判定。BY-DESIGN / CONFIRMED。
Mechanical (script-generated), not human; transcription/structure check only, NOT legal approval.

- H/T/D/C/U: H（ONLY the 五十万以下 INCLUSIVE ceiling on the statutory amount (at most 500,000) in 地方税法 art. 85(1). The other literals (incl. any 一年以下の拘禁刑 in the same clause), the 構成要件 and 他項他条項 are NOT MODELLED.）, T（scoped needle 照合 + transcription yield + kernel 境界5区分 + lake build）, D（BY-DESIGN / CONFIRMED — mechanical only）, C（当該条文の他の数値・算定式・他項他条項は非介入）, U（人間の法的レビューなし、当該期間の法的評価・他条項は未判定）。

- law `325AC0000000226` (地方税法), revision `325AC0000000226_20261101_508AC0000000002`, raw snapshot `data/raw/325AC0000000226_20261101_508AC0000000002.law.json`, SHA-256 pin `3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53`, article Num 85, paragraph 1 (本則), `LawBody[2]/MainProvision/MainProvision[1]/Article:85/Article#85/Paragraph#1/ParagraphSentence/Sentence#1`.

- Normative unit `NORM|b9feebe841197873e3ec6e446b0a0cf940f4a21f52d90047614a4b4d6a7996dc` (kind CONDITION); dependency-free and `NOT_STARTED`.

- Needle 「五十万円以下の罰金に処する。一前条第一項の規定による登録の申請をしなかつ」； ONLY the 五十万以下 INCLUSIVE ceiling on the statutory amount (at most 500,000) in 地方税法 art. 85(1). The other literals (incl. any 一年以下の拘禁刑 in the same clause), the 構成要件 and 他項他条項 are NOT MODELLED. The needle is verbatim inside the pinned article + paragraph of the raw snapshot (verbatim scoped hit). Scope verification was scoped to the article + paragraph of the source path, not to the whole law text.

- RAW CONTEXT (mandatory decimal-fragment guard): 「次の各号のいずれかに該当する場合には、その違反行為をした者は、一年以下の拘禁刑又は」【五十万円以下の罰金に処する。一前条第一項の規定による登録の申請をしなかつ】「たとき。二前条第三項から第五項までの規定のいずれかに違反したとき。」.
  Full paragraph: 「次の各号のいずれかに該当する場合には、その違反行為をした者は、一年以下の拘禁刑又は五十万円以下の罰金に処する。一前条第一項の規定による登録の申請をしなかつたとき。二前条第三項から第五項までの規定のいずれかに違反したとき。」.
  There is no 「・」 before the chosen numeral; the standalone kanji spellings are ['五十万'] and `standalone_occurrence=True`. The chosen numeral 五十万以下 is a standalone integer, never a fractional digit. Any 「一年以下」 context is unmodelled — the single spec literal is 500_000, never 1.

- Boundaries: inScopeBool 0 = true (zero), inScopeBool 1 = true (small_input), inScopeBool 499_999 = true (threshold_below), inScopeBool 500_000 = true (threshold_at (inclusive)), inScopeBool 500_001 = false (threshold_above) — 5 distinct categories, all kernel-decided.

- Independent spec states the boundary from statutory literals only (single literal 500_000, no impl identifier); universal axiom-free bridge (`agree_scope`) by `rfl`. Statutory literals live only in `def specInScope` before the first `theorem ` marker. 「五十万以下」 is INCLUSIVE (threshold itself qualifies).
