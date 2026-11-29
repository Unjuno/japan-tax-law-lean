# Adversarial review — batch 391

Mechanical (script-generated), independent re-extraction of five dependency-free, single-statutory-literal normative units from the pinned e-Gov snapshots of 地方税法 revision `325AC0000000226_20261101_508AC0000000002` (and 相続税法 `325AC0000000073` where eligible). No human legal approval is recorded here; every unit remains `LEGAL_REVIEW_PENDING`.

The queue was scanned with ONE mmap pass over `build/task_queue.json` (880,263,099 bytes; 39815 `NOT_STARTED` records). 276 narrow candidates and 390 eligible superset tasks were cached under gitignored `build/batch391_candidates.json` / `build/batch391_wide.json`; no later stage reopened the queue. Filtering kept law id in {325AC0000000073, 325AC0000000226}, status `NOT_STARTED`, no dependencies, verifiable kind, empty `unhandled_conditions`, exact coverage + unique ids, a MainProvision-only source path, short scoped text, a threshold marker (以上 / 以下 / 超え / 以内 / をこえ) and a single kanji numeral >= 2. The caches were built against the CURRENT tree (through batch 389), so already-modelled ids and needles were excluded.

The miner processed every wide-cache task against the pinned raw JSON and cached 122 fully-gated windows with 5 finalised below 0.85 (`build/batch391_hunt.json`, `build/batch391_passed.json`). The five finalised units are distinct queue units with distinct ids and distinct needles. difflib near-duplicate sweeps against all modelled needles (shared exact helper `scripts.ci.near_duplicate.max_ratio`, sound upper-bound pruning) and pairwise among the five picks are < 0.85 in every case (maximum pairwise ratio 0.8); identical trimmed needles were rejected.

SELF-IMPOSED HEURISTICS (recorded, mandatory gates untouched): the pairwise safety cap was kept at 0.84 (still strictly below the mandatory 0.85 near-duplicate threshold), and distinct ids and distinct needles were required across the five picks. No candidate with an identical trimmed needle, a decimal-fragment numeral, a statutory literal 1 threshold, or a rate other than an exact single-literal 百分のN ceiling was retained. These are only selection heuristics — the mandatory near<0.85 (shared exact helper), verbatim scoped article+paragraph, decimal-fragment guard and generator pre-validation gates were never weakened.

NEAR-DUPLICATE SWEEP OPTIMISATION (recorded): every candidate needle was checked with the shared exact helper `max_ratio`, which uses the guaranteed upper bounds `real_quick_ratio()` and `quick_ratio()` before `ratio()`. No candidate was sampled: all 122 mined needles were checked; the 0.85 threshold was never lowered and the decimal-fragment context check was never skipped. Exact ratios were recomputed for the five final picks and for every pair among them.

WINDOW-EXPLORATION CAP (recorded): exploration was capped at roughly 300 deterministic back/forward windows per article group (key (law, article, threshold literal); `WINDOW_CAP = 300` in `build/batch391_mine.py`). Windows beyond the cap were skipped and counted (`window_cap_skipped`); the cap bounds mining cost only and never weakened a gate — every retained needle still passed the exact shared near-duplicate helper, the verbatim article+paragraph check, the decimal-fragment guard and the mandatory pre-validation.

MANDATORY DECIMAL-FRAGMENT GUARD: for each final needle the FULL surrounding raw clause/paragraph context was printed BEFORE the id was finalised (`build/batch391_pick.py`). In every case the chosen kanji numeral is a standalone integer, not a fractional digit: `generate_verification_evidence.standalone_occurrence` confirms the spelling is not preceded (across kanji digits) by 「・」. No sub-one decimal fragment such as 「〇・〇五リットル」 (= 0.05 L) is modelled. 「一年以下」 in a clause is unmodelled context; the only spec literal is the >= 2 threshold amount. Any candidate failing this guard was rejected.

Each candidate was pre-validated by importing `scripts/ci/generate_verification_evidence.py` (module import only, `main()` NOT run), using `checks_by_module()` (800 modules) and `tq.build_tasks` for each law (`325AC0000000073` (相続税法): 2,775 tasks; `325AC0000000226` (地方税法): 38,410 tasks), and confirming verifiable kind, empty `unhandled_conditions`, dependency-free `NOT_STARTED` status, `clause_correspondence` True with basis `spec numerals / rate ratio in clause`, unit text inside `scoped_article_text(law, article, needles)`, coverage exact + unique ids, a MainProvision-only source path, SHA-256 pin, revision match, and verbatim law/revision/needle presence in the article + paragraph of the raw JSON. All five units passed the pre-id pre-validation (`build/batch391_pick.log`, `MANDATORY_PREVALIDATION_ALL_OK True`) and the post-generation re-check (`build/batch391_final_prevalidation.out`, `MANDATORY_PREVALIDATION_ALL_OK True`). Each Spec.lean was re-checked so statutory literals live only inside `def specInScope` before the first `theorem ` marker, with an independent formula (no implementation identifier), a universal axiom-free bridge, a Decidable Bool mirror, and at least 3 distinct kernel-decided boundary categories. No statutory literal 1 is used as the threshold value; the single-literal `百分のN` rule does not apply (no rate or decimal marker in any needle). Threshold markers are INCLUSIVE for 以上/以下/以内 and STRICT for を超える/超え.

`python3 scripts/ci/generate_umbrella.py` reported wrote 3045 unique imports from 3045 modules and `--check` reported umbrella canonical: OK expected=3045 actual=3045 duplicates=0; `lake.exe build` completed successfully (3048 jobs, `build/batch391_build.log`). The transcription audit passed with exit code 0, 970/970 checks and ZERO FAIL lines (5 new scoped yields in `scripts/ci/transcription_audit.py`, each with a non-empty exact pinned ArticleTitle and an ascii article label, plus 5 registry entries).

**This document was produced mechanically by a script, not by a human reviewer. It is a transcription/structure check only and is NOT legal approval.**

### LocalTax154ThreeStrict.lean

独立再抽出（一次資料）による照合・判定。BY-DESIGN / CONFIRMED。
Mechanical (script-generated), not human; transcription/structure check only, NOT legal approval.

- H/T/D/C/U: H（ONLY the 三リットルを超え STRICT lower bound (value strictly greater than 3) in 地方税法 art. 154(1). The other literals in the same table (including any 「〇・〇五リットル」 decimal fragments), the 構成要件 and 他項他条項 are NOT MODELLED.）, T（scoped needle 照合 + transcription yield + kernel 境界5区分 + lake build）, D（BY-DESIGN / CONFIRMED — mechanical only）, C（当該条文の他の数値・算定式・他項他条項は非介入）, U（人間の法的レビューなし、当該期間の法的評価・他条項は未判定）。

- law `325AC0000000226` (地方税法), revision `325AC0000000226_20261101_508AC0000000002`, raw snapshot `data/raw/325AC0000000226_20261101_508AC0000000002.law.json`, SHA-256 pin `3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53`, article Num 154, paragraph 1 (本則), `LawBody[2]/MainProvision/MainProvision[1]/Article:154/Article#154/Paragraph#1/TableStruct/Table/TableRow/TableColumn/Sentence#1`.

- Normative unit `NORM|7ec1aa0267d001338028f316cfb437ee4e454a8381a4e121d7af9deaadc7fb17` (kind CONDITION); dependency-free and `NOT_STARTED`.

- Needle 「総排気量が三リットルを超え」； ONLY the 三リットルを超え STRICT lower bound (value strictly greater than 3) in 地方税法 art. 154(1). The other literals in the same table (including any 「〇・〇五リットル」 decimal fragments), the 構成要件 and 他項他条項 are NOT MODELLED. The needle is verbatim inside the pinned article + paragraph of the raw snapshot (verbatim scoped hit). Scope verification was scoped to the article + paragraph of the source path, not to the whole law text.

- RAW CONTEXT (mandatory decimal-fragment guard): 「五リットル以下のもの年額一万三千八百円（５）総排気量が二・五リットルを超え、三リットル以下のもの年額一万五千七百円（６）」【総排気量が三リットルを超え】「、三・五リットル以下のもの年額一万七千九百円（７）総排気量が三・五リットルを超え、四リットル以下のもの年額二万五百円（８」.
  Full paragraph: 「次の各号に掲げる自動車に対して課する自動車税の標準税率は、一台について、それぞれ当該各号に定める額とする。一乗用車（三輪の小型自動車であるものを除く。）イ営業用（１）総排気量が一リットル以下のもの年額七千五百円（２）総排気量が一リットルを超え、一・五リットル以下のもの年額八千五百円（３）総排気量が一・五リットルを超え、二リットル以下のもの年額九千五百円（４）総排気量が二リットルを超え、二・五リットル以下のもの年額一万三千八百円（５）総排気量が二・五リットルを超え、三リットル以下のもの年額一万五千七百円（６）総排気量が三リットルを超え、三・五リットル以下のもの年額一万七千九百円（７）総排気量が三・五リットルを超え、四リットル以下のもの年額二万五百円（８）総排気量が四リットルを超え、四・五リットル以下のもの年額二万三千六百円（９）総排気量が四・五リットルを超え、六リットル以下のもの年額二万七千二百円（１０）総排気量が六リットルを超えるもの年額四万七百円ロ自家用（１）総排気量が一リットル以下のもの年額二万五千円（２）総排気量が一リットルを超え、一・五リットル以下のもの年額三万五百円（３）総排気量が一・五リットルを超え、二リットル以下のもの年額三万六千円（４）総排気量が二リットルを超え、二・五リットル以下のもの年額四万三千五百円（５）総排気量が二・五リットルを超え、三リットル以下のもの年額五万円（６）総排気量が三リットルを超え、三・五リットル以下のもの年額五万七千円（７）総排気量が三・五リットルを超え、四リットル以下のもの年額六万五千五百円（８）総排気量が四リットルを超え、四・五リットル以下のもの年額七万五千五百円（９）総排気量が四・五リットルを超え、六リットル以下のもの年額八万七千円（１０）総排気量が六リットルを超えるもの年額十一万円二トラック（三輪の小型自動車であるものを除く。）イ営業用（けん引自動車であるもの及び被けん引自動車であるものを除く。）（１）最大積載量が一トン以下のもの年額六千五百円（２）最大積載量が一トンを超え、二トン以下のもの年額九千円（３）最大積載量が二トンを超え、三トン以下のもの年額一万二千円（４）最大積載量が三トンを超え、四トン以下のもの年額一万五千円（５）最大積載量が四トンを超え、五トン以下のもの年額一万八千五百円（６）最大積載量が五トンを超え、六トン以下のもの年額二万二千円（７）最大積載量が六トンを超え、七トン以下のもの年額二万五千五百円（８）最大積載量が七トンを超え、八トン以下のもの年額二万九千五百円（９）最大積載量が八トンを超えるもの年額二万九千五百円に最大積載量が八トンを超える部分一トンまでごとに四千七百円を加算した額ロ自家用（けん引自動車であるもの及び被けん引自動車であるものを除く。）（１）最大積載量が一トン以下のもの年額八千円（２）最大積載量が一トンを超え、二トン以下のもの年額一万千五百円（３）最大積載量が二トンを超え、三トン以下のもの年額一万六千円（４）最大積載量が三トンを超え、四トン以下のもの年額二万五百円（５）最大積載量が四トンを超え、五トン以下のもの年額二万五千五百円（６）最大積載量が五トンを超え、六トン以下のもの年額三万円（７）最大積載量が六トンを超え、七トン以下のもの年額三万五千円（８）最大積載量が七トンを超え、八トン以下のもの年額四万五百円（９）最大積載量が八トンを超えるもの年額四万五百円に最大積載量が八トンを超える部分一トンまでごとに六千三百円を加算した額ハけん引自動車（１）営業用（ｉ）小型自動車であるもの年額七千五百円（ｉｉ）普通自動車であるもの年額一万五千百円（２）自家用（ｉ）小型自動車であるもの年額一万二百円（ｉｉ）普通自動車であるもの年額二万六百円ニ被けん引自動車（１）営業用（ｉ）小型自動車であるもの年額三千九百円（ｉｉ）普通自動車であるもので最大積載量が八トン以下のもの年額七千五百円（ｉｉｉ）普通自動車であるもので最大積載量が八トンを超えるもの年額七千五百円に最大積載量が八トンを超える部分一トンまでごとに三千八百円を加算した額（２）自家用（ｉ）小型自動車であるもの年額五千三百円（ｉｉ）普通自動車であるもので最大積載量が八トン以下のもの年額一万二百円（ｉｉｉ）普通自動車であるもので最大積載量が八トンを超えるもの年額一万二百円に最大積載量が八トンを超える部分一トンまでごとに五千百円を加算した額三バス（三輪の小型自動車であるものを除く。以下この号において同じ。）イ営業用（１）一般乗合用バス（道路運送法（昭和二十六年法律第百八十三号）第五条第一項第三号に規定する路線定期運行の用に供するバスをいう。（２）において同じ。）（ｉ）乗車定員が三十人以下のもの年額一万二千円（ｉｉ）乗車定員が三十人を超え、四十人以下のもの年額一万四千五百円（ｉｉｉ）乗車定員が四十人を超え、五十人以下のもの年額一万七千五百円（ｉｖ）乗車定員が五十人を超え、六十人以下のもの年額二万円（ｖ）乗車定員が六十人を超え、七十人以下のもの年額二万二千五百円（ｖｉ）乗車定員が七十人を超え、八十人以下のもの年額二万五千五百円（ｖｉｉ）乗車定員が八十人を超えるもの年額二万九千円（２）一般乗合用バス以外のバス（ｉ）乗車定員が三十人以下のもの年額二万六千五百円（ｉｉ）乗車定員が三十人を超え、四十人以下のもの年額三万二千円（ｉｉｉ）乗車定員が四十人を超え、五十人以下のもの年額三万八千円（ｉｖ）乗車定員が五十人を超え、六十人以下のもの年額四万四千円（ｖ）乗車定員が六十人を超え、七十人以下のもの年額五万五百円（ｖｉ）乗車定員が七十人を超え、八十人以下のもの年額五万七千円（ｖｉｉ）乗車定員が八十人を超えるもの年額六万四千円ロ自家用（１）乗車定員が三十人以下のもの年額三万三千円（２）乗車定員が三十人を超え、四十人以下のもの年額四万千円（３）乗車定員が四十人を超え、五十人以下のもの年額四万九千円（４）乗車定員が五十人を超え、六十人以下のもの年額五万七千円（５）乗車定員が六十人を超え、七十人以下のもの年額六万五千五百円（６）乗車定員が七十人を超え、八十人以下のもの年額七万四千円（７）乗車定員が八十人を超えるもの年額八万三千円四三輪の小型自動車イ営業用年額四千五百円ロ自家用年額六千円」.
  There is no 「・」 before the chosen numeral; the standalone kanji spellings are ['三'] and `standalone_occurrence=True`. The chosen numeral 三リットルを超え is a standalone integer, never a fractional digit. Any 「一年以下」 context is unmodelled — the single spec literal is 3, never 1.

- Boundaries: inScopeBool 0 = false (zero), inScopeBool 1 = false (small_input), inScopeBool 2 = false (threshold_below), inScopeBool 3 = false (threshold_at (exclusive)), inScopeBool 4 = true (threshold_above) — 5 distinct categories, all kernel-decided.

- Independent spec states the boundary from statutory literals only (single literal 3, no impl identifier); universal axiom-free bridge (`agree_scope`) by `rfl`. Statutory literals live only in `def specInScope` before the first `theorem ` marker. 「三リットルを超え」 is STRICT (threshold itself does not qualify).

### LocalTax70FiveHundredThousandInclusive.lean

独立再抽出（一次資料）による照合・判定。BY-DESIGN / CONFIRMED。
Mechanical (script-generated), not human; transcription/structure check only, NOT legal approval.

- H/T/D/C/U: H（ONLY the 五十万円以下 INCLUSIVE ceiling on the statutory amount (at most 500,000) in 地方税法 art. 70(1). The other literals (incl. any 一年以下の拘禁刑 in the same clause), the 構成要件 and 他項他条項 are NOT MODELLED.）, T（scoped needle 照合 + transcription yield + kernel 境界5区分 + lake build）, D（BY-DESIGN / CONFIRMED — mechanical only）, C（当該条文の他の数値・算定式・他項他条項は非介入）, U（人間の法的レビューなし、当該期間の法的評価・他条項は未判定）。

- law `325AC0000000226` (地方税法), revision `325AC0000000226_20261101_508AC0000000002`, raw snapshot `data/raw/325AC0000000226_20261101_508AC0000000002.law.json`, SHA-256 pin `3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53`, article Num 70, paragraph 1 (本則), `LawBody[2]/MainProvision/MainProvision[1]/Article:70/Article#70/Paragraph#1/ParagraphSentence/Sentence#1`.

- Normative unit `NORM|f9680ddfb79eef94bb707fd8a6ff828a5a8308d746c407b8f7663cea43f2eedc` (kind CONDITION); dependency-free and `NOT_STARTED`.

- Needle 「禁刑又は五十万円以下」； ONLY the 五十万円以下 INCLUSIVE ceiling on the statutory amount (at most 500,000) in 地方税法 art. 70(1). The other literals (incl. any 一年以下の拘禁刑 in the same clause), the 構成要件 and 他項他条項 are NOT MODELLED. The needle is verbatim inside the pinned article + paragraph of the raw snapshot (verbatim scoped hit). Scope verification was scoped to the article + paragraph of the source path, not to the whole law text.

- RAW CONTEXT (mandatory decimal-fragment guard): 「次の各号のいずれかに該当する場合には、その違反行為をした者は、一年以下の拘」【禁刑又は五十万円以下】「の罰金に処する。一第六十八条第六項の場合において、国税徴収法第百四十一条の規定の例により行う道府県の徴税吏員の質問に対し」.
  Full paragraph: 「次の各号のいずれかに該当する場合には、その違反行為をした者は、一年以下の拘禁刑又は五十万円以下の罰金に処する。一第六十八条第六項の場合において、国税徴収法第百四十一条の規定の例により行う道府県の徴税吏員の質問に対して答弁をせず、又は偽りの陳述をしたとき。二第六十八条第六項の場合において、国税徴収法第百四十一条の規定の例により行う道府県の徴税吏員の帳簿書類（同条に規定する帳簿書類をいう。次号において同じ。）その他の物件の検査を拒み、妨げ、又は忌避したとき。三第六十八条第六項の場合において、国税徴収法第百四十一条の規定の例により行う道府県の徴税吏員の物件の提示又は提出の要求に対し、正当な理由がなくこれに応じず、又は偽りの記載若しくは記録をした帳簿書類その他の物件（その写しを含む。）を提示し、若しくは提出したとき。」.
  There is no 「・」 before the chosen numeral; the standalone kanji spellings are ['五十万'] and `standalone_occurrence=True`. The chosen numeral 五十万円以下 is a standalone integer, never a fractional digit. Any 「一年以下」 context is unmodelled — the single spec literal is 500_000, never 1.

- Boundaries: inScopeBool 0 = true (zero), inScopeBool 1 = true (small_input), inScopeBool 499_999 = true (threshold_below), inScopeBool 500_000 = true (threshold_at (inclusive)), inScopeBool 500_001 = false (threshold_above) — 5 distinct categories, all kernel-decided.

- Independent spec states the boundary from statutory literals only (single literal 500_000, no impl identifier); universal axiom-free bridge (`agree_scope`) by `rfl`. Statutory literals live only in `def specInScope` before the first `theorem ` marker. 「五十万円以下」 is INCLUSIVE (threshold itself qualifies).

### LocalTax72_10ThreeHundredThousandInclusive.lean

独立再抽出（一次資料）による照合・判定。BY-DESIGN / CONFIRMED。
Mechanical (script-generated), not human; transcription/structure check only, NOT legal approval.

- H/T/D/C/U: H（ONLY the 三十万円以下 INCLUSIVE ceiling on the statutory amount (at most 300,000) in 地方税法 art. 72_10(1). The other literals (incl. any 一年以下の拘禁刑 in the same clause), the 構成要件 and 他項他条項 are NOT MODELLED.）, T（scoped needle 照合 + transcription yield + kernel 境界5区分 + lake build）, D（BY-DESIGN / CONFIRMED — mechanical only）, C（当該条文の他の数値・算定式・他項他条項は非介入）, U（人間の法的レビューなし、当該期間の法的評価・他条項は未判定）。

- law `325AC0000000226` (地方税法), revision `325AC0000000226_20261101_508AC0000000002`, raw snapshot `data/raw/325AC0000000226_20261101_508AC0000000002.law.json`, SHA-256 pin `3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53`, article Num 72_10, paragraph 1 (本則), `LawBody[2]/MainProvision/MainProvision[1]/Article:72_10/Article#72_10/Paragraph#1/ParagraphSentence/Sentence#1`.

- Normative unit `NORM|5ea488fe534e38ce69a39547d8f984c26afebc00469fc4984bf3bb90bb7fb07b` (kind REFERENCE); dependency-free and `NOT_STARTED`.

- Needle 「た者は、三十万円以下」； ONLY the 三十万円以下 INCLUSIVE ceiling on the statutory amount (at most 300,000) in 地方税法 art. 72_10(1). The other literals (incl. any 一年以下の拘禁刑 in the same clause), the 構成要件 and 他項他条項 are NOT MODELLED. The needle is verbatim inside the pinned article + paragraph of the raw snapshot (verbatim scoped hit). Scope verification was scoped to the article + paragraph of the source path, not to the whole law text.

- RAW CONTEXT (mandatory decimal-fragment guard): 「について虚偽の申告をし、又は偽りその他不正の手段により同項の承認若しくは同条第二項の認定を受けたときは、その違反行為をし」【た者は、三十万円以下】「の罰金に処する。」.
  Full paragraph: 「前条第一項の規定により申告すべき納税管理人について虚偽の申告をし、又は偽りその他不正の手段により同項の承認若しくは同条第二項の認定を受けたときは、その違反行為をした者は、三十万円以下の罰金に処する。」.
  There is no 「・」 before the chosen numeral; the standalone kanji spellings are ['三十万'] and `standalone_occurrence=True`. The chosen numeral 三十万円以下 is a standalone integer, never a fractional digit. Any 「一年以下」 context is unmodelled — the single spec literal is 300_000, never 1.

- Boundaries: inScopeBool 0 = true (zero), inScopeBool 1 = true (small_input), inScopeBool 299_999 = true (threshold_below), inScopeBool 300_000 = true (threshold_at (inclusive)), inScopeBool 300_001 = false (threshold_above) — 5 distinct categories, all kernel-decided.

- Independent spec states the boundary from statutory literals only (single literal 300_000, no impl identifier); universal axiom-free bridge (`agree_scope`) by `rfl`. Statutory literals live only in `def specInScope` before the first `theorem ` marker. 「三十万円以下」 is INCLUSIVE (threshold itself qualifies).

### LocalTax72_8FiveHundredThousandInclusive.lean

独立再抽出（一次資料）による照合・判定。BY-DESIGN / CONFIRMED。
Mechanical (script-generated), not human; transcription/structure check only, NOT legal approval.

- H/T/D/C/U: H（ONLY the 五十万円以下 INCLUSIVE ceiling on the statutory amount (at most 500,000) in 地方税法 art. 72_8(1). The other literals (incl. any 一年以下の拘禁刑 in the same clause), the 構成要件 and 他項他条項 are NOT MODELLED.）, T（scoped needle 照合 + transcription yield + kernel 境界5区分 + lake build）, D（BY-DESIGN / CONFIRMED — mechanical only）, C（当該条文の他の数値・算定式・他項他条項は非介入）, U（人間の法的レビューなし、当該期間の法的評価・他条項は未判定）。

- law `325AC0000000226` (地方税法), revision `325AC0000000226_20261101_508AC0000000002`, raw snapshot `data/raw/325AC0000000226_20261101_508AC0000000002.law.json`, SHA-256 pin `3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53`, article Num 72_8, paragraph 1 (本則), `LawBody[2]/MainProvision/MainProvision[1]/Article:72_8/Article#72_8/Paragraph#1/ParagraphSentence/Sentence#1`.

- Normative unit `NORM|e33e7479693bef39136bdc7922b1004c7d312497f6b1642b6645262813f26d8d` (kind CONDITION); dependency-free and `NOT_STARTED`.

- Needle 「又は五十万円以下の罰」； ONLY the 五十万円以下 INCLUSIVE ceiling on the statutory amount (at most 500,000) in 地方税法 art. 72_8(1). The other literals (incl. any 一年以下の拘禁刑 in the same clause), the 構成要件 and 他項他条項 are NOT MODELLED. The needle is verbatim inside the pinned article + paragraph of the raw snapshot (verbatim scoped hit). Scope verification was scoped to the article + paragraph of the source path, not to the whole law text.

- RAW CONTEXT (mandatory decimal-fragment guard): 「次の各号のいずれかに該当する場合には、その違反行為をした者は、一年以下の拘禁刑」【又は五十万円以下の罰】「金に処する。一前条の規定による帳簿書類その他の物件の検査を拒み、妨げ、又は忌避したとき。二前条第一項の規定による物件の提」.
  Full paragraph: 「次の各号のいずれかに該当する場合には、その違反行為をした者は、一年以下の拘禁刑又は五十万円以下の罰金に処する。一前条の規定による帳簿書類その他の物件の検査を拒み、妨げ、又は忌避したとき。二前条第一項の規定による物件の提示又は提出の要求に対し、正当な理由がなくこれに応ぜず、又は偽りの記載若しくは記録をした帳簿書類その他の物件（その写しを含む。）を提示し、若しくは提出したとき。三前条の規定による徴税吏員の質問に対し答弁をしないとき、又は虚偽の答弁をしたとき。」.
  There is no 「・」 before the chosen numeral; the standalone kanji spellings are ['五十万'] and `standalone_occurrence=True`. The chosen numeral 五十万円以下 is a standalone integer, never a fractional digit. Any 「一年以下」 context is unmodelled — the single spec literal is 500_000, never 1.

- Boundaries: inScopeBool 0 = true (zero), inScopeBool 1 = true (small_input), inScopeBool 499_999 = true (threshold_below), inScopeBool 500_000 = true (threshold_at (inclusive)), inScopeBool 500_001 = false (threshold_above) — 5 distinct categories, all kernel-decided.

- Independent spec states the boundary from statutory literals only (single literal 500_000, no impl identifier); universal axiom-free bridge (`agree_scope`) by `rfl`. Statutory literals live only in `def specInScope` before the first `theorem ` marker. 「五十万円以下」 is INCLUSIVE (threshold itself qualifies).

### LocalTax356ThreeHundredThousandInclusive.lean

独立再抽出（一次資料）による照合・判定。BY-DESIGN / CONFIRMED。
Mechanical (script-generated), not human; transcription/structure check only, NOT legal approval.

- H/T/D/C/U: H（ONLY the 三十万円以下 INCLUSIVE ceiling on the statutory amount (at most 300,000) in 地方税法 art. 356(1). The other literals (incl. any 一年以下の拘禁刑 in the same clause), the 構成要件 and 他項他条項 are NOT MODELLED.）, T（scoped needle 照合 + transcription yield + kernel 境界5区分 + lake build）, D（BY-DESIGN / CONFIRMED — mechanical only）, C（当該条文の他の数値・算定式・他項他条項は非介入）, U（人間の法的レビューなし、当該期間の法的評価・他条項は未判定）。

- law `325AC0000000226` (地方税法), revision `325AC0000000226_20261101_508AC0000000002`, raw snapshot `data/raw/325AC0000000226_20261101_508AC0000000002.law.json`, SHA-256 pin `3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53`, article Num 356, paragraph 1 (本則), `LawBody[2]/MainProvision/MainProvision[2]/Article:356/Article#356/Paragraph#1/ParagraphSentence/Sentence#1`.

- Normative unit `NORM|30bc023b6f12c4b05a3a29014f3700f4e32e97627725369a1ca8b953bfb43b8f` (kind REFERENCE); dependency-free and `NOT_STARTED`.

- Needle 「は、三十万円以下の罰」； ONLY the 三十万円以下 INCLUSIVE ceiling on the statutory amount (at most 300,000) in 地方税法 art. 356(1). The other literals (incl. any 一年以下の拘禁刑 in the same clause), the 構成要件 and 他項他条項 are NOT MODELLED. The needle is verbatim inside the pinned article + paragraph of the raw snapshot (verbatim scoped hit). Scope verification was scoped to the article + paragraph of the source path, not to the whole law text.

- RAW CONTEXT (mandatory decimal-fragment guard): 「いて虚偽の申告をし、又は偽りその他不正の手段により同項の承認若しくは同条第二項の認定を受けたときは、その違反行為をした者」【は、三十万円以下の罰】「金に処する。」.
  Full paragraph: 「前条第一項の規定により申告すべき納税管理人について虚偽の申告をし、又は偽りその他不正の手段により同項の承認若しくは同条第二項の認定を受けたときは、その違反行為をした者は、三十万円以下の罰金に処する。」.
  There is no 「・」 before the chosen numeral; the standalone kanji spellings are ['三十万'] and `standalone_occurrence=True`. The chosen numeral 三十万円以下 is a standalone integer, never a fractional digit. Any 「一年以下」 context is unmodelled — the single spec literal is 300_000, never 1.

- Boundaries: inScopeBool 0 = true (zero), inScopeBool 1 = true (small_input), inScopeBool 299_999 = true (threshold_below), inScopeBool 300_000 = true (threshold_at (inclusive)), inScopeBool 300_001 = false (threshold_above) — 5 distinct categories, all kernel-decided.

- Independent spec states the boundary from statutory literals only (single literal 300_000, no impl identifier); universal axiom-free bridge (`agree_scope`) by `rfl`. Statutory literals live only in `def specInScope` before the first `theorem ` marker. 「三十万円以下」 is INCLUSIVE (threshold itself qualifies).
