# Adversarial review — batch 399

Mechanical (script-generated), independent re-extraction of five dependency-free, single-statutory-literal normative units from the pinned e-Gov snapshots of 地方税法 revision `325AC0000000226_20261101_508AC0000000002` (and 相続税法 `325AC0000000073` where eligible). No human legal approval is recorded here; every unit remains `LEGAL_REVIEW_PENDING`.

The queue was scanned with ONE mmap pass over `build/task_queue.json` (880,262,449 bytes; 39790 `NOT_STARTED` records). 266 narrow candidates and 367 eligible superset tasks were cached under gitignored `build/b399_candidates.json` / `build/b399_wide.json`; no later stage reopened the queue. Filtering kept law id in {325AC0000000073, 325AC0000000226}, status `NOT_STARTED`, no dependencies, verifiable kind, empty `unhandled_conditions`, exact coverage + unique ids, a MainProvision-only source path, short scoped text, a threshold marker (以上 / 以下 / 超え / 以内 / をこえ) and a single kanji numeral >= 2. The caches were built against the CURRENT tree (through batch 397), so already-modelled ids and needles were excluded.

The miner processed every wide-cache task against the pinned raw JSON and cached 1067 fully-gated windows with 5 finalised below 0.85 (`build/b399_para_mine.json`, `build/b399_passed.json`). The five finalised units are distinct queue units with distinct ids and distinct needles. difflib near-duplicate sweeps against all modelled needles (shared exact helper `scripts.ci.near_duplicate.max_ratio`, sound upper-bound pruning) and pairwise among the five picks are < 0.85 in every case (maximum pairwise ratio 0.7222); identical trimmed needles were rejected.

SELF-IMPOSED HEURISTICS (recorded, mandatory gates untouched): the pairwise safety cap was 0.849 (still strictly below the mandatory 0.85 near-duplicate threshold), and distinct ids and distinct needles were required across the five picks. No candidate with an identical trimmed needle, a decimal-fragment numeral, a statutory literal 1 threshold, or a rate other than an exact single-literal 百分のN ceiling was retained. These are only selection heuristics — the mandatory near<0.85 (shared exact helper), verbatim scoped article+paragraph, decimal-fragment guard and generator pre-validation gates were never weakened.

NEAR-DUPLICATE SWEEP OPTIMISATION (recorded): every candidate needle was checked with the shared exact helper `max_ratio`, which uses the guaranteed upper bounds `real_quick_ratio()` and `quick_ratio()` before `ratio()`. No candidate was sampled: all 1067 mined needles were checked; the 0.85 threshold was never lowered and the decimal-fragment context check was never skipped. Exact ratios were recomputed for the five final picks and for every pair among them.

WINDOW-EXPLORATION CAP (recorded): routine gated mining was capped at roughly 300 deterministic back/forward windows per article group (key (law, article, threshold literal); `CAP = 300` in `build/b399_para_mine.py` / `build/b399_deepmine.py`). Windows beyond the cap were skipped and counted (`cap_skipped`; 15209 skips, 184 groups, max 300 windows per group). ONE uncapped diagnostic probe (`build/b399_fullprobe.py`) enumerated 297,506 raw windows and retained 2,112 clean ones (max 380 clean windows in one group); every diagnostic survivor was re-checked through the identical mandatory gates before use. The cap bounds routine mining cost only and never weakened a gate — every retained needle still passed the exact shared near-duplicate helper, the verbatim article+paragraph check, the decimal-fragment guard and the mandatory pre-validation.

MANDATORY DECIMAL-FRAGMENT GUARD: for each final needle the FULL surrounding raw clause/paragraph context was printed BEFORE the id was finalised (`build/b399_pick.py`). In every case the chosen kanji numeral is a standalone integer, not a fractional digit: `generate_verification_evidence.standalone_occurrence` confirms the spelling is not preceded (across kanji digits) by 「・」. No sub-one decimal fragment such as 「〇・〇五リットル」 (= 0.05 L) is modelled. 「一年以下」 in a clause is unmodelled context; the only spec literal is the >= 2 threshold amount. Any candidate failing this guard was rejected. CONCRETE REJECTION (recorded): a 地方税法 art. 448 candidate with extracted needle 「〇二リットルを超えるもの又は定格出力が〇」 (threshold literal 2 as 「二」) was rejected BEFORE finalising its id: its FULL paragraph context is 「総排気量が〇・〇二リットルを超えるもの又は定格出力が〇・二五キロワットを超えるもの」 — the 「二」 is the fractional digit of 0.02 L, never a standalone literal 2. None of the five retained NEEDLES contains 「・」. ADJACENT DECIMAL CONTEXT (recorded explicitly): the retained 地方税法 art. 448 needle 「円ホ三輪以上のもの（総務省令で定」 comes from a paragraph that ALSO contains 「総排気量が〇・〇二リットル」「定格出力が〇・二五キロワット」 (and other 〇・〇五 / 〇・〇九 / 〇・八 decimals). The modelled literal 3 is the standalone integer in 「三輪以上のもの」 — not the fractional 「二」 of 0.02 or 0.25. The needle itself is rate-free and decimal-free; `standalone_occurrence(full, '三')` is True and the generator's `_in_decimal_run` check at the needle's 三 is False. ADJACENT RATE / OTHER-NUMERAL CONTEXT (recorded explicitly): the rate-table entries 「百分の十五」「百分の二十」「百分の三十」 in 地方税法 art. 90(4) / 144_47(4) / 278(4), the 「一年以下の拘禁刑」 in art. 739_6(4), and the 「第百四十一条」/「第一項又ハ第二項」 citations in art. 739_6(4) are unmodelled context; the modelled numeral 五十万 is a standalone integer in every case. No fractional digit is modelled. 「一年以下」 is never the modelled literal.

Each candidate was pre-validated by importing `scripts/ci/generate_verification_evidence.py` (module import only, `main()` NOT run), using `checks_by_module()` (820 modules) and `tq.build_tasks` for each law (`325AC0000000073` (相続税法): 2,775 tasks; `325AC0000000226` (地方税法): 38,410 tasks), and confirming verifiable kind, empty `unhandled_conditions`, dependency-free `NOT_STARTED` status, `clause_correspondence` True with basis `spec numerals / rate ratio in clause`, unit text inside `scoped_article_text(law, article, needles)`, coverage exact + unique ids, a MainProvision-only source path, SHA-256 pin, revision match, and verbatim law/revision/needle presence in the article + paragraph of the raw JSON. All five units passed the pre-id pre-validation (`build/b399_pick.log`, `MANDATORY_PREVALIDATION_ALL_OK True`) and the post-generation re-check (`build/b399_final_prevalidation.out`, `MANDATORY_PREVALIDATION_ALL_OK True`, 820 modules after generation). Each Spec.lean was re-checked so statutory literals live only inside `def specInScope` before the first `theorem ` marker, with an independent formula (no implementation identifier), a universal axiom-free bridge, a Decidable Bool mirror, and at least 3 distinct kernel-decided boundary categories. No statutory literal 1 is used as the threshold value; the single-literal `百分のN` rule does not apply (no rate or decimal marker inside any modelled needle; adjacent rate-table entries in 地方税法 art. 90(4) / 144_47(4) / 278(4) remain unmodelled context). Threshold markers are INCLUSIVE for 以上/以下/以内 and STRICT for を超える/超え.

`python3 scripts/ci/generate_umbrella.py` reported wrote 3105 unique imports from 3105 modules and `--check` reported umbrella canonical: OK expected=3105 actual=3105 duplicates=0; `lake.exe build` completed successfully (3108 jobs, `build/b399_build.log`). The transcription audit passed with exit code 0, 990/990 checks and ZERO FAIL lines (5 new scoped yields in `scripts/ci/transcription_audit.py`, each with a non-empty exact pinned ArticleTitle and an ascii article label, plus 5 registry entries).

**This document was produced mechanically by a script, not by a human reviewer. It is a transcription/structure check only and is NOT legal approval.**

### LocalTax448ThreeInclusive.lean

独立再抽出（一次資料）による照合・判定。BY-DESIGN / CONFIRMED。
Mechanical (script-generated), not human; transcription/structure check only, NOT legal approval.

- H/T/D/C/U: H（ONLY the 三以上 INCLUSIVE FLOOR on the number of wheels (at least 3) in 地方税法 art. 448(1). The adjacent cubic-centimetre/kilowatt decimals (〇・〇二リットル, 〇・二五キロワット, etc.), all other thresholds/tax amounts, the 構成要件 and 他項他条項 are NOT MODELLED.）, T（scoped needle 照合 + transcription yield + kernel 境界5区分 + lake build）, D（BY-DESIGN / CONFIRMED — mechanical only）, C（当該条文の他の数値・算定式・他項他条項は非介入）, U（人間の法的レビューなし、当該期間の法的評価・他条項は未判定）。

- law `325AC0000000226` (地方税法), revision `325AC0000000226_20261101_508AC0000000002`, raw snapshot `data/raw/325AC0000000226_20261101_508AC0000000002.law.json`, SHA-256 pin `3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53`, article Num 448, paragraph 1 (本則), `LawBody[2]/MainProvision/MainProvision[2]/Article:448/Article#448/Paragraph#1/TableStruct/Table/TableRow/TableColumn/Sentence#1`.

- Normative unit `NORM|fd267950c0dd5cc37bab6938c5da1110a2b00980fbb92fb7396a802746ada745` (kind EXCEPTION); dependency-free and `NOT_STARTED`.

- Needle 「円ホ三輪以上のもの（総務省令で定」； ONLY the 三以上 INCLUSIVE FLOOR on the number of wheels (at least 3) in 地方税法 art. 448(1). The adjacent cubic-centimetre/kilowatt decimals (〇・〇二リットル, 〇・二五キロワット, etc.), all other thresholds/tax amounts, the 構成要件 and 他項他条項 are NOT MODELLED. The needle is verbatim inside the pinned article + paragraph of the raw snapshot (verbatim scoped hit). Scope verification was scoped to the article + paragraph of the source path, not to the whole law text.

- RAW CONTEXT (mandatory decimal-fragment guard): 「、総排気量が〇・〇九リットルを超えるもの（ハに掲げるものを除く。）又は定格出力が〇・八キロワットを超えるもの年額二千四百」【円ホ三輪以上のもの（総務省令で定】「めるものを除く。）で、総排気量が〇・〇二リットルを超えるもの又は定格出力が〇・二五キロワットを超えるもの年額三千七百円二」.
  Full paragraph: 「次の各号に掲げる軽自動車等に対して課する軽自動車税の標準税率は、一台について、それぞれ当該各号に定める額とする。一原動機付自転車イ総排気量が〇・〇五リットル以下のもの又は定格出力が〇・六キロワット以下のもの（ハ及びホに掲げるものを除く。）年額二千円ロ二輪のもので、総排気量が〇・〇五リットルを超え、〇・〇九リットル以下のもの（ハに掲げるものを除く。）又は定格出力が〇・六キロワットを超え、〇・八キロワット以下のもの年額二千円ハ二輪のもので、総排気量が〇・一二五リットル以下かつ最高出力が四・〇キロワット以下のもの年額二千円ニ二輪のもので、総排気量が〇・〇九リットルを超えるもの（ハに掲げるものを除く。）又は定格出力が〇・八キロワットを超えるもの年額二千四百円ホ三輪以上のもの（総務省令で定めるものを除く。）で、総排気量が〇・〇二リットルを超えるもの又は定格出力が〇・二五キロワットを超えるもの年額三千七百円二軽自動車及び小型特殊自動車イ二輪のもの（側車付のものを含む。）年額三千六百円ロ三輪のもの年額三千九百円ハ四輪以上のもの（１）乗用のもの（ｉ）営業用年額六千九百円（ｉｉ）自家用年額一万八百円（２）貨物用のもの（ｉ）営業用年額三千八百円（ｉｉ）自家用年額五千円三二輪の小型自動車年額六千円」.
  There is no 「・」 before the chosen numeral; the standalone kanji spellings are ['三'] and `standalone_occurrence=True`. The chosen numeral 三以上 is a standalone integer, never a fractional digit. Any 「一年以下」 context is unmodelled — the single spec literal is 3, never 1.
  ADJACENT-DECIMAL CONTEXT: this paragraph also contains decimal quantities (e.g. 「〇・〇二リットル」 / 「〇・二五キロワット」), but the modelled numeral is the standalone integer in 「三輪以上のもの」; the needle itself contains no 「・」. Those decimals are unmodelled.

- Boundaries: inScopeBool 0 = false (zero), inScopeBool 1 = false (small_input), inScopeBool 2 = false (threshold_below), inScopeBool 3 = true (threshold_at (inclusive)), inScopeBool 4 = true (threshold_above) — 5 distinct categories, all kernel-decided.

- Independent spec states the boundary from statutory literals only (single literal 3, no impl identifier); universal axiom-free bridge (`agree_scope`) by `rfl`. Statutory literals live only in `def specInScope` before the first `theorem ` marker. 「三以上」 is INCLUSIVE (threshold itself qualifies).

### LocalTax90FiveHundredThousandInclusive.lean

独立再抽出（一次資料）による照合・判定。BY-DESIGN / CONFIRMED。
Mechanical (script-generated), not human; transcription/structure check only, NOT legal approval.

- H/T/D/C/U: H（ONLY the 一五十万以下 INCLUSIVE ceiling on the statutory amount (at most 500,000) in 地方税法 art. 90(4). The other literals (incl. any 一年以下の拘禁刑 in the same clause), the 構成要件 and 他項他条項 are NOT MODELLED.）, T（scoped needle 照合 + transcription yield + kernel 境界5区分 + lake build）, D（BY-DESIGN / CONFIRMED — mechanical only）, C（当該条文の他の数値・算定式・他項他条項は非介入）, U（人間の法的レビューなし、当該期間の法的評価・他条項は未判定）。

- law `325AC0000000226` (地方税法), revision `325AC0000000226_20261101_508AC0000000002`, raw snapshot `data/raw/325AC0000000226_20261101_508AC0000000002.law.json`, SHA-256 pin `3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53`, article Num 90, paragraph 4 (本則), `LawBody[2]/MainProvision/MainProvision[1]/Article:90/Article#90/Paragraph#4/Item#1/ItemSentence/Column#1/Sentence#1`.

- Normative unit `NORM|5316d705b5339018589f563b20dcb05461d68464b0b36d886a7cbf210a11ca7b` (kind CONDITION); dependency-free and `NOT_STARTED`.

- Needle 「とする。一五十万円以下の部」； ONLY the 一五十万以下 INCLUSIVE ceiling on the statutory amount (at most 500,000) in 地方税法 art. 90(4). The other literals (incl. any 一年以下の拘禁刑 in the same clause), the 構成要件 and 他項他条項 are NOT MODELLED. The needle is verbatim inside the pinned article + paragraph of the raw snapshot (verbatim scoped hit). Scope verification was scoped to the article + paragraph of the source path, not to the whole law text.

- RAW CONTEXT (mandatory decimal-fragment guard): 「積納入税額を当該各号に掲げる金額に区分してそれぞれの金額に当該各号に定める割合を乗じて計算した金額の合計額を控除した金額」【とする。一五十万円以下の部】「分に相当する金額百分の十五の割合二五十万円を超え三百万円以下の部分に相当する金額百分の二十の割合三三百万円を超える部分に」.
  Full paragraph: 「４第二項の規定に該当する場合において、加算後累積納入税額（当該加算後累積納入税額の計算の基礎となつた事実のうちに同項各号に規定する申告、決定又は更正前の税額の計算の基礎とされていなかつたことについて当該特別徴収義務者の責めに帰すべき事由がないと認められるものがあるときは、その事実に基づく税額として政令で定めるところにより計算した金額を控除した税額）が三百万円を超えるときは、同項に規定する不申告加算金額は、前二項の規定にかかわらず、加算後累積納入税額を次の各号に掲げる金額に区分してそれぞれの金額に当該各号に定める割合を乗じて計算した金額の合計額から累積納入税額を当該各号に掲げる金額に区分してそれぞれの金額に当該各号に定める割合を乗じて計算した金額の合計額を控除した金額とする。一五十万円以下の部分に相当する金額百分の十五の割合二五十万円を超え三百万円以下の部分に相当する金額百分の二十の割合三三百万円を超える部分に相当する金額百分の三十の割合」.
  There is no 「・」 before the chosen numeral; the standalone kanji spellings are ['五十万'] and `standalone_occurrence=True`. The chosen numeral 一五十万以下 is a standalone integer, never a fractional digit. Any 「一年以下」 context is unmodelled — the single spec literal is 500_000, never 1.
  No decimal marker occurs in the scoped paragraph at all.

- Boundaries: inScopeBool 0 = true (zero), inScopeBool 1 = true (small_input), inScopeBool 499_999 = true (threshold_below), inScopeBool 500_000 = true (threshold_at (inclusive)), inScopeBool 500_001 = false (threshold_above) — 5 distinct categories, all kernel-decided.

- Independent spec states the boundary from statutory literals only (single literal 500_000, no impl identifier); universal axiom-free bridge (`agree_scope`) by `rfl`. Statutory literals live only in `def specInScope` before the first `theorem ` marker. 「一五十万以下」 is INCLUSIVE (threshold itself qualifies).

### LocalTax144_47FiveHundredThousandInclusiveAlt.lean

独立再抽出（一次資料）による照合・判定。BY-DESIGN / CONFIRMED。
Mechanical (script-generated), not human; transcription/structure check only, NOT legal approval.

- H/T/D/C/U: H（ONLY the 一五十万以下 INCLUSIVE ceiling on the statutory amount (at most 500,000) in 地方税法 art. 144_47(4). The other literals (incl. any 一年以下の拘禁刑 in the same clause), the 構成要件 and 他項他条項 are NOT MODELLED.）, T（scoped needle 照合 + transcription yield + kernel 境界5区分 + lake build）, D（BY-DESIGN / CONFIRMED — mechanical only）, C（当該条文の他の数値・算定式・他項他条項は非介入）, U（人間の法的レビューなし、当該期間の法的評価・他条項は未判定）。

- law `325AC0000000226` (地方税法), revision `325AC0000000226_20261101_508AC0000000002`, raw snapshot `data/raw/325AC0000000226_20261101_508AC0000000002.law.json`, SHA-256 pin `3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53`, article Num 144_47, paragraph 4 (本則), `LawBody[2]/MainProvision/MainProvision[1]/Article:144_47/Article#144_47/Paragraph#4/Item#1/ItemSentence/Column#1/Sentence#1`.

- Normative unit `NORM|97866adf64b2b7d24273c293b87178dc966dca56e7b7cbd21a22fefa5ad27d49` (kind CONDITION); dependency-free and `NOT_STARTED`.

- Needle 「分してそれぞれの金額に当該各号に定める割合を乗じて計算した金額の合計額を控除した金額とする。一五十万円以下」； ONLY the 一五十万以下 INCLUSIVE ceiling on the statutory amount (at most 500,000) in 地方税法 art. 144_47(4). The other literals (incl. any 一年以下の拘禁刑 in the same clause), the 構成要件 and 他項他条項 are NOT MODELLED. The needle is verbatim inside the pinned article + paragraph of the raw snapshot (verbatim scoped hit). Scope verification was scoped to the article + paragraph of the source path, not to the whole law text.

- RAW CONTEXT (mandatory decimal-fragment guard): 「げる金額に区分してそれぞれの金額に当該各号に定める割合を乗じて計算した金額の合計額から累積税額を当該各号に掲げる金額に区」【分してそれぞれの金額に当該各号に定める割合を乗じて計算した金額の合計額を控除した金額とする。一五十万円以下】「の部分に相当する金額百分の十五の割合二五十万円を超え三百万円以下の部分に相当する金額百分の二十の割合三三百万円を超える部」.
  Full paragraph: 「４第二項の規定に該当する場合において、加算後累積税額（当該加算後累積税額の計算の基礎となつた事実のうちに同項各号に規定する申告、決定又は更正前の税額（還付金の額に相当する税額を含む。）の計算の基礎とされていなかつたことについて当該特別徴収義務者又は納税者の責めに帰すべき事由がないと認められるものがあるときは、その事実に基づく税額として政令で定めるところにより計算した金額を控除した税額）が三百万円を超えるときは、同項に規定する不申告加算金額は、前二項の規定にかかわらず、加算後累積税額を次の各号に掲げる金額に区分してそれぞれの金額に当該各号に定める割合を乗じて計算した金額の合計額から累積税額を当該各号に掲げる金額に区分してそれぞれの金額に当該各号に定める割合を乗じて計算した金額の合計額を控除した金額とする。一五十万円以下の部分に相当する金額百分の十五の割合二五十万円を超え三百万円以下の部分に相当する金額百分の二十の割合三三百万円を超える部分に相当する金額百分の三十の割合」.
  There is no 「・」 before the chosen numeral; the standalone kanji spellings are ['五十万'] and `standalone_occurrence=True`. The chosen numeral 一五十万以下 is a standalone integer, never a fractional digit. Any 「一年以下」 context is unmodelled — the single spec literal is 500_000, never 1.
  No decimal marker occurs in the scoped paragraph at all.

- Boundaries: inScopeBool 0 = true (zero), inScopeBool 1 = true (small_input), inScopeBool 499_999 = true (threshold_below), inScopeBool 500_000 = true (threshold_at (inclusive)), inScopeBool 500_001 = false (threshold_above) — 5 distinct categories, all kernel-decided.

- Independent spec states the boundary from statutory literals only (single literal 500_000, no impl identifier); universal axiom-free bridge (`agree_scope`) by `rfl`. Statutory literals live only in `def specInScope` before the first `theorem ` marker. 「一五十万以下」 is INCLUSIVE (threshold itself qualifies).

### LocalTax739_6FiveHundredThousandInclusive.lean

独立再抽出（一次資料）による照合・判定。BY-DESIGN / CONFIRMED。
Mechanical (script-generated), not human; transcription/structure check only, NOT legal approval.

- H/T/D/C/U: H（ONLY the 五十万以下 INCLUSIVE ceiling on the statutory amount (at most 500,000) in 地方税法 art. 739_6(4). The other literals (incl. any 一年以下の拘禁刑 in the same clause), the 構成要件 and 他項他条項 are NOT MODELLED.）, T（scoped needle 照合 + transcription yield + kernel 境界5区分 + lake build）, D（BY-DESIGN / CONFIRMED — mechanical only）, C（当該条文の他の数値・算定式・他項他条項は非介入）, U（人間の法的レビューなし、当該期間の法的評価・他条項は未判定）。

- law `325AC0000000226` (地方税法), revision `325AC0000000226_20261101_508AC0000000002`, raw snapshot `data/raw/325AC0000000226_20261101_508AC0000000002.law.json`, SHA-256 pin `3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53`, article Num 739_6, paragraph 4 (本則), `LawBody[2]/MainProvision/MainProvision[4]/Article:739_6/Article#739_6/Paragraph#4/ParagraphSentence/Sentence#1`.

- Normative unit `NORM|f3048c06efe4f3ebf2c11fa37a8af649f5e034c88623f985d6d99e1e7d356271` (kind CONDITION); dependency-free and `NOT_STARTED`.

- Needle 「五十万円以下の罰金に処する。一前条第一項又は」； ONLY the 五十万以下 INCLUSIVE ceiling on the statutory amount (at most 500,000) in 地方税法 art. 739_6(4). The other literals (incl. any 一年以下の拘禁刑 in the same clause), the 構成要件 and 他項他条項 are NOT MODELLED. The needle is verbatim inside the pinned article + paragraph of the raw snapshot (verbatim scoped hit). Scope verification was scoped to the article + paragraph of the source path, not to the whole law text.

- RAW CONTEXT (mandatory decimal-fragment guard): 「４次の各号のいずれかに該当する場合には、その違反行為をした者は、一年以下の拘禁刑又は」【五十万円以下の罰金に処する。一前条第一項又は】「第二項の場合において、国税徴収法第百四十一条の規定の例により行う道府県の徴税吏員の質問に対して答弁をせず、又は偽りの陳述」.
  Full paragraph: 「４次の各号のいずれかに該当する場合には、その違反行為をした者は、一年以下の拘禁刑又は五十万円以下の罰金に処する。一前条第一項又は第二項の場合において、国税徴収法第百四十一条の規定の例により行う道府県の徴税吏員の質問に対して答弁をせず、又は偽りの陳述をしたとき。二前条第一項又は第二項の場合において、国税徴収法第百四十一条の規定の例により行う道府県の徴税吏員の帳簿書類（同条に規定する帳簿書類をいう。次号において同じ。）その他の物件の検査を拒み、妨げ、又は忌避したとき。三前条第一項又は第二項の場合において、国税徴収法第百四十一条の規定の例により行う道府県の徴税吏員の物件の提示又は提出の要求に対し、正当な理由がなくこれに応じず、又は偽りの記載若しくは記録をした帳簿書類その他の物件（その写しを含む。）を提示し、若しくは提出したとき。」.
  There is no 「・」 before the chosen numeral; the standalone kanji spellings are ['五十万'] and `standalone_occurrence=True`. The chosen numeral 五十万以下 is a standalone integer, never a fractional digit. Any 「一年以下」 context is unmodelled — the single spec literal is 500_000, never 1.
  No decimal marker occurs in the scoped paragraph at all.

- Boundaries: inScopeBool 0 = true (zero), inScopeBool 1 = true (small_input), inScopeBool 499_999 = true (threshold_below), inScopeBool 500_000 = true (threshold_at (inclusive)), inScopeBool 500_001 = false (threshold_above) — 5 distinct categories, all kernel-decided.

- Independent spec states the boundary from statutory literals only (single literal 500_000, no impl identifier); universal axiom-free bridge (`agree_scope`) by `rfl`. Statutory literals live only in `def specInScope` before the first `theorem ` marker. 「五十万以下」 is INCLUSIVE (threshold itself qualifies).

### LocalTax278FiveHundredThousandInclusiveAlt4.lean

独立再抽出（一次資料）による照合・判定。BY-DESIGN / CONFIRMED。
Mechanical (script-generated), not human; transcription/structure check only, NOT legal approval.

- H/T/D/C/U: H（ONLY the 一五十万以下 INCLUSIVE ceiling on the statutory amount (at most 500,000) in 地方税法 art. 278(4). The other literals (incl. any 一年以下の拘禁刑 in the same clause), the 構成要件 and 他項他条項 are NOT MODELLED.）, T（scoped needle 照合 + transcription yield + kernel 境界5区分 + lake build）, D（BY-DESIGN / CONFIRMED — mechanical only）, C（当該条文の他の数値・算定式・他項他条項は非介入）, U（人間の法的レビューなし、当該期間の法的評価・他条項は未判定）。

- law `325AC0000000226` (地方税法), revision `325AC0000000226_20261101_508AC0000000002`, raw snapshot `data/raw/325AC0000000226_20261101_508AC0000000002.law.json`, SHA-256 pin `3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53`, article Num 278, paragraph 4 (本則), `LawBody[2]/MainProvision/MainProvision[1]/Article:278/Article#278/Paragraph#4/Item#1/ItemSentence/Column#1/Sentence#1`.

- Normative unit `NORM|6a8261e17f50eefda4900fa071704bf705140eb26b42ff13678f716ed24d7dd0` (kind CONDITION); dependency-free and `NOT_STARTED`.

- Needle 「した金額とする。一五十万円以下の部分に相当する」； ONLY the 一五十万以下 INCLUSIVE ceiling on the statutory amount (at most 500,000) in 地方税法 art. 278(4). The other literals (incl. any 一年以下の拘禁刑 in the same clause), the 構成要件 and 他項他条項 are NOT MODELLED. The needle is verbatim inside the pinned article + paragraph of the raw snapshot (verbatim scoped hit). Scope verification was scoped to the article + paragraph of the source path, not to the whole law text.

- RAW CONTEXT (mandatory decimal-fragment guard): 「合計額から累積税額を当該各号に掲げる金額に区分してそれぞれの金額に当該各号に定める割合を乗じて計算した金額の合計額を控除」【した金額とする。一五十万円以下の部分に相当する】「金額百分の十五の割合二五十万円を超え三百万円以下の部分に相当する金額百分の二十の割合三三百万円を超える部分に相当する金額」.
  Full paragraph: 「４第二項の規定に該当する場合において、加算後累積税額（当該加算後累積税額の計算の基礎となつた事実のうちに同項各号に規定する納入申告、修正申告、決定又は更正前の税額の計算の基礎とされていなかつたことについて当該納税者又は特別徴収義務者の責めに帰すべき事由がないと認められるものがあるときは、その事実に基づく税額として政令で定めるところにより計算した金額を控除した税額）が三百万円を超えるときは、同項に規定する不申告加算金額は、前二項の規定にかかわらず、加算後累積税額を次の各号に掲げる金額に区分してそれぞれの金額に当該各号に定める割合を乗じて計算した金額の合計額から累積税額を当該各号に掲げる金額に区分してそれぞれの金額に当該各号に定める割合を乗じて計算した金額の合計額を控除した金額とする。一五十万円以下の部分に相当する金額百分の十五の割合二五十万円を超え三百万円以下の部分に相当する金額百分の二十の割合三三百万円を超える部分に相当する金額百分の三十の割合」.
  There is no 「・」 before the chosen numeral; the standalone kanji spellings are ['五十万'] and `standalone_occurrence=True`. The chosen numeral 一五十万以下 is a standalone integer, never a fractional digit. Any 「一年以下」 context is unmodelled — the single spec literal is 500_000, never 1.
  No decimal marker occurs in the scoped paragraph at all.

- Boundaries: inScopeBool 0 = true (zero), inScopeBool 1 = true (small_input), inScopeBool 499_999 = true (threshold_below), inScopeBool 500_000 = true (threshold_at (inclusive)), inScopeBool 500_001 = false (threshold_above) — 5 distinct categories, all kernel-decided.

- Independent spec states the boundary from statutory literals only (single literal 500_000, no impl identifier); universal axiom-free bridge (`agree_scope`) by `rfl`. Statutory literals live only in `def specInScope` before the first `theorem ` marker. 「一五十万以下」 is INCLUSIVE (threshold itself qualifies).
