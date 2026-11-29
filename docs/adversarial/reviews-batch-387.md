# Adversarial review — batch 387

Mechanical (script-generated), independent re-extraction of five dependency-free, single-statutory-literal normative units from the pinned e-Gov snapshots of 地方税法 revision `325AC0000000226_20261101_508AC0000000002` (and 相続税法 `325AC0000000073` where eligible). No human legal approval is recorded here; every unit remains `LEGAL_REVIEW_PENDING`.

The queue was scanned with ONE mmap pass over `build/task_queue.json` (880,263,749 bytes; 39840 `NOT_STARTED` records). 296 narrow candidates and 410 eligible superset tasks were cached under gitignored `build/batch387_candidates.json` / `build/batch387_wide.json`; no later stage reopened the queue. Filtering kept law id in {325AC0000000073, 325AC0000000226}, status `NOT_STARTED`, no dependencies, verifiable kind, empty `unhandled_conditions`, exact coverage + unique ids, a MainProvision-only source path, short scoped text, a threshold marker (以上 / 以下 / 超え / 以内 / をこえ) and a single kanji numeral >= 2. The caches were built against the CURRENT tree (through batch 385), so already-modelled ids and needles were excluded.

The miner processed every wide-cache task against the pinned raw JSON and cached 140 verbatim needles with 122 difflib survivors below 0.85 (`build/batch387_passed.json`). The five finalised units are distinct queue units with distinct ids, distinct needles and distinct articles. difflib near-duplicate sweeps against all modelled needles (shared exact helper `scripts.ci.near_duplicate.max_ratio`, sound upper-bound pruning) and pairwise among the five picks are < 0.85 in every case (maximum pairwise ratio 0.4); identical trimmed needles were rejected.

NEAR-DUPLICATE SWEEP OPTIMISATION (recorded): every candidate needle was checked with the shared exact helper `max_ratio`, which uses the guaranteed upper bounds `real_quick_ratio()` and `quick_ratio()` before `ratio()`. No candidate was sampled: all 140 mined needles were checked; the 0.85 threshold was never lowered and the decimal-fragment context check was never skipped. Exact ratios were recomputed for the five final picks and for every pair among them.

MANDATORY DECIMAL-FRAGMENT GUARD: for each final needle the FULL surrounding raw clause/paragraph context was printed BEFORE the id was finalised (`build/batch387_pick.py`). In every case the chosen kanji numeral is a standalone integer, not a fractional digit: `generate_verification_evidence.standalone_occurrence` confirms the spelling is not preceded (across kanji digits) by 「・」. No sub-one decimal fragment such as 「〇・〇五リットル」 (= 0.05 L) is modelled. 「一年以下」 in a clause is unmodelled context; the only spec literal is the >= 2 threshold amount. Any candidate failing this guard was rejected.

Each candidate was pre-validated by importing `scripts/ci/generate_verification_evidence.py` (module import only, `main()` NOT run), using `checks_by_module()` (790 modules) and `tq.build_tasks` for each law (`325AC0000000073` (相続税法): 2,775 tasks; `325AC0000000226` (地方税法): 38,410 tasks), and confirming verifiable kind, empty `unhandled_conditions`, dependency-free `NOT_STARTED` status, `clause_correspondence` True with basis `spec numerals / rate ratio in clause`, unit text inside `scoped_article_text(law, article, needles)`, coverage exact + unique ids, a MainProvision-only source path, SHA-256 pin, revision match, and verbatim law/revision/needle presence in the article + paragraph of the raw JSON. All five units passed the pre-id pre-validation (`build/batch387_pick.log`, `MANDATORY_PREVALIDATION_ALL_OK True`) and the post-generation re-check (`build/batch387_final_prevalidation.out`, `MANDATORY_PREVALIDATION_ALL_OK True`). Each Spec.lean was re-checked so statutory literals live only inside `def specInScope` before the first `theorem ` marker, with an independent formula (no implementation identifier), a universal axiom-free bridge, a Decidable Bool mirror, and at least 3 distinct kernel-decided boundary categories. No statutory literal 1 is used as the threshold value; the single-literal `百分のN` rule does not apply (no rate or decimal marker in any needle). Threshold markers are INCLUSIVE for 以上/以下/以内 and STRICT for を超える/超え.

`python3 scripts/ci/generate_umbrella.py` reported wrote 3015 unique imports from 3015 modules and `--check` reported umbrella canonical: OK expected=3015 actual=3015 duplicates=0; `lake.exe build` completed successfully (3018 jobs, `build/batch387_build.log`). The transcription audit passed with exit code 0 (5 new scoped yields in `scripts/ci/transcription_audit.py` and 5 registry entries).

**This document was produced mechanically by a script, not by a human reviewer. It is a transcription/structure check only and is NOT legal approval.**

### LocalTax72_39_2OneMillionInclusive.lean

独立再抽出（一次資料）による照合・判定。BY-DESIGN / CONFIRMED。
Mechanical (script-generated), not human; transcription/structure check only, NOT legal approval.

- H/T/D/C/U: H（ONLY the 百万以下 INCLUSIVE ceiling on the statutory amount (at most 1,000,000) in 地方税法 art. 72_39_2(2). The other literals (incl. any 一年以下の拘禁刑 in the same clause), the 構成要件 and 他項他条項 are NOT MODELLED.）, T（scoped needle 照合 + transcription yield + kernel 境界5区分 + lake build）, D（BY-DESIGN / CONFIRMED — mechanical only）, C（当該条文の他の数値・算定式・他項他条項は非介入）, U（人間の法的レビューなし、当該期間の法的評価・他条項は未判定）。

- law `325AC0000000226` (地方税法), revision `325AC0000000226_20261101_508AC0000000002`, raw snapshot `data/raw/325AC0000000226_20261101_508AC0000000002.law.json`, SHA-256 pin `3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53`, article Num 72_39_2, paragraph 2 (本則), `LawBody[2]/MainProvision/MainProvision[1]/Article:72_39_2/Article#72_39_2/Paragraph#2/ParagraphSentence/Sentence#2`.

- Normative unit `NORM|8069077b18ab0ce7ac61ef8cad9b4af748b2d0df9248f79d270616b944955424` (kind EXCEPTION); dependency-free and `NOT_STARTED`.

- Needle 「百万円以下である場合、その猶予の期」； ONLY the 百万以下 INCLUSIVE ceiling on the statutory amount (at most 1,000,000) in 地方税法 art. 72_39_2(2). The other literals (incl. any 一年以下の拘禁刑 in the same clause), the 構成要件 and 他項他条項 are NOT MODELLED. The needle is verbatim inside the pinned article + paragraph of the raw snapshot (verbatim scoped hit). Scope verification was scoped to the article + paragraph of the source path, not to the whole law text.

- RAW CONTEXT (mandatory decimal-fragment guard): 「当する担保で第十六条第一項各号に掲げるものを、政令で定めるところにより徴さなければならない。ただし、その猶予に係る税額が」【百万円以下である場合、その猶予の期】「間が三月以内である場合又は担保を徴することができない特別の事情がある場合は、この限りでない。」.
  Full paragraph: 「２道府県知事は、前項の規定による徴収の猶予（以下この条において「徴収の猶予」という。）をする場合には、その猶予に係る金額に相当する担保で第十六条第一項各号に掲げるものを、政令で定めるところにより徴さなければならない。ただし、その猶予に係る税額が百万円以下である場合、その猶予の期間が三月以内である場合又は担保を徴することができない特別の事情がある場合は、この限りでない。」.
  There is no 「・」 before the chosen numeral; the standalone kanji spellings are ['百万'] and `standalone_occurrence=True`. The chosen numeral 百万以下 is a standalone integer, never a fractional digit. Any 「一年以下」 context is unmodelled — the single spec literal is 1_000_000, never 1.

- Boundaries: inScopeBool 0 = true (zero), inScopeBool 1 = true (small_input), inScopeBool 999_999 = true (threshold_below), inScopeBool 1_000_000 = true (threshold_at (inclusive)), inScopeBool 1_000_001 = false (threshold_above) — 5 distinct categories, all kernel-decided.

- Independent spec states the boundary from statutory literals only (single literal 1_000_000, no impl identifier); universal axiom-free bridge (`agree_scope`) by `rfl`. Statutory literals live only in `def specInScope` before the first `theorem ` marker. 「百万以下」 is INCLUSIVE (threshold itself qualifies).

### LocalTax701_7OneMillionStrict.lean

独立再抽出（一次資料）による照合・判定。BY-DESIGN / CONFIRMED。
Mechanical (script-generated), not human; transcription/structure check only, NOT legal approval.

- H/T/D/C/U: H（ONLY the 百万を超える STRICT ceiling on the statutory amount (at most 1,000,000) in 地方税法 art. 701_7(2). The other literals (incl. any 一年以下の拘禁刑 in the same clause), the 構成要件 and 他項他条項 are NOT MODELLED.）, T（scoped needle 照合 + transcription yield + kernel 境界5区分 + lake build）, D（BY-DESIGN / CONFIRMED — mechanical only）, C（当該条文の他の数値・算定式・他項他条項は非介入）, U（人間の法的レビューなし、当該期間の法的評価・他条項は未判定）。

- law `325AC0000000226` (地方税法), revision `325AC0000000226_20261101_508AC0000000002`, raw snapshot `data/raw/325AC0000000226_20261101_508AC0000000002.law.json`, SHA-256 pin `3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53`, article Num 701_7, paragraph 2 (本則), `LawBody[2]/MainProvision/MainProvision[3]/Article:701_7/Article#701_7/Paragraph#2/ParagraphSentence/Sentence#1`.

- Normative unit `NORM|58dccdca08121da0ad13f7b05932a579c8c3546b50d996018a2c4496498af762` (kind EXCEPTION); dependency-free and `NOT_STARTED`.

- Needle 「百万円を超える額でその納入しなかつた金」； ONLY the 百万を超える STRICT ceiling on the statutory amount (at most 1,000,000) in 地方税法 art. 701_7(2). The other literals (incl. any 一年以下の拘禁刑 in the same clause), the 構成要件 and 他項他条項 are NOT MODELLED. The needle is verbatim inside the pinned article + paragraph of the raw snapshot (verbatim scoped hit). Scope verification was scoped to the article + paragraph of the source path, not to the whole law text.

- RAW CONTEXT (mandatory decimal-fragment guard): 「２前項の納入しなかつた金額が百万円を超える場合には、情状により、同項の罰金の額は、同項の規定にかかわらず、」【百万円を超える額でその納入しなかつた金】「額に相当する額以下の額とすることができる。」.
  Full paragraph: 「２前項の納入しなかつた金額が百万円を超える場合には、情状により、同項の罰金の額は、同項の規定にかかわらず、百万円を超える額でその納入しなかつた金額に相当する額以下の額とすることができる。」.
  There is no 「・」 before the chosen numeral; the standalone kanji spellings are ['百万'] and `standalone_occurrence=True`. The chosen numeral 百万を超える is a standalone integer, never a fractional digit. Any 「一年以下」 context is unmodelled — the single spec literal is 1_000_000, never 1.

- Boundaries: inScopeBool 0 = false (zero), inScopeBool 1 = false (small_input), inScopeBool 999_999 = false (threshold_below), inScopeBool 1_000_000 = false (threshold_at (exclusive)), inScopeBool 1_000_001 = true (threshold_above) — 5 distinct categories, all kernel-decided.

- Independent spec states the boundary from statutory literals only (single literal 1_000_000, no impl identifier); universal axiom-free bridge (`agree_scope`) by `rfl`. Statutory literals live only in `def specInScope` before the first `theorem ` marker. 「百万を超える」 is STRICT (threshold itself does not qualify).

### LocalTax72_49_3TenMillionStrict.lean

独立再抽出（一次資料）による照合・判定。BY-DESIGN / CONFIRMED。
Mechanical (script-generated), not human; transcription/structure check only, NOT legal approval.

- H/T/D/C/U: H（ONLY the 千万を超える STRICT ceiling on the statutory amount (at most 10,000,000) in 地方税法 art. 72_49_3(2). The other literals (incl. any 一年以下の拘禁刑 in the same clause), the 構成要件 and 他項他条項 are NOT MODELLED.）, T（scoped needle 照合 + transcription yield + kernel 境界5区分 + lake build）, D（BY-DESIGN / CONFIRMED — mechanical only）, C（当該条文の他の数値・算定式・他項他条項は非介入）, U（人間の法的レビューなし、当該期間の法的評価・他条項は未判定）。

- law `325AC0000000226` (地方税法), revision `325AC0000000226_20261101_508AC0000000002`, raw snapshot `data/raw/325AC0000000226_20261101_508AC0000000002.law.json`, SHA-256 pin `3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53`, article Num 72_49_3, paragraph 2 (本則), `LawBody[2]/MainProvision/MainProvision[1]/Article:72_49_3/Article#72_49_3/Paragraph#2/ParagraphSentence/Sentence#1`.

- Normative unit `NORM|0689448bf2d1d0afc3d869fc0626f890e910d72db1d39f4185b54ecd5c4549a8` (kind EXCEPTION); dependency-free and `NOT_STARTED`.

- Needle 「千万円を超える額でその免れた税額に相当する額以下の額とすることができる。」； ONLY the 千万を超える STRICT ceiling on the statutory amount (at most 10,000,000) in 地方税法 art. 72_49_3(2). The other literals (incl. any 一年以下の拘禁刑 in the same clause), the 構成要件 and 他項他条項 are NOT MODELLED. The needle is verbatim inside the pinned article + paragraph of the raw snapshot (verbatim scoped hit). Scope verification was scoped to the article + paragraph of the source path, not to the whole law text.

- RAW CONTEXT (mandatory decimal-fragment guard): 「２前項の免れた税額が千万円を超える場合には、情状により、同項の罰金の額は、同項の規定にかかわらず、」【千万円を超える額でその免れた税額に相当する額以下の額とすることができる。】「」.
  Full paragraph: 「２前項の免れた税額が千万円を超える場合には、情状により、同項の罰金の額は、同項の規定にかかわらず、千万円を超える額でその免れた税額に相当する額以下の額とすることができる。」.
  There is no 「・」 before the chosen numeral; the standalone kanji spellings are ['千万'] and `standalone_occurrence=True`. The chosen numeral 千万を超える is a standalone integer, never a fractional digit. Any 「一年以下」 context is unmodelled — the single spec literal is 10_000_000, never 1.

- Boundaries: inScopeBool 0 = false (zero), inScopeBool 1 = false (small_input), inScopeBool 9_999_999 = false (threshold_below), inScopeBool 10_000_000 = false (threshold_at (exclusive)), inScopeBool 10_000_001 = true (threshold_above) — 5 distinct categories, all kernel-decided.

- Independent spec states the boundary from statutory literals only (single literal 10_000_000, no impl identifier); universal axiom-free bridge (`agree_scope`) by `rfl`. Statutory literals live only in `def specInScope` before the first `theorem ` marker. 「千万を超える」 is STRICT (threshold itself does not qualify).

### LocalTax700_57ThreeHundredThousandInclusive.lean

独立再抽出（一次資料）による照合・判定。BY-DESIGN / CONFIRMED。
Mechanical (script-generated), not human; transcription/structure check only, NOT legal approval.

- H/T/D/C/U: H（ONLY the 三十万以下 INCLUSIVE ceiling on the statutory amount (at most 300,000) in 地方税法 art. 700_57(1). The other literals (incl. any 一年以下の拘禁刑 in the same clause), the 構成要件 and 他項他条項 are NOT MODELLED.）, T（scoped needle 照合 + transcription yield + kernel 境界5区分 + lake build）, D（BY-DESIGN / CONFIRMED — mechanical only）, C（当該条文の他の数値・算定式・他項他条項は非介入）, U（人間の法的レビューなし、当該期間の法的評価・他条項は未判定）。

- law `325AC0000000226` (地方税法), revision `325AC0000000226_20261101_508AC0000000002`, raw snapshot `data/raw/325AC0000000226_20261101_508AC0000000002.law.json`, SHA-256 pin `3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53`, article Num 700_57, paragraph 1 (本則), `LawBody[2]/MainProvision/MainProvision[3]/Article:700_57/Article#700_57/Paragraph#1/ParagraphSentence/Sentence#1`.

- Normative unit `NORM|48255cca84ff55ec82cdd53498e297b5c5e841b0750527461eaa492e014174a1` (kind REFERENCE); dependency-free and `NOT_STARTED`.

- Needle 「について虚偽の申告又は報告をしたときは、その違反行為をした者は、三十万円以下」； ONLY the 三十万以下 INCLUSIVE ceiling on the statutory amount (at most 300,000) in 地方税法 art. 700_57(1). The other literals (incl. any 一年以下の拘禁刑 in the same clause), the 構成要件 and 他項他条項 are NOT MODELLED. The needle is verbatim inside the pinned article + paragraph of the raw snapshot (verbatim scoped hit). Scope verification was scoped to the article + paragraph of the source path, not to the whole law text.

- RAW CONTEXT (mandatory decimal-fragment guard): 「前条の規定により申告し、又は報告すべき事項」【について虚偽の申告又は報告をしたときは、その違反行為をした者は、三十万円以下】「の罰金に処する。」.
  Full paragraph: 「前条の規定により申告し、又は報告すべき事項について虚偽の申告又は報告をしたときは、その違反行為をした者は、三十万円以下の罰金に処する。」.
  There is no 「・」 before the chosen numeral; the standalone kanji spellings are ['三十万'] and `standalone_occurrence=True`. The chosen numeral 三十万以下 is a standalone integer, never a fractional digit. Any 「一年以下」 context is unmodelled — the single spec literal is 300_000, never 1.

- Boundaries: inScopeBool 0 = true (zero), inScopeBool 1 = true (small_input), inScopeBool 299_999 = true (threshold_below), inScopeBool 300_000 = true (threshold_at (inclusive)), inScopeBool 300_001 = false (threshold_above) — 5 distinct categories, all kernel-decided.

- Independent spec states the boundary from statutory literals only (single literal 300_000, no impl identifier); universal axiom-free bridge (`agree_scope`) by `rfl`. Statutory literals live only in `def specInScope` before the first `theorem ` marker. 「三十万以下」 is INCLUSIVE (threshold itself qualifies).

### LocalTax314_2TwentyFourMillionInclusive.lean

独立再抽出（一次資料）による照合・判定。BY-DESIGN / CONFIRMED。
Mechanical (script-generated), not human; transcription/structure check only, NOT legal approval.

- H/T/D/C/U: H（ONLY the 二千四百万以下 INCLUSIVE ceiling on the statutory amount (at most 24,000,000) in 地方税法 art. 314_2(2). The other literals (incl. any 一年以下の拘禁刑 in the same clause), the 構成要件 and 他項他条項 are NOT MODELLED.）, T（scoped needle 照合 + transcription yield + kernel 境界5区分 + lake build）, D（BY-DESIGN / CONFIRMED — mechanical only）, C（当該条文の他の数値・算定式・他項他条項は非介入）, U（人間の法的レビューなし、当該期間の法的評価・他条項は未判定）。

- law `325AC0000000226` (地方税法), revision `325AC0000000226_20261101_508AC0000000002`, raw snapshot `data/raw/325AC0000000226_20261101_508AC0000000002.law.json`, SHA-256 pin `3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53`, article Num 314_2, paragraph 2 (本則), `LawBody[2]/MainProvision/MainProvision[2]/Article:314_2/Article#314_2/Paragraph#2/Item#1/ItemSentence/Column#1/Sentence#1`.

- Normative unit `NORM|e06d0de058ca0e7f8375abcf5ee0e697038cfb570323b560c14daadb3ac29745` (kind CONDITION); dependency-free and `NOT_STARTED`.

- Needle 「の合計所得金額が二千四百万円以下」； ONLY the 二千四百万以下 INCLUSIVE ceiling on the statutory amount (at most 24,000,000) in 地方税法 art. 314_2(2). The other literals (incl. any 一年以下の拘禁刑 in the same clause), the 構成要件 and 他項他条項 are NOT MODELLED. The needle is verbatim inside the pinned article + paragraph of the raw snapshot (verbatim scoped hit). Scope verification was scoped to the article + paragraph of the source path, not to the whole law text.

- RAW CONTEXT (mandatory decimal-fragment guard): 「又は山林所得金額から、次の各号に掲げる場合の区分に応じ、当該各号に定める金額を控除するものとする。一当該納税義務者の前年」【の合計所得金額が二千四百万円以下】「である場合四十三万円二当該納税義務者の前年の合計所得金額が二千四百万円を超え二千四百五十万円以下である場合二十九万円三当」.
  Full paragraph: 「２市町村は、前年の合計所得金額が二千五百万円以下である所得割の納税義務者については、その者の前年の所得について算定した総所得金額、退職所得金額又は山林所得金額から、次の各号に掲げる場合の区分に応じ、当該各号に定める金額を控除するものとする。一当該納税義務者の前年の合計所得金額が二千四百万円以下である場合四十三万円二当該納税義務者の前年の合計所得金額が二千四百万円を超え二千四百五十万円以下である場合二十九万円三当該納税義務者の前年の合計所得金額が二千四百五十万円を超え二千五百万円以下である場合十五万円」.
  There is no 「・」 before the chosen numeral; the standalone kanji spellings are ['二千四百万'] and `standalone_occurrence=True`. The chosen numeral 二千四百万以下 is a standalone integer, never a fractional digit. Any 「一年以下」 context is unmodelled — the single spec literal is 24_000_000, never 1.

- Boundaries: inScopeBool 0 = true (zero), inScopeBool 1 = true (small_input), inScopeBool 23_999_999 = true (threshold_below), inScopeBool 24_000_000 = true (threshold_at (inclusive)), inScopeBool 24_000_001 = false (threshold_above) — 5 distinct categories, all kernel-decided.

- Independent spec states the boundary from statutory literals only (single literal 24_000_000, no impl identifier); universal axiom-free bridge (`agree_scope`) by `rfl`. Statutory literals live only in `def specInScope` before the first `theorem ` marker. 「二千四百万以下」 is INCLUSIVE (threshold itself qualifies).
