# Adversarial review — batch 405

Mechanical (script-generated), independent re-extraction of five dependency-free, single-statutory-literal normative units from the pinned e-Gov snapshot of 地方税法 `325AC0000000226` revision `325AC0000000226_20261101_508AC0000000002`. No human legal approval is recorded here; every unit remains `LEGAL_REVIEW_PENDING`.

The queue was read with ONE targeted mmap pass over `build/task_queue.json` (880262033 bytes; 39,774 `NOT_STARTED`, 1,410 `FULLY_VERIFIED`, 1 `PROVED_SCOPE`) by `build/b405_candidates.py`, caching 265 narrow candidates and 352 eligible superset tasks under gitignored `build/b405_candidates.json` / `build/b405_wide.json`; no later stage reopened the queue. Filtering kept law id in {325AC0000000073, 325AC0000000226}, `NOT_STARTED`, no dependencies, verifiable kind, empty `unhandled_conditions`, exact coverage + unique ids, MainProvision-only source path, a threshold marker (以上/以下/以内/をこえる/を超え/超え) and a single kanji numeral >= 2. Membership in `build/b405_wide.json` is the recorded `NOT_STARTED` evidence for each final id.

WINDOW-EXPLORATION CAP (recorded): `build/b405_mine.py` bounded exploration at `CAP = 300` deterministic back/forward windows per (law, article, literal) group (8 groups hit the cap; 504 cap skips; 547 exact shared-helper near calls; 518 near-dup rejections; 29 survivors). `build/b405_finalmine.py` ran a second bounded sweep at `CAP = 60` windows per group (32 groups; 74 near calls; 13 near-dup rejections; 59 survivors). Mining was deliberately stopped after this bounded budget (~10 minutes): the remaining `NOT_STARTED` pool is saturated by needles modelled in prior batches, so a smaller fully verified set was preferred over a slow exhaustive sweep. The cap limits exploration cost only — every retained needle still passed the exact shared near-duplicate helper, the verbatim article+paragraph check, the decimal-fragment guard and the mandatory pre-validation.

NEAR-DUPLICATE SWEEP (recorded): every candidate needle was checked with the shared exact helper `scripts.ci.near_duplicate.max_ratio` (sound `real_quick_ratio`/`quick_ratio` upper-bound pruning; 0.85 never lowered). No bespoke O(N*M) sweep was written and no candidate was sampled. All five final needles score < 0.85 against EVERY modelled needle (max 0.8395), and no trimmed needle duplicates a modelled one. Each of the five is a DISTINCT queue unit with a unique id, needle and article, and each needle is verbatim in its own SHA-pinned article + paragraph. Pairwise similarity BETWEEN two picks reaches 0.9037 (art. 407 vs art. 426), because genuinely distinct disqualification articles repeat the same statutory clause 「二年を経過しない者」; the needles were cut at different surrounding-character offsets (different 前号 context) so no two trimmed needles are identical. BY-DESIGN / CONFIRMED: high pairwise similarity is acceptable because the mandatory 0.85 gate applies against ALREADY MODELLED needles, distinct law/article/paragraph/id units may legitimately repeat identical statutory text, and each needle is independently verified verbatim in its own scoped article. The pairwise figure is recorded explicitly, not hidden; the 0.85 gate vs modelled needles is never weakened.

MANDATORY DECIMAL-FRAGMENT GUARD: the FULL surrounding raw clause context was printed for every final needle BEFORE its id was finalised (`build/b405_pick.log`). In every final needle the chosen numeral is a standalone integer: 三十 as the exact percentage numerator of 「百分の三十」 (30/100 = 3/10, exactly the clause rate), 五十万 = 500,000 in 「五十万円以下」, and 二 = 2 in 「二年を経過しない」. `_in_decimal_run` at each needle occurrence is False and `standalone_occurrence` holds for every chosen spelling. No fractional digit is modelled. CONCRETE REJECTIONS (recorded): 地方税法 art. 154 / 448 candidates whose extracted numeral came from 「一・五リットル」「〇・〇五リットル」「〇・〇九リットル」 were rejected — those are 1.5 L / 0.05 L / 0.09 L, never literal 5 or 9; 地方税法 art. 314_4 (「百分の八・四」, rate 8.4/100 is not an integer N/100), art. 321 (rate 1/100, literal 1 forbidden), art. 349_4 / 349_5 / 350 / 314_2-medical (rate numerator mismatch with the mined threshold numeral) were rejected; 地方税法 art. 599 candidates were rejected because the extracted 七 came from the month word 「七月一日」 while the actual threshold is 「一年以内」 (literal 1); art. 528 三十万円以下 windows scored >= 0.85 against modelled needles and were rejected; 相続税法 art. 21-7 「千五百万円以下の金額」 is already modelled (id and needle). ADJACENT CONTEXT (recorded explicitly): literal 1 words such as 「一年以下」 (art. 161), item markers 「一五十万円以下」 (art. 536), 「前号」/「四」 (art. 407/426) and the rate word 「百分の」 immediately preceding 三十 (art. 314_7) are unmodelled context; the single spec literal is 30 / 500000 / 2 respectively, never 1. None of the five needles contains 「・」.

Each candidate was pre-validated by importing `scripts/ci/generate_verification_evidence.py` as a MODULE ONLY (`main()` NOT run), using `checks_by_module()` (835 modules pre-generation, 840 after) and `tq.build_tasks` for 地方税法 (38,410 tasks) and 相続税法 (2,775 tasks), confirming verifiable kind, empty `unhandled_conditions`, dependency-free `NOT_STARTED`, exact coverage + unique ids, clause_correspondence True with basis `spec numerals / rate ratio in clause`, unit text inside `scoped_article_text(law, article, needles)`, MainProvision-only source path, SHA-256 and revision pins, and verbatim law/revision/needle in the SHA-pinned article + paragraph. All five passed the pre-id pre-validation (`build/b405_pick.log`, `MANDATORY_PREVALIDATION_ALL_OK True`) and the post-generation re-check (`build/b405_final_prevalidation.out`, `MANDATORY_PREVALIDATION_ALL_OK True`). Each independent Spec.lean keeps its statutory literal only inside `def specInScope` before the first `theorem ` marker, has no implementation identifier, a universal axiom-free bridge and a Decidable Bool mirror, with 5 kernel-decided boundary examples and 9 total examples over 5 distinct categories. 「以下」 is INCLUSIVE (the threshold itself qualifies); 「二年を経過しない」 is STRICT (the threshold itself does NOT qualify).

`python3 scripts/ci/generate_umbrella.py` wrote 3,150 unique imports from 3,150 modules; `--check` reported umbrella canonical: OK expected=3150 actual=3150 duplicates=0. `lake.exe build` completed successfully (3,153 jobs, `build/b405_build.log`). `python3 scripts/ci/transcription_audit.py` exited 0 with 1,005/1,005 checks passing and ZERO FAIL lines: five new scoped yields in `scripts/ci/transcription_audit.py`, each with a non-empty exact pinned `ArticleTitle` (第三百十四条の七 / 第百六十一条 / 第五百三十六条 / 第四百七条 / 第四百二十六条) and an ascii article label, plus five registry entries in `data/TRANSCRIPTION_CHECK_REGISTRY.json`.

**This document was produced mechanically by a script, not by a human reviewer. It is a transcription/structure check only and is NOT legal approval.**
### LocalTax314_7GiftReturnThirtyPercentInclusive.lean

独立再抽出（一次資料）による照合・判定。BY-DESIGN / CONFIRMED。
Mechanical (script-generated), not human; transcription/structure check only, NOT legal approval.

- H/T/D/C/U: H（ONLY the 百分の三十 INCLUSIVE ceiling on the 返礼品等 procurement cost ratio (at most 30 percent) in 地方税法 art. 314_7(2); the statutory rate literal 30/100 is exactly the clause rate. Other context is NOT MODELLED.）, T（scoped needle 照合 + transcription yield + kernel 境界5区分 + lake build）, D（BY-DESIGN / CONFIRMED — mechanical only）, C（当該条文の他の数値・算定式・他項他条項は非介入）, U（人間の法的レビューなし、当該期間の法的評価・他条項は未判定）。

- law `325AC0000000226` (地方税法), revision `325AC0000000226_20261101_508AC0000000002`, raw snapshot `data/raw/325AC0000000226_20261101_508AC0000000002.law.json`, SHA-256 pin `3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53`, article Num 314_7, paragraph 2 (本則), exact pinned ArticleTitle `第三百十四条の七`, `LawBody[2]/MainProvision/MainProvision[2]/Article:314_7/Article#314_7/Paragraph#2/Item#3/ItemSentence/Sentence#1`.

- Normative unit `NORM|459201897a653f7d2bf77d5fb89596c058678f8d30e229b521d563dbbf696b2b` (kind DELEGATION); dependency-free and `NOT_STARTED`.

- Needle 「三十に相当する金額以下であること」； ONLY the 百分の三十 INCLUSIVE ceiling on the 返礼品等 procurement cost ratio (at most 30 percent) in 地方税法 art. 314_7(2); the statutory rate literal 30/100 is exactly the clause rate. Other context is NOT MODELLED. The needle is verbatim inside the pinned article + paragraph of the raw snapshot (verbatim scoped hit). Scope verification was scoped to the article + paragraph of the source path, not to the whole law text.

- RAW CONTEXT (mandatory decimal-fragment guard): 「する費用の額として総務大臣が定めるところにより算定した額が、いずれも当該都道府県等が受領する当該第一号寄附金の額の百分の」【三十に相当する金額以下であること】「。四都道府県等が提供する返礼品等が当該都道府県等の区域内において生産された物品又は提供される役務その他これらに類するもの」.
  Full paragraph: 「２前項の特例控除対象寄附金とは、同項第一号に掲げる寄附金（以下この条において「第一号寄附金」という。）であつて、この項の規定による指定（以下この条において「指定」という。）の対象となる期間として総務省令で定める期間（第二号イ及び第五号において「指定対象期間」という。）を通じて第一号、第二号、第五号及び第六号に掲げる基準（都道府県等が返礼品等（都道府県等が第一号寄附金の受領に伴い当該第一号寄附金を支出した者に対して提供する物品、役務その他これらに類するものとして総務大臣が定めるものをいう。第三号及び第四号において同じ。）を提供する場合には、次に掲げる基準）に適合すると認められる都道府県等として総務大臣が指定するものに対するものをいう。一都道府県等による第一号寄附金の募集の適正な実施に係る基準として総務大臣が定める基準に適合するものであること。二次に掲げる基準その他都道府県等による第一号寄附金の使途に係る基準として総務大臣が定める基準に適合するものであること。イ都道府県等が指定対象期間において受領する第一号寄附金の額の合計額から当該指定対象期間における第一号寄附金の募集に要する費用の額として総務大臣が定めるところにより算定した額を控除して得た額（ロにおいて「寄附金活用可能額」という。）が、当該指定対象期間において受領する第一号寄附金の額の合計額の百分の六十に相当する金額以上であること。ロ寄附金活用可能額の使途に関する事項について、総務大臣の定めるところにより公表すること。三都道府県等が個別の第一号寄附金の受領に伴い提供する返礼品等の調達に要する費用の額として総務大臣が定めるところにより算定した額が、いずれも当該都道府県等が受領する当該第一号寄附金の額の百分の三十に相当する金額以下であること。四都道府県等が提供する返礼品等が当該都道府県等の区域内において生産された物品又は提供される役務その他これらに類するものであつて、総務大臣が定める基準に適合するものであること。五都道府県等が指定対象期間の初日前四年以内（当該都道府県等が指定を受けていた期間に限る。次号において「特定期間」という。）において前各号に掲げる基準のうち適合すべきこととされていたものに適合していなかつた事実がないこと（当該事実により既に第五項の規定による指定の取消し（以下この条において「指定の取消し」という。）を受けた場合を除く。）。六特定期間において行われた第四項の規定による報告の求めに対し、報告をしなかつた事実がなく、かつ、虚偽の報告をした事実がないこと（これらの事実により既に指定の取消しを受けた場合を除く。）。」.
  The chosen numeral is the standalone integer 30; `standalone_occurrence` holds for spelling(s) ['三十'] and `_in_decimal_run=False` at the needle occurrence. `・` is absent from the needle; no fractional digit is modelled. 「以下」 is INCLUSIVE: the threshold itself qualifies.
  ADJACENT-CONTEXT (recorded explicitly): unmodelled context in the same clause/paragraph is NOT part of the single spec literal (literal 1 is never modelled).

- Boundaries: inScopeBool 0 = true (zero), inScopeBool 1 = true (small_input), inScopeBool 29 = true (threshold_below), inScopeBool 30 = true (threshold_at, inclusive), inScopeBool 31 = false (threshold_above) — 5 distinct categories, all kernel-decided.

- Independent spec states the boundary from statutory literals only (single literal 30, no impl identifier); universal axiom-free bridge (`agree_scope`) by `rfl`. Statutory literals live only in `def specInScope` before the first `theorem ` marker. Maximum near-duplicate score against modelled needles via the shared helper: 0.5806 (< 0.85).

### LocalTax161FalseReportFineInclusive.lean

独立再抽出（一次資料）による照合・判定。BY-DESIGN / CONFIRMED。
Mechanical (script-generated), not human; transcription/structure check only, NOT legal approval.

- H/T/D/C/U: H（ONLY the 五十万以下 INCLUSIVE ceiling on the statutory fine (at most 500_000) in 地方税法 art. 161(1). The other literals (incl. any 一年以下の拘禁刑) and other articles are NOT MODELLED.）, T（scoped needle 照合 + transcription yield + kernel 境界5区分 + lake build）, D（BY-DESIGN / CONFIRMED — mechanical only）, C（当該条文の他の数値・算定式・他項他条項は非介入）, U（人間の法的レビューなし、当該期間の法的評価・他条項は未判定）。

- law `325AC0000000226` (地方税法), revision `325AC0000000226_20261101_508AC0000000002`, raw snapshot `data/raw/325AC0000000226_20261101_508AC0000000002.law.json`, SHA-256 pin `3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53`, article Num 161, paragraph 1 (本則), exact pinned ArticleTitle `第百六十一条`, `LawBody[2]/MainProvision/MainProvision[1]/Article:161/Article#161/Paragraph#1/ParagraphSentence/Sentence#1`.

- Normative unit `NORM|a69edf16123779130c74e492741996ffa5b8ec911a41bd39871ea28908ad2a73` (kind REFERENCE); dependency-free and `NOT_STARTED`.

- Needle 「いて虚偽の申告又は報告をしたときは、その違反行為をした者は、一年以下の拘禁刑又は五十万円以下の罰金に処する。」； ONLY the 五十万以下 INCLUSIVE ceiling on the statutory fine (at most 500_000) in 地方税法 art. 161(1). The other literals (incl. any 一年以下の拘禁刑) and other articles are NOT MODELLED. The needle is verbatim inside the pinned article + paragraph of the raw snapshot (verbatim scoped hit). Scope verification was scoped to the article + paragraph of the source path, not to the whole law text.

- RAW CONTEXT (mandatory decimal-fragment guard): 「前条の規定により申告し、又は報告すべき事項につ」【いて虚偽の申告又は報告をしたときは、その違反行為をした者は、一年以下の拘禁刑又は五十万円以下の罰金に処する。】「」.
  Full paragraph: 「前条の規定により申告し、又は報告すべき事項について虚偽の申告又は報告をしたときは、その違反行為をした者は、一年以下の拘禁刑又は五十万円以下の罰金に処する。」.
  The chosen numeral is the standalone integer 500_000; `standalone_occurrence` holds for spelling(s) ['五十万'] and `_in_decimal_run=False` at the needle occurrence. `・` is absent from the needle; no fractional digit is modelled. 「以下」 is INCLUSIVE: the threshold itself qualifies.
  ADJACENT-CONTEXT (recorded explicitly): unmodelled context in the same clause/paragraph is NOT part of the single spec literal (literal 1 is never modelled).

- Boundaries: inScopeBool 0 = true (zero), inScopeBool 1 = true (small_input), inScopeBool 499_999 = true (threshold_below), inScopeBool 500_000 = true (threshold_at, inclusive), inScopeBool 500_001 = false (threshold_above) — 5 distinct categories, all kernel-decided.

- Independent spec states the boundary from statutory literals only (single literal 500_000, no impl identifier); universal axiom-free bridge (`agree_scope`) by `rfl`. Statutory literals live only in `def specInScope` before the first `theorem ` marker. Maximum near-duplicate score against modelled needles via the shared helper: 0.8387 (< 0.85).

### LocalTax536RebatePartialFiveHundredThousandInclusive.lean

独立再抽出（一次資料）による照合・判定。BY-DESIGN / CONFIRMED。
Mechanical (script-generated), not human; transcription/structure check only, NOT legal approval.

- H/T/D/C/U: H（ONLY the 五十万以下 INCLUSIVE ceiling on the statutory partial amount (at most 500_000) in 地方税法 art. 536(4). Other context is NOT MODELLED.）, T（scoped needle 照合 + transcription yield + kernel 境界5区分 + lake build）, D（BY-DESIGN / CONFIRMED — mechanical only）, C（当該条文の他の数値・算定式・他項他条項は非介入）, U（人間の法的レビューなし、当該期間の法的評価・他条項は未判定）。

- law `325AC0000000226` (地方税法), revision `325AC0000000226_20261101_508AC0000000002`, raw snapshot `data/raw/325AC0000000226_20261101_508AC0000000002.law.json`, SHA-256 pin `3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53`, article Num 536, paragraph 4 (本則), exact pinned ArticleTitle `第五百三十六条`, `LawBody[2]/MainProvision/MainProvision[2]/Article:536/Article#536/Paragraph#4/Item#1/ItemSentence/Column#1/Sentence#1`.

- Normative unit `NORM|7bbe5b6b306244dfd23fae00bf99a7d093f7f1494af5107f6f38cb6ae11b4a5b` (kind CONDITION); dependency-free and `NOT_STARTED`.

- Needle 「割合を乗じて計算した金額の合計額を控除した金額とする。一五十万円以下」； ONLY the 五十万以下 INCLUSIVE ceiling on the statutory partial amount (at most 500_000) in 地方税法 art. 536(4). Other context is NOT MODELLED. The needle is verbatim inside the pinned article + paragraph of the raw snapshot (verbatim scoped hit). Scope verification was scoped to the article + paragraph of the source path, not to the whole law text.

- RAW CONTEXT (mandatory decimal-fragment guard): 「に定める割合を乗じて計算した金額の合計額から累積納付税額を当該各号に掲げる金額に区分してそれぞれの金額に当該各号に定める」【割合を乗じて計算した金額の合計額を控除した金額とする。一五十万円以下】「の部分に相当する金額百分の十五の割合二五十万円を超え三百万円以下の部分に相当する金額百分の二十の割合三三百万円を超える部」.
  Full paragraph: 「４第二項の規定に該当する場合において、加算後累積納付税額（当該加算後累積納付税額の計算の基礎となつた事実のうちに同項各号に規定する申告、決定又は更正前の税額の計算の基礎とされていなかつたことについて当該納税者の責めに帰すべき事由がないと認められるものがあるときは、その事実に基づく税額として政令で定めるところにより計算した金額を控除した税額）が三百万円を超えるときは、同項に規定する不申告加算金額は、前二項の規定にかかわらず、加算後累積納付税額を次の各号に掲げる金額に区分してそれぞれの金額に当該各号に定める割合を乗じて計算した金額の合計額から累積納付税額を当該各号に掲げる金額に区分してそれぞれの金額に当該各号に定める割合を乗じて計算した金額の合計額を控除した金額とする。一五十万円以下の部分に相当する金額百分の十五の割合二五十万円を超え三百万円以下の部分に相当する金額百分の二十の割合三三百万円を超える部分に相当する金額百分の三十の割合」.
  The chosen numeral is the standalone integer 500_000; `standalone_occurrence` holds for spelling(s) ['五十万'] and `_in_decimal_run=False` at the needle occurrence. `・` is absent from the needle; no fractional digit is modelled. 「以下」 is INCLUSIVE: the threshold itself qualifies.
  ADJACENT-CONTEXT (recorded explicitly): unmodelled context in the same clause/paragraph is NOT part of the single spec literal (literal 1 is never modelled).

- Boundaries: inScopeBool 0 = true (zero), inScopeBool 1 = true (small_input), inScopeBool 499_999 = true (threshold_below), inScopeBool 500_000 = true (threshold_at, inclusive), inScopeBool 500_001 = false (threshold_above) — 5 distinct categories, all kernel-decided.

- Independent spec states the boundary from statutory literals only (single literal 500_000, no impl identifier); universal axiom-free bridge (`agree_scope`) by `rfl`. Statutory literals live only in `def specInScope` before the first `theorem ` marker. Maximum near-duplicate score against modelled needles via the shared helper: 0.8395 (< 0.85).

### LocalTax407TwoYearsNotElapsedStrict.lean

独立再抽出（一次資料）による照合・判定。BY-DESIGN / CONFIRMED。
Mechanical (script-generated), not human; transcription/structure check only, NOT legal approval.

- H/T/D/C/U: H（ONLY the 二年 STRICT upper bound on the elapsed period (elapsed < 2 years) in 地方税法 art. 407(1). The categorical 拘禁刑以上 context and other numerals are NOT MODELLED.）, T（scoped needle 照合 + transcription yield + kernel 境界5区分 + lake build）, D（BY-DESIGN / CONFIRMED — mechanical only）, C（当該条文の他の数値・算定式・他項他条項は非介入）, U（人間の法的レビューなし、当該期間の法的評価・他条項は未判定）。

- law `325AC0000000226` (地方税法), revision `325AC0000000226_20261101_508AC0000000002`, raw snapshot `data/raw/325AC0000000226_20261101_508AC0000000002.law.json`, SHA-256 pin `3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53`, article Num 407, paragraph 1 (本則), exact pinned ArticleTitle `第四百七条`, `LawBody[2]/MainProvision/MainProvision[2]/Article:407/Article#407/Paragraph#1/Item#3/ItemSentence/Sentence#1`.

- Normative unit `NORM|9f835b7ab72646660e9e23ef96deac5cb25c6f64746024c03342f3b3daeb73dc` (kind EXCEPTION); dependency-free and `NOT_STARTED`.

- Needle 「前号に規定する者を除くほか、拘禁刑以上の刑に処せられ、その執行を終わり、又は執行を受けることがなくなつてから二年を経過しない者」； ONLY the 二年 STRICT upper bound on the elapsed period (elapsed < 2 years) in 地方税法 art. 407(1). The categorical 拘禁刑以上 context and other numerals are NOT MODELLED. The needle is verbatim inside the pinned article + paragraph of the raw snapshot (verbatim scoped hit). Scope verification was scoped to the article + paragraph of the source path, not to the whole law text.

- RAW CONTEXT (mandatory decimal-fragment guard): 「であることができない。一破産手続開始の決定を受けて復権を得ない者二固定資産評価員の職務に関して罪を犯し刑に処せられた者三」【前号に規定する者を除くほか、拘禁刑以上の刑に処せられ、その執行を終わり、又は執行を受けることがなくなつてから二年を経過しない者】「四国家公務員又は地方公共団体の職員で、懲戒免職の処分を受け、当該処分の日から二年を経過しない者五心身の故障により固定資産」.
  Full paragraph: 「次の各号のいずれかに該当する者は、固定資産評価員であることができない。一破産手続開始の決定を受けて復権を得ない者二固定資産評価員の職務に関して罪を犯し刑に処せられた者三前号に規定する者を除くほか、拘禁刑以上の刑に処せられ、その執行を終わり、又は執行を受けることがなくなつてから二年を経過しない者四国家公務員又は地方公共団体の職員で、懲戒免職の処分を受け、当該処分の日から二年を経過しない者五心身の故障により固定資産評価員の職務を適正に行うことができない者として総務省令で定めるもの」.
  The chosen numeral is the standalone integer 2; `standalone_occurrence` holds for spelling(s) ['二'] and `_in_decimal_run=False` at the needle occurrence. `・` is absent from the needle; no fractional digit is modelled. 「二年を経過しない」 is STRICT: the threshold itself does NOT qualify. The 「拘禁刑以上」 marker in the needle is categorical/unmodelled.
  ADJACENT-CONTEXT (recorded explicitly): unmodelled context in the same clause/paragraph is NOT part of the single spec literal (literal 1 is never modelled).

- Boundaries: inScopeBool 0 = true (zero), inScopeBool 1 = true (small_input), inScopeBool 1 = true (threshold_below), inScopeBool 2 = false (threshold_at, exclusive), inScopeBool 3 = false (threshold_above) — 5 distinct categories, all kernel-decided.

- Independent spec states the boundary from statutory literals only (single literal 2, no impl identifier); universal axiom-free bridge (`agree_scope`) by `rfl`. Statutory literals live only in `def specInScope` before the first `theorem ` marker. Maximum near-duplicate score against modelled needles via the shared helper: 0.3048 (< 0.85).

### LocalTax426TwoYearsNotElapsedStrict.lean

独立再抽出（一次資料）による照合・判定。BY-DESIGN / CONFIRMED。
Mechanical (script-generated), not human; transcription/structure check only, NOT legal approval.

- H/T/D/C/U: H（ONLY the 二年 STRICT upper bound on the elapsed period (elapsed < 2 years) in 地方税法 art. 426(1). The categorical 拘禁刑以上 context and other numerals are NOT MODELLED.）, T（scoped needle 照合 + transcription yield + kernel 境界5区分 + lake build）, D（BY-DESIGN / CONFIRMED — mechanical only）, C（当該条文の他の数値・算定式・他項他条項は非介入）, U（人間の法的レビューなし、当該期間の法的評価・他条項は未判定）。

- law `325AC0000000226` (地方税法), revision `325AC0000000226_20261101_508AC0000000002`, raw snapshot `data/raw/325AC0000000226_20261101_508AC0000000002.law.json`, SHA-256 pin `3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53`, article Num 426, paragraph 1 (本則), exact pinned ArticleTitle `第四百二十六条`, `LawBody[2]/MainProvision/MainProvision[2]/Article:426/Article#426/Paragraph#1/Item#3/ItemSentence/Sentence#1`.

- Normative unit `NORM|cac451f6cf7baa6733c28626a95b4f9488b710a6322352fef0f8472bc0fa6199` (kind EXCEPTION); dependency-free and `NOT_STARTED`.

- Needle 「前号に規定する者を除くほか、拘禁刑以上の刑に処せられた者であつてその執行を終わつてから、又は執行を受けることがなくなつてから、二年を経過しない者」； ONLY the 二年 STRICT upper bound on the elapsed period (elapsed < 2 years) in 地方税法 art. 426(1). The categorical 拘禁刑以上 context and other numerals are NOT MODELLED. The needle is verbatim inside the pinned article + paragraph of the raw snapshot (verbatim scoped hit). Scope verification was scoped to the article + paragraph of the source path, not to the whole law text.

- RAW CONTEXT (mandatory decimal-fragment guard): 「委員であることができない。一破産者で復権を得ない者二固定資産評価審査委員会の委員の職務に関して罪を犯し刑に処せられた者三」【前号に規定する者を除くほか、拘禁刑以上の刑に処せられた者であつてその執行を終わつてから、又は執行を受けることがなくなつてから、二年を経過しない者】「四国家公務員又は地方公共団体の職員で、懲戒免職の処分を受け、当該処分の日から二年を経過しない者」.
  Full paragraph: 「次の各号のいずれかに該当する者は、固定資産評価審査委員会の委員であることができない。一破産者で復権を得ない者二固定資産評価審査委員会の委員の職務に関して罪を犯し刑に処せられた者三前号に規定する者を除くほか、拘禁刑以上の刑に処せられた者であつてその執行を終わつてから、又は執行を受けることがなくなつてから、二年を経過しない者四国家公務員又は地方公共団体の職員で、懲戒免職の処分を受け、当該処分の日から二年を経過しない者」.
  The chosen numeral is the standalone integer 2; `standalone_occurrence` holds for spelling(s) ['二'] and `_in_decimal_run=False` at the needle occurrence. `・` is absent from the needle; no fractional digit is modelled. 「二年を経過しない」 is STRICT: the threshold itself does NOT qualify. The 「拘禁刑以上」 marker in the needle is categorical/unmodelled.
  ADJACENT-CONTEXT (recorded explicitly): unmodelled context in the same clause/paragraph is NOT part of the single spec literal (literal 1 is never modelled).

- Boundaries: inScopeBool 0 = true (zero), inScopeBool 1 = true (small_input), inScopeBool 1 = true (threshold_below), inScopeBool 2 = false (threshold_at, exclusive), inScopeBool 3 = false (threshold_above) — 5 distinct categories, all kernel-decided.

- Independent spec states the boundary from statutory literals only (single literal 2, no impl identifier); universal axiom-free bridge (`agree_scope`) by `rfl`. Statutory literals live only in `def specInScope` before the first `theorem ` marker. Maximum near-duplicate score against modelled needles via the shared helper: 0.2632 (< 0.85).

**This document was produced mechanically by a script, not by a human reviewer. It is a transcription/structure check only and is NOT legal approval.**
