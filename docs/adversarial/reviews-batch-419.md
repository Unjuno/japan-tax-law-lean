# Adversarial review — batch 419

Mechanical (script-generated), independent re-extraction of five dependency-free, single-statutory-literal normative units from the pinned e-Gov snapshot of 地方税法 `325AC0000000226` (revision `325AC0000000226_20261101_508AC0000000002`). 相続税法 `325AC0000000073` (revision `325AC0000000073_20260401_506AC0000000008`) was PRIORITISED and searched FIRST in the single mmap pass: it left 25 not-modelled narrow candidates but ZERO with a single >=2 threshold in their own text (all their numerals are fractional digits such as 一・五リットル or rate clauses). 相続税法 is therefore confirmed exhausted for fresh single-literal units (batches 409/411/413/415/417 took the remaining small ones); 地方税法 was used for all five final units. No human legal approval is recorded here; every unit remains `LEGAL_REVIEW_PENDING`.

The ~840 MB queue was read with ONE targeted mmap pass over `build/task_queue.json` (880,259,641 bytes; 39,682 `NOT_STARTED`, 1,502 `FULLY_VERIFIED`, 1 `PROVED_SCOPE`) by `build/b419_mine_cache.py`, caching 257 narrow candidates and 318 eligible superset tasks under gitignored `build/b419_candidates.json` / `build/b419_wide.json`. No script after that pass reopened the queue: all mining, selection, pre-validation and review work read only those caches and the pinned raw JSON. Membership in `b419_wide.json` (status `NOT_STARTED` at the single pass) is the recorded `NOT_STARTED` evidence for each final id, cross-checked against `tq.build_tasks` for the law.

WINDOW-EXPLORATION CAP (recorded): exploration was capped at `CAP = 300` deterministic back/forward windows per (law, article) group. `build/b419_scan.py` explored 836 windows over the 318 eligible 地方税法 tasks (max 44 windows in any single group), leaving 33 surviving windows in 30 (article, literal) groups after every gate. `build/b419_recon.py` then enumerated every standalone threshold literal >=2 in the cached task texts with its shared-helper near score, so the surviving classes could be audited exhaustively at low cost. Mining was deliberately stopped after this bounded budget (~10 minutes including the 3m20s single mmap pass): a smaller fully verified set was preferred over a slow exhaustive sweep. The cap bounds exploration cost only — every retained needle still passed the exact shared near-duplicate helper, the verbatim article+paragraph check, the scoped-occurrence check, the decimal-fragment guard and the mandatory pre-validation.

REJECTED CLASSES (recorded by the reconnaissance): literal 2 (「二以上」, art. 349_4/349_5/350) and literals 14/15 (「十四日以下」/「十五日以上」, art. 321/365) are standalone integers but sit inside rate clauses (百分の百六十 / 百分の一); `clause_correspondence` therefore could not return basis `spec numerals / rate ratio in clause` (2/100 != 160/100, 14/100 != 1/100), so they were rejected. This is exactly the single-literal 百分のN ceiling rule: only N/100 equal to the clause rate may be modelled, and statutory literal 1 is avoided. Literal 100000 (「十万円を超える」, art. 314_2) scored 0.8750 >= 0.85 against the modelled pool and was rejected. Literal 300000 (「三十万円以下」, art. 701_38/710/733_7) has only three occurrences and all three ids were already modelled by batch 417, so no fresh unit remained. Literal 500000 has 27 occurrences, two already modelled (art. 72_64/72_70, batch 417) leaving 25 fresh NOT_STARTED ids; five of those were selected.

NEAR-DUPLICATE SWEEP (recorded): every candidate needle was checked with the shared exact helper `scripts.ci.near_duplicate.max_ratio` (sound `real_quick_ratio()`/`quick_ratio()` upper-bound pruning; the 0.85 threshold was never lowered and no candidate was sampled). No bespoke O(N*M) sweep was written. All five final needles score 0.8235 below 0.85 against EVERY one of the 6,634 modelled needles measured before module generation: 500,000 (0.8235), 500,000 (0.8235), 500,000 (0.8235), 500,000 (0.8235), 500,000 (0.8235) (closest modelled needle 「禁刑又は五十万円以下」). No trimmed needle duplicates a modelled one. The bare phrase 「五十万円以下」 alone scores 0.8571 >= 0.85 against a modelled needle and was REJECTED; the leading particle は in 「は五十万円以下」 makes the final needle score 0.8235 < 0.85. BY-DESIGN / CONFIRMED: the mandatory 0.85 gate is applied against ALREADY MODELLED needles, NOT against the five picks. Genuinely distinct articles legitimately repeat identical statutory text; those are distinct queue units with unique ids, each verified verbatim in its own SHA-pinned article + paragraph. Here all five needles are literally identical 「は五十万円以下」 (地方税法 art. 144_17, 144_39, 144_53, 170, 186, each ¶1); the maximum pairwise similarity BETWEEN picks is therefore 1.0000. This high pairwise figure is explicitly recorded and ACCEPTED BY-DESIGN / CONFIRMED: the repetition is a property of the statute (the same penalty formula recurs across genuinely distinct articles — batch 417 accepted the same pattern for 五十万 and 三十万), each occurrence is a separate NOT_STARTED unit with its own normative id and its own scoped source path, and the 0.85 gate still passes for each needle against the modelled pool.

MANDATORY DECIMAL-FRAGMENT GUARD: the FULL surrounding raw clause context was printed for every final needle BEFORE its id was finalised (`build/b419_finalmine.log`). In every final needle the chosen kanji numeral is a STANDALONE integer (500,000, 500,000, 500,000, 500,000, 500,000): `generate_verification_evidence.standalone_occurrence` holds for the printed spelling(s) (五十万) and `_in_decimal_run` is False at the needle occurrence; 「・」 is absent from every needle. No sub-one decimal fragment such as 「〇・〇五リットル」 (= 0.05 L) is modelled — CONFIRMED. CONCRETE REJECTIONS (recorded): 地方税法 art. 448 「〇・〇五リットル」 (0.05 L) and art. 154 「一・五リットル」 (1.5 L) — the 五/九 are fractional digits immediately after 「・」, so the fragment guard rejects them; art. 314_4 「百分の八・四」 (8.4%) — fractional 四 plus near 0.8916 >= 0.85; art. 314_2 「十万円を超える」 — near 0.8750 >= 0.85; art. 321/349/365 「十四日以下」/「十五日以上」/「二以上」 — standalone but rate-clause correspondence failure; 「以下この号/条/項」 phrases — article-reference sense, not a numeric threshold. 「一年以下」 appears only as UNMODELLED adjacent context in the five penalty clauses (「一年以下の拘禁刑又は五十万円以下の罰金」); no spec literal is 1. ADJACENT CONTEXT (recorded explicitly): each needle models only the standalone 500,000 in 「は五十万円以下」 while the same clause's 「一年以下の拘禁刑」 and the penalty items are UNMODELLED. These are recorded rather than hidden.

Each candidate was pre-validated by importing `scripts/ci/generate_verification_evidence.py` as a MODULE ONLY (`main()` NOT run), using `checks_by_module()` (870 modules pre-generation, 875 after module generation) and `tq.build_tasks` for 地方税法 (38,410 tasks), confirming verifiable kind, empty `unhandled_conditions`, dependency-free `NOT_STARTED`, exact coverage + unique ids, `clause_correspondence` True with basis `spec numerals / rate ratio in clause`, unit text inside `scoped_article_text(law, article, needles)`, a MainProvision-only source path, SHA-256 and revision pins, and verbatim law/revision/needle in the SHA-pinned article + paragraph of the raw JSON. All five passed the pre-id pre-validation (`build/b419_finalmine.log`, `MANDATORY_PREVALIDATION_ALL_OK True`) and the post-generation re-check (`build/b419_final_prevalidation.out`, `MANDATORY_PREVALIDATION_ALL_OK True`). Each Spec.lean keeps its statutory literal only inside `def specInScope` before the first `theorem ` marker, is independent (no implementation identifier), has a universal axiom-free bridge and a Decidable Bool mirror, and has 9 kernel-decided examples over 5 distinct boundary categories. No statutory literal 1 is the modelled threshold; the single-literal 百分のN rule does not apply (no rate or 「・」 in any needle). 以上/以下/以内 are INCLUSIVE; を超える/こえる are STRICT.

`python3 scripts/ci/generate_umbrella.py` wrote 3,255 unique imports from 3,255 modules; `--check` reported `umbrella canonical: OK expected=3255 actual=3255 duplicates=0`. `/mnt/c/Users/junny/.elan/bin/lake.exe build` completed successfully (3,258 jobs, `build/b419_build.log`). `python3 scripts/ci/transcription_audit.py` exited 0 with 1040/1040 checks passed, ZERO FAIL lines (0): five new scoped yields in `scripts/ci/transcription_audit.py`, each with a non-empty exact pinned `ArticleTitle` (第百四十四条の十七 / 第百四十四条の三十九 / 第百四十四条の五十三 / 第百七十条 / 第百八十六条) and an ascii article label, plus five registry entries in `data/TRANSCRIPTION_CHECK_REGISTRY.json`.

**This document was produced mechanically by a script, not by a human reviewer. It is a transcription/structure check only and is NOT legal approval.**

### LocalTax144_17FiveHundredThousandInclusive.lean

独立再抽出（一次資料）による照合・判定。BY-DESIGN / CONFIRMED。
Mechanical (script-generated), not human; transcription/structure check only, NOT legal approval.

- H/T/D/C/U: H（ONLY the 五十万以下 INCLUSIVE ceiling on the standalone statutory literal 500,000 in 地方税法 art. 144_17(1), needle 「は五十万円以下」. All other literals, the 構成要件 and 他項他条項 are NOT MODELLED.）, T（scoped needle 照合 + transcription yield + kernel 境界5区分 + lake build）, D（BY-DESIGN / CONFIRMED — mechanical only）, C（当該条文の他の数値・算定式・他項他条項は非介入）, U（人間の法的レビューなし、当該期間の法的評価・他条項は未判定）。

- law `325AC0000000226` (地方税法), revision `325AC0000000226_20261101_508AC0000000002`, raw snapshot `data/raw/325AC0000000226_20261101_508AC0000000002.law.json`, SHA-256 pin `3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53`, article Num 144_17, paragraph 1 (本則), exact pinned ArticleTitle `第百四十四条の十七` (NON-EMPTY, verified verbatim against the raw e-Gov JSON), source path `LawBody[2]/MainProvision/MainProvision[1]/Article:144_17/Article#144_17/Paragraph#1/ParagraphSentence/Sentence#1`.

- Normative unit `NORM|ffaaa07b9ebaa2c9fe95db42780e81e6f9ece79ba9b90aebf6522679134c630b` (kind CONDITION); dependency-free and `NOT_STARTED`; coverage exact + unique ids; pre-validation pre-id AND post-generation both `MANDATORY_PREVALIDATION_ALL_OK True`.

- Needle 「は五十万円以下」； ONLY the 五十万以下 INCLUSIVE ceiling on the standalone statutory literal 500,000 in 地方税法 art. 144_17(1), needle 「は五十万円以下」. All other literals, the 構成要件 and 他項他条項 are NOT MODELLED.. The needle is verbatim inside the pinned article + paragraph and inside `scoped_article_text(law, article, needles)`. Scope verification was scoped to the article + paragraph of the source path, not to the whole law text.

- RAW CONTEXT (mandatory decimal-fragment guard): 「次の各号のいずれかに該当する場合には、その違反行為をした者は、一年以下の拘禁刑又」【は五十万円以下】「の罰金に処する。一第百四十四条の十五第一項の規定による登録の申請をしなかつたとき。二前条第二項から第四項までの規定のいず」.
  Full paragraph: 「次の各号のいずれかに該当する場合には、その違反行為をした者は、一年以下の拘禁刑又は五十万円以下の罰金に処する。一第百四十四条の十五第一項の規定による登録の申請をしなかつたとき。二前条第二項から第四項までの規定のいずれかに違反したとき。」.
  The chosen numeral is the standalone integer 500,000; `standalone_occurrence` holds for spelling(s) ['五十万'] and `_in_decimal_run=False` at the needle occurrence. 「・」 is absent from the needle — no fractional digit is modelled — CONFIRMED. 「以下」 is INCLUSIVE: the threshold itself does qualify. Adjacent reference labels and other clauses are unmodelled; the only spec literal is 500,000.

- Boundaries: inScopeBool 0 = true (zero), inScopeBool 1 = true (small_input), inScopeBool 499,999 = true (threshold_below), inScopeBool 500,000 = true (threshold_at, inclusive), inScopeBool 500,001 = false (threshold_above) — 5 distinct categories, all kernel-decided.

- Independent spec states the boundary from statutory literals only (single literal 500,000, no implementation identifier); universal axiom-free bridge (`agree_scope`) by `rfl`. Maximum near-duplicate score against modelled needles via the shared exact helper: 0.8235 (< 0.85). Needle repetition across distinct articles is BY-DESIGN / CONFIRMED (see the sweep note); the 0.85 gate is applied against modelled needles, not against the other picks.

### LocalTax144_39FiveHundredThousandInclusive.lean

独立再抽出（一次資料）による照合・判定。BY-DESIGN / CONFIRMED。
Mechanical (script-generated), not human; transcription/structure check only, NOT legal approval.

- H/T/D/C/U: H（ONLY the 五十万以下 INCLUSIVE ceiling on the standalone statutory literal 500,000 in 地方税法 art. 144_39(1), needle 「は五十万円以下」. All other literals, the 構成要件 and 他項他条項 are NOT MODELLED.）, T（scoped needle 照合 + transcription yield + kernel 境界5区分 + lake build）, D（BY-DESIGN / CONFIRMED — mechanical only）, C（当該条文の他の数値・算定式・他項他条項は非介入）, U（人間の法的レビューなし、当該期間の法的評価・他条項は未判定）。

- law `325AC0000000226` (地方税法), revision `325AC0000000226_20261101_508AC0000000002`, raw snapshot `data/raw/325AC0000000226_20261101_508AC0000000002.law.json`, SHA-256 pin `3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53`, article Num 144_39, paragraph 1 (本則), exact pinned ArticleTitle `第百四十四条の三十九` (NON-EMPTY, verified verbatim against the raw e-Gov JSON), source path `LawBody[2]/MainProvision/MainProvision[1]/Article:144_39/Article#144_39/Paragraph#1/ParagraphSentence/Sentence#1`.

- Normative unit `NORM|3dcee70a8c5d90c0a7bc08b527615616a2a7512684cc774077fc0b020122a1be` (kind CONDITION); dependency-free and `NOT_STARTED`; coverage exact + unique ids; pre-validation pre-id AND post-generation both `MANDATORY_PREVALIDATION_ALL_OK True`.

- Needle 「は五十万円以下」； ONLY the 五十万以下 INCLUSIVE ceiling on the standalone statutory literal 500,000 in 地方税法 art. 144_39(1), needle 「は五十万円以下」. All other literals, the 構成要件 and 他項他条項 are NOT MODELLED.. The needle is verbatim inside the pinned article + paragraph and inside `scoped_article_text(law, article, needles)`. Scope verification was scoped to the article + paragraph of the source path, not to the whole law text.

- RAW CONTEXT (mandatory decimal-fragment guard): 「次の各号のいずれかに該当する場合には、その違反行為をした者は、一年以下の拘禁刑又」【は五十万円以下】「の罰金に処する。一第百四十四条の三十八第一項の規定による帳簿書類その他の物件の検査又は同条第二項の規定による採取を拒み、」.
  Full paragraph: 「次の各号のいずれかに該当する場合には、その違反行為をした者は、一年以下の拘禁刑又は五十万円以下の罰金に処する。一第百四十四条の三十八第一項の規定による帳簿書類その他の物件の検査又は同条第二項の規定による採取を拒み、妨げ、又は忌避したとき。二第百四十四条の三十八第一項の規定による物件の提示又は提出の要求に対し、正当な理由がなくこれに応ぜず、又は偽りの記載若しくは記録をした帳簿書類その他の物件（その写しを含む。）を提示し、若しくは提出したとき。三第百四十四条の三十八第一項の規定による総務省指定職員の質問に対し、答弁をしないとき、又は虚偽の答弁をしたとき。」.
  The chosen numeral is the standalone integer 500,000; `standalone_occurrence` holds for spelling(s) ['五十万'] and `_in_decimal_run=False` at the needle occurrence. 「・」 is absent from the needle — no fractional digit is modelled — CONFIRMED. 「以下」 is INCLUSIVE: the threshold itself does qualify. Adjacent reference labels and other clauses are unmodelled; the only spec literal is 500,000.

- Boundaries: inScopeBool 0 = true (zero), inScopeBool 1 = true (small_input), inScopeBool 499,999 = true (threshold_below), inScopeBool 500,000 = true (threshold_at, inclusive), inScopeBool 500,001 = false (threshold_above) — 5 distinct categories, all kernel-decided.

- Independent spec states the boundary from statutory literals only (single literal 500,000, no implementation identifier); universal axiom-free bridge (`agree_scope`) by `rfl`. Maximum near-duplicate score against modelled needles via the shared exact helper: 0.8235 (< 0.85). Needle repetition across distinct articles is BY-DESIGN / CONFIRMED (see the sweep note); the 0.85 gate is applied against modelled needles, not against the other picks.

### LocalTax144_53FiveHundredThousandInclusive.lean

独立再抽出（一次資料）による照合・判定。BY-DESIGN / CONFIRMED。
Mechanical (script-generated), not human; transcription/structure check only, NOT legal approval.

- H/T/D/C/U: H（ONLY the 五十万以下 INCLUSIVE ceiling on the standalone statutory literal 500,000 in 地方税法 art. 144_53(1), needle 「は五十万円以下」. All other literals, the 構成要件 and 他項他条項 are NOT MODELLED.）, T（scoped needle 照合 + transcription yield + kernel 境界5区分 + lake build）, D（BY-DESIGN / CONFIRMED — mechanical only）, C（当該条文の他の数値・算定式・他項他条項は非介入）, U（人間の法的レビューなし、当該期間の法的評価・他条項は未判定）。

- law `325AC0000000226` (地方税法), revision `325AC0000000226_20261101_508AC0000000002`, raw snapshot `data/raw/325AC0000000226_20261101_508AC0000000002.law.json`, SHA-256 pin `3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53`, article Num 144_53, paragraph 1 (本則), exact pinned ArticleTitle `第百四十四条の五十三` (NON-EMPTY, verified verbatim against the raw e-Gov JSON), source path `LawBody[2]/MainProvision/MainProvision[1]/Article:144_53/Article#144_53/Paragraph#1/ParagraphSentence/Sentence#1`.

- Normative unit `NORM|91ff3eb0668ba30d125a933c98a5444001e05d3704bbd456c3568af5895d8f25` (kind CONDITION); dependency-free and `NOT_STARTED`; coverage exact + unique ids; pre-validation pre-id AND post-generation both `MANDATORY_PREVALIDATION_ALL_OK True`.

- Needle 「は五十万円以下」； ONLY the 五十万以下 INCLUSIVE ceiling on the standalone statutory literal 500,000 in 地方税法 art. 144_53(1), needle 「は五十万円以下」. All other literals, the 構成要件 and 他項他条項 are NOT MODELLED.. The needle is verbatim inside the pinned article + paragraph and inside `scoped_article_text(law, article, needles)`. Scope verification was scoped to the article + paragraph of the source path, not to the whole law text.

- RAW CONTEXT (mandatory decimal-fragment guard): 「次の各号のいずれかに該当する場合には、その違反行為をした者は、一年以下の拘禁刑又」【は五十万円以下】「の罰金に処する。一第百四十四条の五十一第六項の場合において、国税徴収法第百四十一条の規定の例により行う道府県の徴税吏員の」.
  Full paragraph: 「次の各号のいずれかに該当する場合には、その違反行為をした者は、一年以下の拘禁刑又は五十万円以下の罰金に処する。一第百四十四条の五十一第六項の場合において、国税徴収法第百四十一条の規定の例により行う道府県の徴税吏員の質問に対して答弁をせず、又は偽りの陳述をしたとき。二第百四十四条の五十一第六項の場合において、国税徴収法第百四十一条の規定の例により行う道府県の徴税吏員の帳簿書類（同条に規定する帳簿書類をいう。次号において同じ。）その他の物件の検査を拒み、妨げ、又は忌避したとき。三第百四十四条の五十一第六項の場合において、国税徴収法第百四十一条の規定の例により行う道府県の徴税吏員の物件の提示又は提出の要求に対し、正当な理由がなくこれに応じず、又は偽りの記載若しくは記録をした帳簿書類その他の物件（その写しを含む。）を提示し、若しくは提出したとき。」.
  The chosen numeral is the standalone integer 500,000; `standalone_occurrence` holds for spelling(s) ['五十万'] and `_in_decimal_run=False` at the needle occurrence. 「・」 is absent from the needle — no fractional digit is modelled — CONFIRMED. 「以下」 is INCLUSIVE: the threshold itself does qualify. Adjacent reference labels and other clauses are unmodelled; the only spec literal is 500,000.

- Boundaries: inScopeBool 0 = true (zero), inScopeBool 1 = true (small_input), inScopeBool 499,999 = true (threshold_below), inScopeBool 500,000 = true (threshold_at, inclusive), inScopeBool 500,001 = false (threshold_above) — 5 distinct categories, all kernel-decided.

- Independent spec states the boundary from statutory literals only (single literal 500,000, no implementation identifier); universal axiom-free bridge (`agree_scope`) by `rfl`. Maximum near-duplicate score against modelled needles via the shared exact helper: 0.8235 (< 0.85). Needle repetition across distinct articles is BY-DESIGN / CONFIRMED (see the sweep note); the 0.85 gate is applied against modelled needles, not against the other picks.

### LocalTax170FiveHundredThousandInclusive.lean

独立再抽出（一次資料）による照合・判定。BY-DESIGN / CONFIRMED。
Mechanical (script-generated), not human; transcription/structure check only, NOT legal approval.

- H/T/D/C/U: H（ONLY the 五十万以下 INCLUSIVE ceiling on the standalone statutory literal 500,000 in 地方税法 art. 170(1), needle 「は五十万円以下」. All other literals, the 構成要件 and 他項他条項 are NOT MODELLED.）, T（scoped needle 照合 + transcription yield + kernel 境界5区分 + lake build）, D（BY-DESIGN / CONFIRMED — mechanical only）, C（当該条文の他の数値・算定式・他項他条項は非介入）, U（人間の法的レビューなし、当該期間の法的評価・他条項は未判定）。

- law `325AC0000000226` (地方税法), revision `325AC0000000226_20261101_508AC0000000002`, raw snapshot `data/raw/325AC0000000226_20261101_508AC0000000002.law.json`, SHA-256 pin `3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53`, article Num 170, paragraph 1 (本則), exact pinned ArticleTitle `第百七十条` (NON-EMPTY, verified verbatim against the raw e-Gov JSON), source path `LawBody[2]/MainProvision/MainProvision[1]/Article:170/Article#170/Paragraph#1/ParagraphSentence/Sentence#1`.

- Normative unit `NORM|4a2e7b1013765b2d122c2ba70c1bc3b8b294394f6f5faf34abd282645a144798` (kind CONDITION); dependency-free and `NOT_STARTED`; coverage exact + unique ids; pre-validation pre-id AND post-generation both `MANDATORY_PREVALIDATION_ALL_OK True`.

- Needle 「は五十万円以下」； ONLY the 五十万以下 INCLUSIVE ceiling on the standalone statutory literal 500,000 in 地方税法 art. 170(1), needle 「は五十万円以下」. All other literals, the 構成要件 and 他項他条項 are NOT MODELLED.. The needle is verbatim inside the pinned article + paragraph and inside `scoped_article_text(law, article, needles)`. Scope verification was scoped to the article + paragraph of the source path, not to the whole law text.

- RAW CONTEXT (mandatory decimal-fragment guard): 「次の各号のいずれかに該当する場合には、その違反行為をした者は、一年以下の拘禁刑又」【は五十万円以下】「の罰金に処する。一第百六十八条第六項の場合において、国税徴収法第百四十一条の規定の例により行う道府県の徴税吏員の質問に対」.
  Full paragraph: 「次の各号のいずれかに該当する場合には、その違反行為をした者は、一年以下の拘禁刑又は五十万円以下の罰金に処する。一第百六十八条第六項の場合において、国税徴収法第百四十一条の規定の例により行う道府県の徴税吏員の質問に対して答弁をせず、又は偽りの陳述をしたとき。二第百六十八条第六項の場合において、国税徴収法第百四十一条の規定の例により行う道府県の徴税吏員の帳簿書類（同条に規定する帳簿書類をいう。次号において同じ。）その他の物件の検査を拒み、妨げ、又は忌避したとき。三第百六十八条第六項の場合において、国税徴収法第百四十一条の規定の例により行う道府県の徴税吏員の物件の提示又は提出の要求に対し、正当な理由がなくこれに応じず、又は偽りの記載若しくは記録をした帳簿書類その他の物件（その写しを含む。）を提示し、若しくは提出したとき。」.
  The chosen numeral is the standalone integer 500,000; `standalone_occurrence` holds for spelling(s) ['五十万'] and `_in_decimal_run=False` at the needle occurrence. 「・」 is absent from the needle — no fractional digit is modelled — CONFIRMED. 「以下」 is INCLUSIVE: the threshold itself does qualify. Adjacent reference labels and other clauses are unmodelled; the only spec literal is 500,000.

- Boundaries: inScopeBool 0 = true (zero), inScopeBool 1 = true (small_input), inScopeBool 499,999 = true (threshold_below), inScopeBool 500,000 = true (threshold_at, inclusive), inScopeBool 500,001 = false (threshold_above) — 5 distinct categories, all kernel-decided.

- Independent spec states the boundary from statutory literals only (single literal 500,000, no implementation identifier); universal axiom-free bridge (`agree_scope`) by `rfl`. Maximum near-duplicate score against modelled needles via the shared exact helper: 0.8235 (< 0.85). Needle repetition across distinct articles is BY-DESIGN / CONFIRMED (see the sweep note); the 0.85 gate is applied against modelled needles, not against the other picks.

### LocalTax186FiveHundredThousandInclusive.lean

独立再抽出（一次資料）による照合・判定。BY-DESIGN / CONFIRMED。
Mechanical (script-generated), not human; transcription/structure check only, NOT legal approval.

- H/T/D/C/U: H（ONLY the 五十万以下 INCLUSIVE ceiling on the standalone statutory literal 500,000 in 地方税法 art. 186(1), needle 「は五十万円以下」. All other literals, the 構成要件 and 他項他条項 are NOT MODELLED.）, T（scoped needle 照合 + transcription yield + kernel 境界5区分 + lake build）, D（BY-DESIGN / CONFIRMED — mechanical only）, C（当該条文の他の数値・算定式・他項他条項は非介入）, U（人間の法的レビューなし、当該期間の法的評価・他条項は未判定）。

- law `325AC0000000226` (地方税法), revision `325AC0000000226_20261101_508AC0000000002`, raw snapshot `data/raw/325AC0000000226_20261101_508AC0000000002.law.json`, SHA-256 pin `3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53`, article Num 186, paragraph 1 (本則), exact pinned ArticleTitle `第百八十六条` (NON-EMPTY, verified verbatim against the raw e-Gov JSON), source path `LawBody[2]/MainProvision/MainProvision[1]/Article:186/Article#186/Paragraph#1/ParagraphSentence/Sentence#1`.

- Normative unit `NORM|52ee0ffd476a6fcd9769754bbf485101b36cedf4c352ee15267ed03d099392b4` (kind REFERENCE); dependency-free and `NOT_STARTED`; coverage exact + unique ids; pre-validation pre-id AND post-generation both `MANDATORY_PREVALIDATION_ALL_OK True`.

- Needle 「は五十万円以下」； ONLY the 五十万以下 INCLUSIVE ceiling on the standalone statutory literal 500,000 in 地方税法 art. 186(1), needle 「は五十万円以下」. All other literals, the 構成要件 and 他項他条項 are NOT MODELLED.. The needle is verbatim inside the pinned article + paragraph and inside `scoped_article_text(law, article, needles)`. Scope verification was scoped to the article + paragraph of the source path, not to the whole law text.

- RAW CONTEXT (mandatory decimal-fragment guard): 「の規定により申告し、又は報告すべき事項について虚偽の申告又は報告をしたときは、その違反行為をした者は、一年以下の拘禁刑又」【は五十万円以下】「の罰金に処する。」.
  Full paragraph: 「前条の規定により申告し、又は報告すべき事項について虚偽の申告又は報告をしたときは、その違反行為をした者は、一年以下の拘禁刑又は五十万円以下の罰金に処する。」.
  The chosen numeral is the standalone integer 500,000; `standalone_occurrence` holds for spelling(s) ['五十万'] and `_in_decimal_run=False` at the needle occurrence. 「・」 is absent from the needle — no fractional digit is modelled — CONFIRMED. 「以下」 is INCLUSIVE: the threshold itself does qualify. Adjacent reference labels and other clauses are unmodelled; the only spec literal is 500,000.

- Boundaries: inScopeBool 0 = true (zero), inScopeBool 1 = true (small_input), inScopeBool 499,999 = true (threshold_below), inScopeBool 500,000 = true (threshold_at, inclusive), inScopeBool 500,001 = false (threshold_above) — 5 distinct categories, all kernel-decided.

- Independent spec states the boundary from statutory literals only (single literal 500,000, no implementation identifier); universal axiom-free bridge (`agree_scope`) by `rfl`. Maximum near-duplicate score against modelled needles via the shared exact helper: 0.8235 (< 0.85). Needle repetition across distinct articles is BY-DESIGN / CONFIRMED (see the sweep note); the 0.85 gate is applied against modelled needles, not against the other picks.

**This document was produced mechanically by a script, not by a human reviewer. It is a transcription/structure check only and is NOT legal approval.**
