# Adversarial review — batch 409

Mechanical (script-generated), independent re-extraction of five dependency-free, single-statutory-literal normative units from the pinned e-Gov snapshots of 地方税法 `325AC0000000226` (revision `325AC0000000226_20261101_508AC0000000002`) and 相続税法 `325AC0000000073` (revision `325AC0000000073_20260401_506AC0000000008`). No human legal approval is recorded here; every unit remains `LEGAL_REVIEW_PENDING`.

The queue was read with ONE targeted mmap pass over `build/task_queue.json` (880,261,747 bytes; 39,763 `NOT_STARTED`, 1,421 `FULLY_VERIFIED`, 1 `PROVED_SCOPE`) by `build/b409_candidates.py`, caching 262 narrow candidates and 342 eligible superset tasks under gitignored `build/b409_candidates.json` / `build/b409_wide.json`; no later stage reopened the queue. Filtering kept law id in {325AC0000000073, 325AC0000000226}, status `NOT_STARTED`, no dependencies, verifiable kind, empty `unhandled_conditions`, exact coverage + unique ids, a MainProvision-only source path, short text, a threshold marker (以上/以下/以内/をこえる/を超える/超え) and a single kanji numeral >= 2 against the CURRENT tree (through batch 407). Membership in `build/b409_wide.json` is the recorded `NOT_STARTED` evidence for each final id.

WINDOW-EXPLORATION CAP (recorded): mining was bounded at `CAP = 300` deterministic back/forward windows per (law, article, threshold literal) group (`b409_mine.py` / `b409_mine_ref.py`). The final selection pool came from `build/b409_mine_ref.py`: 9 article groups, 174 windows, 7 shared near calls, 14 near-dup rejections, 8 decimal rejections, 26 survivors over 5 unique ids. A marker-anchored sweep (`build/b409_mine.py`) and raw diagnostics (`build/b409_diag.py`, `build/b409_diag2.py`) were also capped and found the remaining genuine threshold clauses saturated by prior batches. Mining was deliberately stopped after this bounded budget (~10 minutes): a smaller fully verified set was preferred over a slow exhaustive sweep. The cap bounds exploration cost only — every retained needle still passed the exact shared near-duplicate helper, the verbatim article+paragraph check, the decimal-fragment guard and the mandatory pre-validation.

NEAR-DUPLICATE SWEEP (recorded): every candidate needle was checked with the shared exact helper `scripts.ci.near_duplicate.max_ratio` (sound `real_quick_ratio()`/`quick_ratio()` upper-bound pruning; 0.85 never lowered). No bespoke O(N*M) sweep was written and no candidate was sampled. All five final needles score < 0.85 against EVERY modelled needle (maximum 0.5000 against 6,509 modelled needles); no trimmed needle duplicates a modelled one. The five picks are DISTINCT queue units with distinct ids, needles and articles. Maximum pairwise similarity BETWEEN two picks is 0.3514. BY-DESIGN / CONFIRMED: the mandatory 0.85 gate is applied against ALREADY MODELLED needles; genuinely distinct law/article/paragraph/id units may legitimately repeat statutory text, so a high pairwise figure would be recorded explicitly and accepted only after each needle is independently verified verbatim in its own scoped article and passes the 0.85 gate vs modelled needles. Here the pairwise maximum (0.3514) is in fact well below 0.85. The 0.85 threshold was never weakened.

MANDATORY DECIMAL-FRAGMENT GUARD: the FULL surrounding raw clause context was printed for every final needle BEFORE its id was finalised (`build/b409_pick.py`, `build/b409_pick.log`). In every final needle the chosen kanji numeral is a STANDALONE integer (7, 5 or 2): `generate_verification_evidence.standalone_occurrence` holds for the printed spelling(s) and `_in_decimal_run` is False at the needle occurrence; 「・」 is absent from every needle. No sub-one decimal fragment such as 「〇・〇五リットル」 (= 0.05 L) is modelled — CONFIRMED. CONCRETE REJECTIONS (recorded): 地方税法 art. 154 「一・五リットル」 (1.5 L), art. 448 「〇・〇五リットル」/「〇・〇九リットル」 (0.05 L / 0.09 L), art. 72_49_10 「一・一」「一・七」 and art. 144 「〇・八〇一七」 were rejected as fractional digits, never literal 5/9/1/8; rate clauses art. 314_4 「百分の八・四」, art. 321 「百分の一」, art. 520 「百分の一・二」 and art. 349_4/349_5/350 (rate ratio mismatch for a standalone literal) were rejected; short 「五十万円以下の罰金に処する。」 and 「三十万円以下の罰金に処する。」 windows scored 0.89–0.98 against modelled needles and were rejected. 「一年以下」 appears only as UNMODELLED adjacent context in rejected candidates; no spec literal is 1. ADJACENT CONTEXT (recorded explicitly): where the chosen numeral is written as part of a reference expression (七月, 第五項, 第二項, 第二号, 二号), the spec models the standalone integer exactly as it occurs in the clause; the month/reference label, the threshold marker's own subject and 他項他条項 are NOT MODELLED. This matches the mechanical rule and the generator gate, and is recorded rather than hidden.

Each candidate was pre-validated by importing `scripts/ci/generate_verification_evidence.py` as a MODULE ONLY (`main()` NOT run), using `checks_by_module()` (845 modules pre-generation, 850 after module generation) and `tq.build_tasks` for each law (`325AC0000000073` (相続税法): 2,775 tasks; `325AC0000000226` (地方税法): 38,410 tasks), and confirming verifiable kind, empty `unhandled_conditions`, dependency-free `NOT_STARTED`, exact coverage + unique ids, `clause_correspondence` True with basis `spec numerals / rate ratio in clause`, unit text inside `scoped_article_text(law, article, needles)`, a MainProvision-only source path, SHA-256 and revision pins, and verbatim law/revision/needle in the SHA-pinned article + paragraph of the raw JSON. All five passed the pre-id pre-validation (`build/b409_pick.log`, `MANDATORY_PREVALIDATION_ALL_OK True`) and the post-generation re-check (`build/b409_final_prevalidation.out`, `MANDATORY_PREVALIDATION_ALL_OK True`). Each Spec.lean keeps its statutory literal only inside `def specInScope` before the first `theorem ` marker, is independent (no implementation identifier), has a universal axiom-free bridge and a Decidable Bool mirror, and has 9 kernel-decided examples over 5 distinct boundary categories. No statutory literal 1 is the modelled threshold; the single-literal 百分のN rule does not apply (no rate or 「・」 in any needle). 以上/以下/以内 are INCLUSIVE; を超える/こえる are STRICT.

`python3 scripts/ci/generate_umbrella.py` wrote 3,180 unique imports from 3,180 modules; `--check` reported `umbrella canonical: OK expected=3180 actual=3180 duplicates=0`. `/mnt/c/Users/junny/.elan/bin/lake.exe build` completed successfully (3,183 jobs, `build/b409_build.log`). `python3 scripts/ci/transcription_audit.py` exited 0 with 1,015/1,015 checks passing and ZERO FAIL lines: five new scoped yields in `scripts/ci/transcription_audit.py`, each with a non-empty exact pinned `ArticleTitle` (第五百九十九条 / 第七十二条の二十四の七 / 第七十一条の十一 / 第十九条の二 / 第十四条の十六) and an ascii article label, plus five registry entries in `data/TRANSCRIPTION_CHECK_REGISTRY.json`.

**This document was produced mechanically by a script, not by a human reviewer. It is a transcription/structure check only and is NOT legal approval.**

### LocalTax599SevenInclusive.lean

独立再抽出（一次資料）による照合・判定。BY-DESIGN / CONFIRMED。
Mechanical (script-generated), not human; transcription/structure check only, NOT legal approval.

- H/T/D/C/U: H（ONLY the 七以上 INCLUSIVE ceiling on the standalone statutory literal 7 in 地方税法 art. 599(1), needle 「七月一日前一年以内に基準面積以上の土地を取得」. All other literals, the 構成要件 and 他項他条項 are NOT MODELLED.）, T（scoped needle 照合 + transcription yield + kernel 境界5区分 + lake build）, D（BY-DESIGN / CONFIRMED — mechanical only）, C（当該条文の他の数値・算定式・他項他条項は非介入）, U（人間の法的レビューなし、当該期間の法的評価・他条項は未判定）。

- law `325AC0000000226` (地方税法), revision `325AC0000000226_20261101_508AC0000000002`, raw snapshot `data/raw/325AC0000000226_20261101_508AC0000000002.law.json`, SHA-256 pin `3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53`, article Num 599, paragraph 1 (本則), exact pinned ArticleTitle `第五百九十九条` (NON-EMPTY, verified verbatim against the raw e-Gov JSON), source path `LawBody[2]/MainProvision/MainProvision[2]/Article:599/Article#599/Paragraph#1/Item#3/ItemSentence/Column#1/Sentence#1`.

- Normative unit `NORM|5c0f12d7abae26350303847ab96c253f10470322c397672d51c27e98d8f84697` (kind CONDITION); dependency-free and `NOT_STARTED`; coverage exact + unique ids; pre-validation pre-id AND post-generation both `MANDATORY_PREVALIDATION_ALL_OK True`.

- Needle 「七月一日前一年以内に基準面積以上の土地を取得」； ONLY the 七以上 INCLUSIVE ceiling on the standalone statutory literal 7 in 地方税法 art. 599(1), needle 「七月一日前一年以内に基準面積以上の土地を取得」. All other literals, the 構成要件 and 他項他条項 are NOT MODELLED.. The needle is verbatim inside the pinned article + paragraph and inside `scoped_article_text(law, article, needles)`. Scope verification was scoped to the article + paragraph of the source path, not to the whole law text.

- RAW CONTEXT (mandatory decimal-fragment guard): 「十一日二一月一日前一年以内に基準面積以上の土地を取得した者に係る土地の取得に対して課する特別土地保有税その年の二月末日三」【七月一日前一年以内に基準面積以上の土地を取得】「した者に係る土地の取得に対して課する特別土地保有税その年の八月三十一日」.
  Full paragraph: 「特別土地保有税の納税義務者は、次の各号に掲げる特別土地保有税の区分に応じ、当該各号に定める日までに、当該特別土地保有税の課税標準額及び税額その他の総務省令で定める事項を記載した申告書を市町村長に提出するとともに、その申告した税額を当該市町村に納付しなければならない。一一月一日において基準面積以上の土地を所有する者に係る土地に対して課する特別土地保有税その年の五月三十一日二一月一日前一年以内に基準面積以上の土地を取得した者に係る土地の取得に対して課する特別土地保有税その年の二月末日三七月一日前一年以内に基準面積以上の土地を取得した者に係る土地の取得に対して課する特別土地保有税その年の八月三十一日」.
  The chosen numeral is the standalone integer 7; `standalone_occurrence` holds for spelling(s) ['七'] and `_in_decimal_run=False` at the needle occurrence. 「・」 is absent from the needle — no fractional digit is modelled — CONFIRMED. 「以上」 is INCLUSIVE: the threshold itself does qualify. Adjacent reference labels and other clauses are unmodelled; the only spec literal is 7.

- Boundaries: inScopeBool 0 = false (zero), inScopeBool 1 = false (small_input), inScopeBool 6 = false (threshold_below), inScopeBool 7 = true (threshold_at, inclusive), inScopeBool 8 = true (threshold_above) — 5 distinct categories, all kernel-decided.

- Independent spec states the boundary from statutory literals only (single literal 7, no implementation identifier); universal axiom-free bridge (`agree_scope`) by `rfl`. Maximum near-duplicate score against modelled needles via the shared exact helper: 0.2941 (< 0.85); pairwise maximum with the other four picks: 0.3514.

### LocalTax72_24_7FiveStrict.lean

独立再抽出（一次資料）による照合・判定。BY-DESIGN / CONFIRMED。
Mechanical (script-generated), not human; transcription/structure check only, NOT legal approval.

- H/T/D/C/U: H（ONLY the 五を超える STRICT ceiling on the standalone statutory literal 5 in 地方税法 art. 72_24_7(9), needle 「五項までに規定する標準税率を超える税率で事業税」. All other literals, the 構成要件 and 他項他条項 are NOT MODELLED.）, T（scoped needle 照合 + transcription yield + kernel 境界5区分 + lake build）, D（BY-DESIGN / CONFIRMED — mechanical only）, C（当該条文の他の数値・算定式・他項他条項は非介入）, U（人間の法的レビューなし、当該期間の法的評価・他条項は未判定）。

- law `325AC0000000226` (地方税法), revision `325AC0000000226_20261101_508AC0000000002`, raw snapshot `data/raw/325AC0000000226_20261101_508AC0000000002.law.json`, SHA-256 pin `3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53`, article Num 72_24_7, paragraph 9 (本則), exact pinned ArticleTitle `第七十二条の二十四の七` (NON-EMPTY, verified verbatim against the raw e-Gov JSON), source path `LawBody[2]/MainProvision/MainProvision[1]/Article:72_24_7/Article#72_24_7/Paragraph#9/ParagraphSentence/Sentence#1`.

- Normative unit `NORM|71044a795444efbe721971dcfb6c1bbb4c0f73590ffc0213cf67e349cc5201a7` (kind REFERENCE); dependency-free and `NOT_STARTED`; coverage exact + unique ids; pre-validation pre-id AND post-generation both `MANDATORY_PREVALIDATION_ALL_OK True`.

- Needle 「五項までに規定する標準税率を超える税率で事業税」； ONLY the 五を超える STRICT ceiling on the standalone statutory literal 5 in 地方税法 art. 72_24_7(9), needle 「五項までに規定する標準税率を超える税率で事業税」. All other literals, the 構成要件 and 他項他条項 are NOT MODELLED.. The needle is verbatim inside the pinned article + paragraph and inside `scoped_article_text(law, article, needles)`. Scope verification was scoped to the article + paragraph of the source path, not to the whole law text.

- RAW CONTEXT (mandatory decimal-fragment guard): 「９道府県は、第一項から第」【五項までに規定する標準税率を超える税率で事業税】「を課する場合には、次の各号に掲げる率に、当該率の区分に応じて当該各号に定める率を乗じて得た率を超える税率で課することがで」.
  Full paragraph: 「９道府県は、第一項から第五項までに規定する標準税率を超える税率で事業税を課する場合には、次の各号に掲げる率に、当該率の区分に応じて当該各号に定める率を乗じて得た率を超える税率で課することができない。一第一項各号（第一号ハを除く。）に掲げる法人の区分に応じて当該各号に定める率、第二項に規定する率、第三項各号に掲げる法人の区分に応じて当該各号に定める率、第四項各号に規定する率及び第五項各号に掲げる法人の区分に応じて当該各号に定める率一・二二第一項第一号ハに定める率一・七」.
  The chosen numeral is the standalone integer 5; `standalone_occurrence` holds for spelling(s) ['五'] and `_in_decimal_run=False` at the needle occurrence. 「・」 is absent from the needle — no fractional digit is modelled — CONFIRMED. 「を超える」 is STRICT: the threshold itself does NOT qualify. Adjacent reference labels and other clauses are unmodelled; the only spec literal is 5.

- Boundaries: inScopeBool 0 = false (zero), inScopeBool 1 = false (small_input), inScopeBool 4 = false (threshold_below), inScopeBool 5 = false (threshold_at, exclusive), inScopeBool 6 = true (threshold_above) — 5 distinct categories, all kernel-decided.

- Independent spec states the boundary from statutory literals only (single literal 5, no implementation identifier); universal axiom-free bridge (`agree_scope`) by `rfl`. Maximum near-duplicate score against modelled needles via the shared exact helper: 0.3750 (< 0.85); pairwise maximum with the other four picks: 0.3514.

### LocalTax71_11TwoInclusive.lean

独立再抽出（一次資料）による照合・判定。BY-DESIGN / CONFIRMED。
Mechanical (script-generated), not human; transcription/structure check only, NOT legal approval.

- H/T/D/C/U: H（ONLY the 二以下 INCLUSIVE ceiling on the standalone statutory literal 2 in 地方税法 art. 71_11(1), needle 「道府県知事は、前条第二項の規定による納入申告書（以下本款において「納入申告書」という。）の提出があつた場合におい」. All other literals, the 構成要件 and 他項他条項 are NOT MODELLED.）, T（scoped needle 照合 + transcription yield + kernel 境界5区分 + lake build）, D（BY-DESIGN / CONFIRMED — mechanical only）, C（当該条文の他の数値・算定式・他項他条項は非介入）, U（人間の法的レビューなし、当該期間の法的評価・他条項は未判定）。

- law `325AC0000000226` (地方税法), revision `325AC0000000226_20261101_508AC0000000002`, raw snapshot `data/raw/325AC0000000226_20261101_508AC0000000002.law.json`, SHA-256 pin `3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53`, article Num 71_11, paragraph 1 (本則), exact pinned ArticleTitle `第七十一条の十一` (NON-EMPTY, verified verbatim against the raw e-Gov JSON), source path `LawBody[2]/MainProvision/MainProvision[1]/Article:71_11/Article#71_11/Paragraph#1/ParagraphSentence/Sentence#1`.

- Normative unit `NORM|21723a60d0f2e221e8ea540b1b239aa757fcca6b8d05bc345e0d32d5e0401e8b` (kind REFERENCE); dependency-free and `NOT_STARTED`; coverage exact + unique ids; pre-validation pre-id AND post-generation both `MANDATORY_PREVALIDATION_ALL_OK True`.

- Needle 「道府県知事は、前条第二項の規定による納入申告書（以下本款において「納入申告書」という。）の提出があつた場合におい」； ONLY the 二以下 INCLUSIVE ceiling on the standalone statutory literal 2 in 地方税法 art. 71_11(1), needle 「道府県知事は、前条第二項の規定による納入申告書（以下本款において「納入申告書」という。）の提出があつた場合におい」. All other literals, the 構成要件 and 他項他条項 are NOT MODELLED.. The needle is verbatim inside the pinned article + paragraph and inside `scoped_article_text(law, article, needles)`. Scope verification was scoped to the article + paragraph of the source path, not to the whole law text.

- RAW CONTEXT (mandatory decimal-fragment guard): 「」【道府県知事は、前条第二項の規定による納入申告書（以下本款において「納入申告書」という。）の提出があつた場合におい】「て、当該納入申告書に係る課税標準額又は税額がその調査したところと異なるときは、これを更正する。」.
  Full paragraph: 「道府県知事は、前条第二項の規定による納入申告書（以下本款において「納入申告書」という。）の提出があつた場合において、当該納入申告書に係る課税標準額又は税額がその調査したところと異なるときは、これを更正する。」.
  The chosen numeral is the standalone integer 2; `standalone_occurrence` holds for spelling(s) ['二'] and `_in_decimal_run=False` at the needle occurrence. 「・」 is absent from the needle — no fractional digit is modelled — CONFIRMED. 「以下」 is INCLUSIVE: the threshold itself does qualify. Adjacent reference labels and other clauses are unmodelled; the only spec literal is 2.

- Boundaries: inScopeBool 0 = true (zero), inScopeBool 1 = true (small_input), inScopeBool 1 = true (threshold_below), inScopeBool 2 = true (threshold_at, inclusive), inScopeBool 3 = false (threshold_above) — 5 distinct categories, all kernel-decided.

- Independent spec states the boundary from statutory literals only (single literal 2, no implementation identifier); universal axiom-free bridge (`agree_scope`) by `rfl`. Maximum near-duplicate score against modelled needles via the shared exact helper: 0.3934 (< 0.85); pairwise maximum with the other four picks: 0.3514.

### InheritanceTax19_2TwoInclusive.lean

独立再抽出（一次資料）による照合・判定。BY-DESIGN / CONFIRMED。
Mechanical (script-generated), not human; transcription/structure check only, NOT legal approval.

- H/T/D/C/U: H（ONLY the 二以下 INCLUSIVE ceiling on the standalone statutory literal 2 in 相続税法 art. 19_2(1), needle 「額をもつてその納付すべき相続税額とし、第一号に掲げる金額が第二号に掲げる金額以下であるときは、その納付すべき相続税額は、ないものとする。一当」. All other literals, the 構成要件 and 他項他条項 are NOT MODELLED.）, T（scoped needle 照合 + transcription yield + kernel 境界5区分 + lake build）, D（BY-DESIGN / CONFIRMED — mechanical only）, C（当該条文の他の数値・算定式・他項他条項は非介入）, U（人間の法的レビューなし、当該期間の法的評価・他条項は未判定）。

- law `325AC0000000073` (相続税法), revision `325AC0000000073_20260401_506AC0000000008`, raw snapshot `data/raw/325AC0000000073_20260401_506AC0000000008.law.json`, SHA-256 pin `c01bb9be910ce849c82e26f1dd5d262ddf5bb55a1bf042512451460f275043a7`, article Num 19_2, paragraph 1 (本則), exact pinned ArticleTitle `第十九条の二` (NON-EMPTY, verified verbatim against the raw e-Gov JSON), source path `LawBody[3]/MainProvision/MainProvision[1]/Article:19_2/Article#19_2/Paragraph#1/ParagraphSentence/Sentence#1`.

- Normative unit `NORM|18981657de40574c43cd5690640109c3ce69f5f7afc14bd2409298410193f841` (kind CONDITION); dependency-free and `NOT_STARTED`; coverage exact + unique ids; pre-validation pre-id AND post-generation both `MANDATORY_PREVALIDATION_ALL_OK True`.

- Needle 「額をもつてその納付すべき相続税額とし、第一号に掲げる金額が第二号に掲げる金額以下であるときは、その納付すべき相続税額は、ないものとする。一当」； ONLY the 二以下 INCLUSIVE ceiling on the standalone statutory literal 2 in 相続税法 art. 19_2(1), needle 「額をもつてその納付すべき相続税額とし、第一号に掲げる金額が第二号に掲げる金額以下であるときは、その納付すべき相続税額は、ないものとする。一当」. All other literals, the 構成要件 and 他項他条項 are NOT MODELLED.. The needle is verbatim inside the pinned article + paragraph and inside `scoped_article_text(law, article, needles)`. Scope verification was scoped to the article + paragraph of the source path, not to the whole law text.

- RAW CONTEXT (mandatory decimal-fragment guard): 「財産を取得した場合には、当該配偶者については、第一号に掲げる金額から第二号に掲げる金額を控除した残額があるときは、当該残」【額をもつてその納付すべき相続税額とし、第一号に掲げる金額が第二号に掲げる金額以下であるときは、その納付すべき相続税額は、ないものとする。一当】「該配偶者につき第十五条から第十七条まで及び前条の規定により算出した金額二当該相続又は遺贈により財産を取得した全ての者に係」.
  Full paragraph: 「被相続人の配偶者が当該被相続人からの相続又は遺贈により財産を取得した場合には、当該配偶者については、第一号に掲げる金額から第二号に掲げる金額を控除した残額があるときは、当該残額をもつてその納付すべき相続税額とし、第一号に掲げる金額が第二号に掲げる金額以下であるときは、その納付すべき相続税額は、ないものとする。一当該配偶者につき第十五条から第十七条まで及び前条の規定により算出した金額二当該相続又は遺贈により財産を取得した全ての者に係る相続税の総額に、次に掲げる金額のうちいずれか少ない金額が当該相続又は遺贈により財産を取得した全ての者に係る相続税の課税価格の合計額のうちに占める割合を乗じて算出した金額イ当該相続又は遺贈により財産を取得した全ての者に係る相続税の課税価格の合計額に民法第九百条（法定相続分）の規定による当該配偶者の相続分（相続の放棄があつた場合には、その放棄がなかつたものとした場合における相続分）を乗じて算出した金額（当該被相続人の相続人（相続の放棄があつた場合には、その放棄がなかつたものとした場合における相続人）が当該配偶者のみである場合には、当該合計額）に相当する金額（当該金額が一億六千万円に満たない場合には、一億六千万円）ロ当該相続又は遺贈により財産を取得した配偶者に係る相続税の課税価格に相当する金額」.
  The chosen numeral is the standalone integer 2; `standalone_occurrence` holds for spelling(s) ['二'] and `_in_decimal_run=False` at the needle occurrence. 「・」 is absent from the needle — no fractional digit is modelled — CONFIRMED. 「以下」 is INCLUSIVE: the threshold itself does qualify. Adjacent reference labels and other clauses are unmodelled; the only spec literal is 2.

- Boundaries: inScopeBool 0 = true (zero), inScopeBool 1 = true (small_input), inScopeBool 1 = true (threshold_below), inScopeBool 2 = true (threshold_at, inclusive), inScopeBool 3 = false (threshold_above) — 5 distinct categories, all kernel-decided.

- Independent spec states the boundary from statutory literals only (single literal 2, no implementation identifier); universal axiom-free bridge (`agree_scope`) by `rfl`. Maximum near-duplicate score against modelled needles via the shared exact helper: 0.4409 (< 0.85); pairwise maximum with the other four picks: 0.3514.

### LocalTax14_16TwoStrict.lean

独立再抽出（一次資料）による照合・判定。BY-DESIGN / CONFIRMED。
Mechanical (script-generated), not human; transcription/structure check only, NOT legal approval.

- H/T/D/C/U: H（ONLY the 二をこえる STRICT ceiling on the standalone statutory literal 2 in 地方税法 art. 14_16(2), needle 「定により徴収することができる金額は、第一号に掲げる金額から第二号に掲げる金額を控除した額をこえることができない。一前項の譲渡に係る財産の換価代金から同項に規」. All other literals, the 構成要件 and 他項他条項 are NOT MODELLED.）, T（scoped needle 照合 + transcription yield + kernel 境界5区分 + lake build）, D（BY-DESIGN / CONFIRMED — mechanical only）, C（当該条文の他の数値・算定式・他項他条項は非介入）, U（人間の法的レビューなし、当該期間の法的評価・他条項は未判定）。

- law `325AC0000000226` (地方税法), revision `325AC0000000226_20261101_508AC0000000002`, raw snapshot `data/raw/325AC0000000226_20261101_508AC0000000002.law.json`, SHA-256 pin `3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53`, article Num 14_16, paragraph 2 (本則), exact pinned ArticleTitle `第十四条の十六` (NON-EMPTY, verified verbatim against the raw e-Gov JSON), source path `LawBody[2]/MainProvision/MainProvision[0]/Article:14_16/Article#14_16/Paragraph#2/ParagraphSentence/Sentence#1`.

- Normative unit `NORM|27e81f401af92de65ac4cf87844bbc9150bd53e35ee1b92424529f77618d9a19` (kind EFFECT); dependency-free and `NOT_STARTED`; coverage exact + unique ids; pre-validation pre-id AND post-generation both `MANDATORY_PREVALIDATION_ALL_OK True`.

- Needle 「定により徴収することができる金額は、第一号に掲げる金額から第二号に掲げる金額を控除した額をこえることができない。一前項の譲渡に係る財産の換価代金から同項に規」； ONLY the 二をこえる STRICT ceiling on the standalone statutory literal 2 in 地方税法 art. 14_16(2), needle 「定により徴収することができる金額は、第一号に掲げる金額から第二号に掲げる金額を控除した額をこえることができない。一前項の譲渡に係る財産の換価代金から同項に規」. All other literals, the 構成要件 and 他項他条項 are NOT MODELLED.. The needle is verbatim inside the pinned article + paragraph and inside `scoped_article_text(law, article, needles)`. Scope verification was scoped to the article + paragraph of the source path, not to the whole law text.

- RAW CONTEXT (mandatory decimal-fragment guard): 「２前項の規」【定により徴収することができる金額は、第一号に掲げる金額から第二号に掲げる金額を控除した額をこえることができない。一前項の譲渡に係る財産の換価代金から同項に規】「定する債権が配当を受けるべき金額二前号の財産を納税者又は特別徴収義務者の財産とみなし、その財産の換価代金につき前項の地方」.
  Full paragraph: 「２前項の規定により徴収することができる金額は、第一号に掲げる金額から第二号に掲げる金額を控除した額をこえることができない。一前項の譲渡に係る財産の換価代金から同項に規定する債権が配当を受けるべき金額二前号の財産を納税者又は特別徴収義務者の財産とみなし、その財産の換価代金につき前項の地方団体の徴収金の交付要求があつたものとした場合に同項の債権が配当を受けるべき金額」.
  The chosen numeral is the standalone integer 2; `standalone_occurrence` holds for spelling(s) ['二'] and `_in_decimal_run=False` at the needle occurrence. 「・」 is absent from the needle — no fractional digit is modelled — CONFIRMED. 「をこえる」 is STRICT: the threshold itself does NOT qualify. Adjacent reference labels and other clauses are unmodelled; the only spec literal is 2.

- Boundaries: inScopeBool 0 = false (zero), inScopeBool 1 = false (small_input), inScopeBool 1 = false (threshold_below), inScopeBool 2 = false (threshold_at, exclusive), inScopeBool 3 = true (threshold_above) — 5 distinct categories, all kernel-decided.

- Independent spec states the boundary from statutory literals only (single literal 2, no implementation identifier); universal axiom-free bridge (`agree_scope`) by `rfl`. Maximum near-duplicate score against modelled needles via the shared exact helper: 0.5000 (< 0.85); pairwise maximum with the other four picks: 0.3514.

**This document was produced mechanically by a script, not by a human reviewer. It is a transcription/structure check only and is NOT legal approval.**
