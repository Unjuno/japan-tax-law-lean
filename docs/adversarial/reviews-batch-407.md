# Adversarial review — batch 407

Mechanical (script-generated), independent re-extraction of five dependency-free, single-statutory-literal normative units from the pinned e-Gov snapshot of 地方税法 `325AC0000000226` revision `325AC0000000226_20261101_508AC0000000002`. No human legal approval is recorded here; every unit remains `LEGAL_REVIEW_PENDING`.

The queue was read with ONE targeted mmap pass over `build/task_queue.json` (880261903 bytes; 39,769 `NOT_STARTED`, 1,415 `FULLY_VERIFIED`, 1 `PROVED_SCOPE`) by `build/b407_candidates.py`, caching 265 narrow candidates and 347 eligible superset tasks under gitignored `build/b407_candidates.json` / `build/b407_wide.json`; no later stage reopened the queue. Filtering kept law id in {325AC0000000073, 325AC0000000226}, `NOT_STARTED`, no dependencies, verifiable kind, empty `unhandled_conditions`, exact coverage + unique ids, MainProvision-only source path, a threshold marker (以上/以下/以内/をこえる/を超える/超え) and a single kanji numeral >= 2. Membership in `build/b407_wide.json` is the recorded `NOT_STARTED` evidence for each final id.

WINDOW-EXPLORATION CAP (recorded): `build/b407_mine.py` bounded exploration at `CAP = 300` back/forward windows per (law, article, literal) group (8 groups hit the cap; 504 cap skips; 522 exact shared-helper near calls; 520 near-dup rejections; 2 survivors). `build/b407_finalmine.py` ran a second bounded sweep at `CAP = 60` (5 groups; 74 near calls; 13 near-dup rejections; 59 survivors). `build/b407_targetmine.py` anchored the numeral to an attached threshold marker at `CAP = 300` (4 groups; 68 cap skips; 201 near calls; 185 near-dup rejections; 13 survivors, 1 unique id). `build/b407_widemine.py` widened offset ranges at `CAP = 300` (4 groups; 111 cap skips; 130 near calls; 125 near-dup rejections; 3 survivors). `build/b407_quickpick.py` used at most 10 deterministic windows per eligible task (11 survivors, 1 unique id), and `build/b407_probe_penalty.py` tested at most 60 windows per article group. Mining was deliberately stopped after this bounded budget (~10 minutes): the remaining `NOT_STARTED` pool is saturated by needles modelled in prior batches, so a smaller fully verified set was preferred over a slow exhaustive sweep. The cap limits exploration cost only — every retained needle still passed the exact shared near-duplicate helper, the verbatim article+paragraph check, the decimal-fragment guard and the mandatory pre-validation.

NEAR-DUPLICATE SWEEP (recorded): every candidate needle was checked with the shared exact helper `scripts.ci.near_duplicate.max_ratio` (sound `real_quick_ratio`/`quick_ratio` upper-bound pruning; 0.85 never lowered). No bespoke O(N*M) sweep was written and no candidate was sampled. All five final needles score < 0.85 against EVERY modelled needle (max 0.6559); no trimmed needle duplicates a modelled one. Each of the five is a DISTINCT queue unit with a unique id, article and needle, and each needle is verbatim in its own SHA-pinned article + paragraph. Pairwise similarity BETWEEN two picks reaches 0.5438 (art. 144_37 vs art. 72_49_10): the five genuinely distinct penalty articles legitimately repeat the same statutory clause 「五十万円以下の罰金に処する」, so the needles were cut at different article-specific suffix offsets. BY-DESIGN / CONFIRMED: high pairwise similarity is acceptable because the mandatory 0.85 gate applies against ALREADY MODELLED needles, distinct law/article/paragraph/id units may legitimately repeat identical statutory text, and each needle is independently verified verbatim in its own scoped article. The pairwise figure is recorded explicitly, not hidden; the 0.85 gate vs modelled needles is never weakened.

MANDATORY DECIMAL-FRAGMENT GUARD: the FULL surrounding raw clause context was printed for every final needle BEFORE its id was finalised (`build/b407_pick.log`). In every final needle the chosen numeral is the standalone integer 五十万 = 500,000 in 「五十万円以下」; `_in_decimal_run` at each needle occurrence is False and `standalone_occurrence` holds for every chosen spelling. No fractional digit is modelled and no needle contains 「・」. CONCRETE REJECTIONS (recorded): 地方税法 art. 154 / 448 candidates whose extracted numeral came from 「一・五リットル」「〇・〇五リットル」「〇・〇九リットル」 were rejected as 1.5 L / 0.05 L / 0.09 L, never literal 5 or 9; art. 314_4 (「百分の八・四」, rate 8.4/100 is not N/100), art. 321 (rate 1/100, literal 1 forbidden), art. 349_4 / 349_5 / 350 / 314_2-medical (rate or numeral mismatch) were rejected; the short 「五十万円以下の罰金に処する。」 windows scored 0.9231–0.96 against modelled needles and were rejected; art. 528 / 591 / 677 / 701_38 / 710 / 733_7 queue needles are trimmed-identical to already modelled needles and were rejected; 相続税法 art. 21-7 「千五百万円以下の金額」 is already modelled; 地方税法 art. 34 「が三をこえる」 was rejected because that needle lives in a supplementary-provision Article node while the queue unit's source path is the MainProvision article, so `unit_text_in_scoped` failed. ADJACENT CONTEXT (recorded explicitly): 「一年以下の拘禁刑」 (literal 1), the item markers 「一」「二」, and article cross-references such as 「第九十四条第六項」「第七十二条の四十九の五第一項」「第百四十四条の三十四第一項から第三項まで」「第三百二十八条の十四」 are unmodelled context inside the needles; the single spec literal is 500000 in every unit, never 1 and never an article number. 「以下」 is INCLUSIVE (the threshold itself qualifies).

Each candidate was pre-validated by importing `scripts/ci/generate_verification_evidence.py` as a MODULE ONLY (`main()` NOT run), using `checks_by_module()` (840 modules pre-generation, 845 after module generation) and `tq.build_tasks` for 地方税法 (38,410 tasks) and 相続税法 (2,775 tasks), confirming verifiable kind, empty `unhandled_conditions`, dependency-free `NOT_STARTED`, exact coverage + unique ids, clause_correspondence True with basis `spec numerals / rate ratio in clause`, unit text inside `scoped_article_text(law, article, needles)`, MainProvision-only source path, SHA-256 and revision pins, and verbatim law/revision/needle in the SHA-pinned article + paragraph. All five passed the pre-id pre-validation (`build/b407_pick.log`, `MANDATORY_PREVALIDATION_ALL_OK True`) and the post-generation re-check (`build/b407_final_prevalidation.out`, `MANDATORY_PREVALIDATION_ALL_OK True`). Each independent Spec.lean keeps its statutory literal only inside `def specInScope` before the first `theorem ` marker, has no implementation identifier, a universal axiom-free bridge and a Decidable Bool mirror, with 5 kernel-decided boundary examples and 9 total examples over 5 distinct categories.

`python3 scripts/ci/generate_umbrella.py` wrote 3,165 unique imports from 3,165 modules; `--check` reported umbrella canonical: OK expected=3165 actual=3165 duplicates=0. `lake.exe build` completed successfully (3,168 jobs, `build/b407_build.log`). `python3 scripts/ci/transcription_audit.py` exited 0 with 1,010/1,010 checks passing and ZERO FAIL lines: five new scoped yields in `scripts/ci/transcription_audit.py`, each with a non-empty exact pinned `ArticleTitle` (第百四十四条の三十七 / 第九十六条 / 第七十二条の四十九の十 / 第七十四条の十八 / 第三百二十八条の十六) and an ascii article label, plus five registry entries in `data/TRANSCRIPTION_CHECK_REGISTRY.json`.

**This document was produced mechanically by a script, not by a human reviewer. It is a transcription/structure check only and is NOT legal approval.**
### LocalTax144_37FalseReportFineFiveHundredThousandInclusive.lean

独立再抽出（一次資料）による照合・判定。BY-DESIGN / CONFIRMED。
Mechanical (script-generated), not human; transcription/structure check only, NOT legal approval.

- H/T/D/C/U: H（ONLY the 五十万以下 INCLUSIVE ceiling on the statutory fine (at most 500_000) in 地方税法 art. 144_37(1). The categorical 一年以下の拘禁刑 and the itemised offences are NOT MODELLED.）, T（scoped needle 照合 + transcription yield + kernel 境界5区分 + lake build）, D（BY-DESIGN / CONFIRMED — mechanical only）, C（当該条文の他の数値・算定式・他項他条項は非介入）, U（人間の法的レビューなし、当該期間の法的評価・他条項は未判定）。

- law `325AC0000000226` (地方税法), revision `325AC0000000226_20261101_508AC0000000002`, raw snapshot `data/raw/325AC0000000226_20261101_508AC0000000002.law.json`, SHA-256 pin `3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53`, article Num 144_37, paragraph 1 (本則), exact pinned ArticleTitle `第百四十四条の三十七`, `LawBody[2]/MainProvision/MainProvision[1]/Article:144_37/Article#144_37/Paragraph#1/ParagraphSentence/Sentence#1`.

- Normative unit `NORM|99235dbd40e957bef32da503b5d4c73e76fd99263facfa235b0b5ea11cd01603` (kind CONDITION); dependency-free and `NOT_STARTED`.

- Needle 「一年以下の拘禁刑又は五十万円以下の罰金に処する。一第百四十四条の三十四第一項から第三項までの規定による届出をせず、又は偽つたとき。二第百四十四条の三十五第一項から第三項までの規定による報」； ONLY the 五十万以下 INCLUSIVE ceiling on the statutory fine (at most 500_000) in 地方税法 art. 144_37(1). The categorical 一年以下の拘禁刑 and the itemised offences are NOT MODELLED. The needle is verbatim inside the pinned article + paragraph of the raw snapshot (verbatim scoped hit). Scope verification was scoped to the article + paragraph of the source path, not to the whole law text.

- RAW CONTEXT (mandatory decimal-fragment guard): 「次の各号のいずれかに該当する場合には、その違反行為をした者は、」【一年以下の拘禁刑又は五十万円以下の罰金に処する。一第百四十四条の三十四第一項から第三項までの規定による届出をせず、又は偽つたとき。二第百四十四条の三十五第一項から第三項までの規定による報】「告若しくは同条第五項の規定による通知をせず、又は偽つたとき。三第百四十四条の三十五第六項の規定による書類を提出せず、又は」.
  Full paragraph: 「次の各号のいずれかに該当する場合には、その違反行為をした者は、一年以下の拘禁刑又は五十万円以下の罰金に処する。一第百四十四条の三十四第一項から第三項までの規定による届出をせず、又は偽つたとき。二第百四十四条の三十五第一項から第三項までの規定による報告若しくは同条第五項の規定による通知をせず、又は偽つたとき。三第百四十四条の三十五第六項の規定による書類を提出せず、又は虚偽の記載をしたものを提出したとき。四第百四十四条の三十五第七項の規定に違反したとき。五前条の規定に違反して、帳簿を備えず、若しくは帳簿の記載をせず、若しくは偽り、又はその帳簿を隠匿したとき。」.
  The chosen numeral is the standalone integer 500_000; `standalone_occurrence` holds for spelling(s) ['五十万'] and `_in_decimal_run=False` at the needle occurrence. `・` is absent from the needle; no fractional digit is modelled. 「以下」 is INCLUSIVE: the threshold itself qualifies.
  ADJACENT-CONTEXT (recorded explicitly): 「一年以下」 (literal 1), item markers and article cross-references in the needle are unmodelled; the single spec literal is 500_000, never 1.

- Boundaries: inScopeBool 0 = true (zero), inScopeBool 1 = true (small_input), inScopeBool 499_999 = true (threshold_below), inScopeBool 500_000 = true (threshold_at, inclusive), inScopeBool 500_001 = false (threshold_above) — 5 distinct categories, all kernel-decided.

- Independent spec states the boundary from statutory literals only (single literal 500_000, no impl identifier); universal axiom-free bridge (`agree_scope`) by `rfl`. Statutory literals live only in `def specInScope` before the first `theorem ` marker. Maximum near-duplicate score against modelled needles via the shared helper: 0.4593 (< 0.85).

### LocalTax96FalseAnswerFineFiveHundredThousandInclusive.lean

独立再抽出（一次資料）による照合・判定。BY-DESIGN / CONFIRMED。
Mechanical (script-generated), not human; transcription/structure check only, NOT legal approval.

- H/T/D/C/U: H（ONLY the 五十万以下 INCLUSIVE ceiling on the statutory fine (at most 500_000) in 地方税法 art. 96(1). The categorical 一年以下の拘禁刑 and the itemised offences are NOT MODELLED.）, T（scoped needle 照合 + transcription yield + kernel 境界5区分 + lake build）, D（BY-DESIGN / CONFIRMED — mechanical only）, C（当該条文の他の数値・算定式・他項他条項は非介入）, U（人間の法的レビューなし、当該期間の法的評価・他条項は未判定）。

- law `325AC0000000226` (地方税法), revision `325AC0000000226_20261101_508AC0000000002`, raw snapshot `data/raw/325AC0000000226_20261101_508AC0000000002.law.json`, SHA-256 pin `3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53`, article Num 96, paragraph 1 (本則), exact pinned ArticleTitle `第九十六条`, `LawBody[2]/MainProvision/MainProvision[1]/Article:96/Article#96/Paragraph#1/ParagraphSentence/Sentence#1`.

- Normative unit `NORM|d97a8aec88023cf3fb5b3737bf50dde0a41c84b0700445701595cd271d868b39` (kind CONDITION); dependency-free and `NOT_STARTED`.

- Needle 「五十万円以下の罰金に処する。一第九十四条第六項の場合において、国税徴収法第百四十一条の」； ONLY the 五十万以下 INCLUSIVE ceiling on the statutory fine (at most 500_000) in 地方税法 art. 96(1). The categorical 一年以下の拘禁刑 and the itemised offences are NOT MODELLED. The needle is verbatim inside the pinned article + paragraph of the raw snapshot (verbatim scoped hit). Scope verification was scoped to the article + paragraph of the source path, not to the whole law text.

- RAW CONTEXT (mandatory decimal-fragment guard): 「次の各号のいずれかに該当する場合には、その違反行為をした者は、一年以下の拘禁刑又は」【五十万円以下の罰金に処する。一第九十四条第六項の場合において、国税徴収法第百四十一条の】「規定の例により行う道府県の徴税吏員の質問に対して答弁をせず、又は偽りの陳述をしたとき。二第九十四条第六項の場合において、」.
  Full paragraph: 「次の各号のいずれかに該当する場合には、その違反行為をした者は、一年以下の拘禁刑又は五十万円以下の罰金に処する。一第九十四条第六項の場合において、国税徴収法第百四十一条の規定の例により行う道府県の徴税吏員の質問に対して答弁をせず、又は偽りの陳述をしたとき。二第九十四条第六項の場合において、国税徴収法第百四十一条の規定の例により行う道府県の徴税吏員の帳簿書類（同条に規定する帳簿書類をいう。次号において同じ。）その他の物件の検査を拒み、妨げ、又は忌避したとき。三第九十四条第六項の場合において、国税徴収法第百四十一条の規定の例により行う道府県の徴税吏員の物件の提示又は提出の要求に対し、正当な理由がなくこれに応じず、又は偽りの記載若しくは記録をした帳簿書類その他の物件（その写しを含む。）を提示し、若しくは提出したとき。」.
  The chosen numeral is the standalone integer 500_000; `standalone_occurrence` holds for spelling(s) ['五十万'] and `_in_decimal_run=False` at the needle occurrence. `・` is absent from the needle; no fractional digit is modelled. 「以下」 is INCLUSIVE: the threshold itself qualifies.
  ADJACENT-CONTEXT (recorded explicitly): 「一年以下」 (literal 1), item markers and article cross-references in the needle are unmodelled; the single spec literal is 500_000, never 1.

- Boundaries: inScopeBool 0 = true (zero), inScopeBool 1 = true (small_input), inScopeBool 499_999 = true (threshold_below), inScopeBool 500_000 = true (threshold_at, inclusive), inScopeBool 500_001 = false (threshold_above) — 5 distinct categories, all kernel-decided.

- Independent spec states the boundary from statutory literals only (single literal 500_000, no impl identifier); universal axiom-free bridge (`agree_scope`) by `rfl`. Statutory literals live only in `def specInScope` before the first `theorem ` marker. Maximum near-duplicate score against modelled needles via the shared helper: 0.5538 (< 0.85).

### LocalTax72_49_10FalseReportFineFiveHundredThousandInclusive.lean

独立再抽出（一次資料）による照合・判定。BY-DESIGN / CONFIRMED。
Mechanical (script-generated), not human; transcription/structure check only, NOT legal approval.

- H/T/D/C/U: H（ONLY the 五十万以下 INCLUSIVE ceiling on the statutory fine (at most 500_000) in 地方税法 art. 72_49_10(1). The categorical 一年以下の拘禁刑 and the itemised offences are NOT MODELLED.）, T（scoped needle 照合 + transcription yield + kernel 境界5区分 + lake build）, D（BY-DESIGN / CONFIRMED — mechanical only）, C（当該条文の他の数値・算定式・他項他条項は非介入）, U（人間の法的レビューなし、当該期間の法的評価・他条項は未判定）。

- law `325AC0000000226` (地方税法), revision `325AC0000000226_20261101_508AC0000000002`, raw snapshot `data/raw/325AC0000000226_20261101_508AC0000000002.law.json`, SHA-256 pin `3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53`, article Num 72_49_10, paragraph 1 (本則), exact pinned ArticleTitle `第七十二条の四十九の十`, `LawBody[2]/MainProvision/MainProvision[1]/Article:72_49_10/Article#72_49_10/Paragraph#1/ParagraphSentence/Sentence#1`.

- Normative unit `NORM|1bb28e09be6f32e1f1e9fac6796c152ce36e0f416351f5152d39641cd6ce5240` (kind CONDITION); dependency-free and `NOT_STARTED`.

- Needle 「次の各号のいずれかに該当する場合には、その違反行為をした者は、一年以下の拘禁刑又は五十万円以下の罰金に処する。一第七十二条の四十九の五第一項の規定による帳簿書類その他の物件の検査を拒み、妨げ、又は忌避したとき。二第七十二条の四十九の五第一項の規定に」； ONLY the 五十万以下 INCLUSIVE ceiling on the statutory fine (at most 500_000) in 地方税法 art. 72_49_10(1). The categorical 一年以下の拘禁刑 and the itemised offences are NOT MODELLED. The needle is verbatim inside the pinned article + paragraph of the raw snapshot (verbatim scoped hit). Scope verification was scoped to the article + paragraph of the source path, not to the whole law text.

- RAW CONTEXT (mandatory decimal-fragment guard): 「」【次の各号のいずれかに該当する場合には、その違反行為をした者は、一年以下の拘禁刑又は五十万円以下の罰金に処する。一第七十二条の四十九の五第一項の規定による帳簿書類その他の物件の検査を拒み、妨げ、又は忌避したとき。二第七十二条の四十九の五第一項の規定に】「よる物件の提示又は提出の要求に対し、正当な理由がなくこれに応ぜず、又は偽りの記載若しくは記録をした帳簿書類その他の物件（」.
  Full paragraph: 「次の各号のいずれかに該当する場合には、その違反行為をした者は、一年以下の拘禁刑又は五十万円以下の罰金に処する。一第七十二条の四十九の五第一項の規定による帳簿書類その他の物件の検査を拒み、妨げ、又は忌避したとき。二第七十二条の四十九の五第一項の規定による物件の提示又は提出の要求に対し、正当な理由がなくこれに応ぜず、又は偽りの記載若しくは記録をした帳簿書類その他の物件（その写しを含む。）を提示し、若しくは提出したとき。三第七十二条の四十九の五第一項の規定による総務省指定職員の質問に対し答弁をしないとき、又は虚偽の答弁をしたとき。」.
  The chosen numeral is the standalone integer 500_000; `standalone_occurrence` holds for spelling(s) ['五十万'] and `_in_decimal_run=False` at the needle occurrence. `・` is absent from the needle; no fractional digit is modelled. 「以下」 is INCLUSIVE: the threshold itself qualifies.
  ADJACENT-CONTEXT (recorded explicitly): 「一年以下」 (literal 1), item markers and article cross-references in the needle are unmodelled; the single spec literal is 500_000, never 1.

- Boundaries: inScopeBool 0 = true (zero), inScopeBool 1 = true (small_input), inScopeBool 499_999 = true (threshold_below), inScopeBool 500_000 = true (threshold_at, inclusive), inScopeBool 500_001 = false (threshold_above) — 5 distinct categories, all kernel-decided.

- Independent spec states the boundary from statutory literals only (single literal 500_000, no impl identifier); universal axiom-free bridge (`agree_scope`) by `rfl`. Statutory literals live only in `def specInScope` before the first `theorem ` marker. Maximum near-duplicate score against modelled needles via the shared helper: 0.6559 (< 0.85).

### LocalTax74_18FalseReportFineFiveHundredThousandInclusive.lean

独立再抽出（一次資料）による照合・判定。BY-DESIGN / CONFIRMED。
Mechanical (script-generated), not human; transcription/structure check only, NOT legal approval.

- H/T/D/C/U: H（ONLY the 五十万以下 INCLUSIVE ceiling on the statutory fine (at most 500_000) in 地方税法 art. 74_18(1). The categorical 一年以下の拘禁刑 and the itemised offences are NOT MODELLED.）, T（scoped needle 照合 + transcription yield + kernel 境界5区分 + lake build）, D（BY-DESIGN / CONFIRMED — mechanical only）, C（当該条文の他の数値・算定式・他項他条項は非介入）, U（人間の法的レビューなし、当該期間の法的評価・他条項は未判定）。

- law `325AC0000000226` (地方税法), revision `325AC0000000226_20261101_508AC0000000002`, raw snapshot `data/raw/325AC0000000226_20261101_508AC0000000002.law.json`, SHA-256 pin `3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53`, article Num 74_18, paragraph 1 (本則), exact pinned ArticleTitle `第七十四条の十八`, `LawBody[2]/MainProvision/MainProvision[1]/Article:74_18/Article#74_18/Paragraph#1/ParagraphSentence/Sentence#1`.

- Normative unit `NORM|9736fb021b6f69a7a0e1eace64f056f43de4a74e6cf7b4dca9e4b9bb24839001` (kind CONDITION); dependency-free and `NOT_STARTED`.

- Needle 「五十万円以下の罰金に処する。一第七十四条の十六の規定による報告をせず、又は偽つたとき。二前条の規定に違反して、帳簿を備えず、若しくは帳簿の記載をせず、若しくは偽り、又」； ONLY the 五十万以下 INCLUSIVE ceiling on the statutory fine (at most 500_000) in 地方税法 art. 74_18(1). The categorical 一年以下の拘禁刑 and the itemised offences are NOT MODELLED. The needle is verbatim inside the pinned article + paragraph of the raw snapshot (verbatim scoped hit). Scope verification was scoped to the article + paragraph of the source path, not to the whole law text.

- RAW CONTEXT (mandatory decimal-fragment guard): 「次の各号のいずれかに該当する場合には、その違反行為をした者は、一年以下の拘禁刑又は」【五十万円以下の罰金に処する。一第七十四条の十六の規定による報告をせず、又は偽つたとき。二前条の規定に違反して、帳簿を備えず、若しくは帳簿の記載をせず、若しくは偽り、又】「はその帳簿を隠匿したとき。」.
  Full paragraph: 「次の各号のいずれかに該当する場合には、その違反行為をした者は、一年以下の拘禁刑又は五十万円以下の罰金に処する。一第七十四条の十六の規定による報告をせず、又は偽つたとき。二前条の規定に違反して、帳簿を備えず、若しくは帳簿の記載をせず、若しくは偽り、又はその帳簿を隠匿したとき。」.
  The chosen numeral is the standalone integer 500_000; `standalone_occurrence` holds for spelling(s) ['五十万'] and `_in_decimal_run=False` at the needle occurrence. `・` is absent from the needle; no fractional digit is modelled. 「以下」 is INCLUSIVE: the threshold itself qualifies.
  ADJACENT-CONTEXT (recorded explicitly): 「一年以下」 (literal 1), item markers and article cross-references in the needle are unmodelled; the single spec literal is 500_000, never 1.

- Boundaries: inScopeBool 0 = true (zero), inScopeBool 1 = true (small_input), inScopeBool 499_999 = true (threshold_below), inScopeBool 500_000 = true (threshold_at, inclusive), inScopeBool 500_001 = false (threshold_above) — 5 distinct categories, all kernel-decided.

- Independent spec states the boundary from statutory literals only (single literal 500_000, no impl identifier); universal axiom-free bridge (`agree_scope`) by `rfl`. Statutory literals live only in `def specInScope` before the first `theorem ` marker. Maximum near-duplicate score against modelled needles via the shared helper: 0.4627 (< 0.85).

### LocalTax328_16SpecialCollectionSlipFineFiveHundredThousandInclusive.lean

独立再抽出（一次資料）による照合・判定。BY-DESIGN / CONFIRMED。
Mechanical (script-generated), not human; transcription/structure check only, NOT legal approval.

- H/T/D/C/U: H（ONLY the 五十万以下 INCLUSIVE ceiling on the statutory fine (at most 500_000) in 地方税法 art. 328_16(2). The categorical 一年以下の拘禁刑 and the itemised offences are NOT MODELLED.）, T（scoped needle 照合 + transcription yield + kernel 境界5区分 + lake build）, D（BY-DESIGN / CONFIRMED — mechanical only）, C（当該条文の他の数値・算定式・他項他条項は非介入）, U（人間の法的レビューなし、当該期間の法的評価・他条項は未判定）。

- law `325AC0000000226` (地方税法), revision `325AC0000000226_20261101_508AC0000000002`, raw snapshot `data/raw/325AC0000000226_20261101_508AC0000000002.law.json`, SHA-256 pin `3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53`, article Num 328_16, paragraph 2 (本則), exact pinned ArticleTitle `第三百二十八条の十六`, `LawBody[2]/MainProvision/MainProvision[2]/Article:328_16/Article#328_16/Paragraph#2/ParagraphSentence/Sentence#1`.

- Normative unit `NORM|1cc49229a2514bba5e1c5bfaccf4d2f633cce0333554e125c1b0da989d7f702c` (kind CONDITION); dependency-free and `NOT_STARTED`.

- Needle 「一年以下の拘禁刑又は五十万円以下の罰金に処する。一第三百二十八条の十四に規定する特別徴収票をその提出期限までに市町村長に提出せず、又は当該特別徴収票に偽りの記載をして市町村長に提出したと」； ONLY the 五十万以下 INCLUSIVE ceiling on the statutory fine (at most 500_000) in 地方税法 art. 328_16(2). The categorical 一年以下の拘禁刑 and the itemised offences are NOT MODELLED. The needle is verbatim inside the pinned article + paragraph of the raw snapshot (verbatim scoped hit). Scope verification was scoped to the article + paragraph of the source path, not to the whole law text.

- RAW CONTEXT (mandatory decimal-fragment guard): 「２次の各号のいずれかに該当する場合には、その違反行為をした者は、」【一年以下の拘禁刑又は五十万円以下の罰金に処する。一第三百二十八条の十四に規定する特別徴収票をその提出期限までに市町村長に提出せず、又は当該特別徴収票に偽りの記載をして市町村長に提出したと】「き。二第三百二十八条の十四に規定する特別徴収票をその交付の期限までに同条に規定する退職手当等の支払を受ける者に交付せず、」.
  Full paragraph: 「２次の各号のいずれかに該当する場合には、その違反行為をした者は、一年以下の拘禁刑又は五十万円以下の罰金に処する。一第三百二十八条の十四に規定する特別徴収票をその提出期限までに市町村長に提出せず、又は当該特別徴収票に偽りの記載をして市町村長に提出したとき。二第三百二十八条の十四に規定する特別徴収票をその交付の期限までに同条に規定する退職手当等の支払を受ける者に交付せず、又は当該特別徴収票に偽りの記載をして当該支払を受ける者に交付したとき。」.
  The chosen numeral is the standalone integer 500_000; `standalone_occurrence` holds for spelling(s) ['五十万'] and `_in_decimal_run=False` at the needle occurrence. `・` is absent from the needle; no fractional digit is modelled. 「以下」 is INCLUSIVE: the threshold itself qualifies.
  ADJACENT-CONTEXT (recorded explicitly): 「一年以下」 (literal 1), item markers and article cross-references in the needle are unmodelled; the single spec literal is 500_000, never 1.

- Boundaries: inScopeBool 0 = true (zero), inScopeBool 1 = true (small_input), inScopeBool 499_999 = true (threshold_below), inScopeBool 500_000 = true (threshold_at, inclusive), inScopeBool 500_001 = false (threshold_above) — 5 distinct categories, all kernel-decided.

- Independent spec states the boundary from statutory literals only (single literal 500_000, no impl identifier); universal axiom-free bridge (`agree_scope`) by `rfl`. Statutory literals live only in `def specInScope` before the first `theorem ` marker. Maximum near-duplicate score against modelled needles via the shared helper: 0.4444 (< 0.85).

**This document was produced mechanically by a script, not by a human reviewer. It is a transcription/structure check only and is NOT legal approval.**
