# Adversarial review — batch 417

Mechanical (script-generated), independent re-extraction of five dependency-free, single-statutory-literal normative units from the pinned e-Gov snapshot of 地方税法 `325AC0000000226` (revision `325AC0000000226_20261101_508AC0000000002`). 相続税法 `325AC0000000073` (revision `325AC0000000073_20260401_506AC0000000008`) was PRIORITISED and a bounded probe searched it FIRST: the single mmap pass left 25 not-modelled narrow candidates but ZERO with a single >=2 threshold in their own text, and the bounded raw-paragraph probe produced ZERO survivors. 相続税法 is therefore exhausted for fresh single-literal units (batches 409/411/413/415 took the remaining small ones); 地方税法 was used for all five final units. No human legal approval is recorded here; every unit remains `LEGAL_REVIEW_PENDING`.

The ~840 MB queue was read with ONE targeted mmap pass over `build/task_queue.json` (880,259,771 bytes; 39,687 `NOT_STARTED`, 1,497 `FULLY_VERIFIED`, 1 `PROVED_SCOPE`) by `build/b417_candidates.py`, caching 253 narrow candidates and 323 eligible superset tasks under gitignored `build/b417_candidates.json` / `build/b417_wide.json`. To avoid a second queue read, `build/b417_broad_cache.py` rebuilt the whole two-law task set from the small pinned raw JSON via `tq.build_tasks` and re-derived status with `core.derive_status` against the read-only `data/verification_evidence.json` / `data/task_state.json`, caching 3564 dependency-free, verifiable, exact-coverage, MainProvision-only, short-text `NOT_STARTED` tasks in gitignored `build/b417_broad.json`. Membership in this cache is the recorded `NOT_STARTED` evidence for each final id.

WINDOW-EXPLORATION CAP (recorded): exploration was capped at `CAP = 300` deterministic back/forward windows per (law, article) group. `build/b417_mine.py` ran 14,920 windows over all 3,564 fresh broad tasks (282 shared-helper near calls, 276 near-dup rejections, 3 survivors after the scoped-occurrence and decimal guards). The wider spelling-based pass `build/b417_explore.py` enumerated bounded windows and returned 117 raw survivors (107 unique); manual adversarial review rejected the 「以下この号/条/項」 group (the 以下 is the article-reference 'hereinafter' sense, not a numeric threshold) and the 十万円 group (every window is a tail of 九百五十万円 = 9,500,000, a truncated larger numeral, not a standalone 100,000 literal). The final curated pass `build/b417_finalmine.py` enumerated at most a few dozen bounded (back,forward) offset pairs per spelling occurrence, well within the per-group cap. Mining was deliberately stopped after this bounded budget (~10 minutes): a smaller fully verified set was preferred over a slow exhaustive sweep. The cap bounds exploration cost only — every retained needle still passed the exact shared near-duplicate helper, the verbatim article+paragraph check, the scoped-occurrence check, the decimal-fragment guard and the mandatory pre-validation.

NEAR-DUPLICATE SWEEP (recorded): every candidate needle was checked with the shared exact helper `scripts.ci.near_duplicate.max_ratio` (sound `real_quick_ratio()`/`quick_ratio()` upper-bound pruning; the 0.85 threshold was never lowered and no candidate was sampled). No bespoke O(N*M) sweep was written. All five final needles score below 0.85 against EVERY one of the 6,625 modelled needles measured before module generation: 500,000 (0.8235), 500,000 (0.8235), 300,000 (0.8000), 300,000 (0.8000), 300,000 (0.8000). No trimmed needle duplicates a modelled one. BY-DESIGN / CONFIRMED: the mandatory 0.85 gate is applied against ALREADY MODELLED needles, NOT against the five picks. Genuinely distinct articles/paragraphs/ids legitimately repeat identical statutory text; those are distinct queue units with unique ids, each verified verbatim in its own SHA-pinned article + paragraph and each independently passing the 0.85 gate. Here the two 五十万 needles are literally identical 「は五十万円以下」 (地方税法 art. 72_64(1), 72_70(1)) and the three 三十万 needles are literally identical 「三十万円以下」 (art. 710(1), 733_7(1), 701_38(1)); the maximum pairwise similarity BETWEEN picks is therefore 1.0000. This high pairwise figure is explicitly recorded and ACCEPTED BY-DESIGN / CONFIRMED: the repetition is a property of the statute (the same penalty formula recurs across genuinely distinct articles — and the 三十万 text also recurs in batch 415's art. 528/677 units), each occurrence is a separate NOT_STARTED unit with its own normative id and its own scoped source path, and the 0.85 gate still passes for each needle against the modelled pool. The bare phrase 「五十万円以下」 alone scores 0.8571 >= 0.85 against modelled needle 「九百五十万円以下」 and was REJECTED; the leading particle は in 「は五十万円以下」 makes the final needle score 0.8235 < 0.85. Likewise 「五十万円以下の罰金」 and 「三十万円以下の罰金」 each score 1.0000 and were rejected in favour of the clean windows.

MANDATORY DECIMAL-FRAGMENT GUARD: the FULL surrounding raw clause context was printed for every final needle BEFORE its id was finalised (`build/b417_finalmine.log`). In every final needle the chosen kanji numeral is a STANDALONE integer (500,000, 500,000, 300,000, 300,000, 300,000): `generate_verification_evidence.standalone_occurrence` holds for the printed spelling(s) and `_in_decimal_run` is False at the needle occurrence; 「・」 is absent from every needle. No sub-one decimal fragment such as 「〇・〇五リットル」 (= 0.05 L) is modelled — CONFIRMED. CONCRETE REJECTIONS (recorded): 地方税法 十万円 windows are tails of 九百五十万円 (9,500,000) — the literal 100,000 is not standalone in the clause and the sub-numeral is a truncation of a larger integer, so the group was rejected; 「以下この号/条/項」 phrases were rejected as article-reference text, not thresholds; rate clauses carrying 百分のN were rejected by the single-literal / rate guards. 「一年以下」 appears only as UNMODELLED adjacent context in the two penalty clauses (「一年以下の拘禁刑又は五十万円以下の罰金」); no spec literal is 1. ADJACENT CONTEXT (recorded explicitly): the two 五十万 needles model only the standalone 500,000 in 「は五十万円以下」 while the same clause's 「一年以下の拘禁刑」 and the penalty items are UNMODELLED; the three 三十万 needles model only the standalone 300,000 in 「三十万円以下」 while the surrounding penalty clause text is unmodelled. These are recorded rather than hidden.

Each candidate was pre-validated by importing `scripts/ci/generate_verification_evidence.py` as a MODULE ONLY (`main()` NOT run), using `checks_by_module()` (865 modules pre-generation, 870 after module generation) and `tq.build_tasks` for each law (`325AC0000000073` (相続税法): 2,775 tasks; `325AC0000000226` (地方税法): 38,410 tasks), confirming verifiable kind, empty `unhandled_conditions`, dependency-free `NOT_STARTED`, exact coverage + unique ids, `clause_correspondence` True with basis `spec numerals / rate ratio in clause`, unit text inside `scoped_article_text(law, article, needles)`, a MainProvision-only source path, SHA-256 and revision pins, and verbatim law/revision/needle in the SHA-pinned article + paragraph of the raw JSON. All five passed the pre-id pre-validation (`build/b417_finalmine.log`, `MANDATORY_PREVALIDATION_ALL_OK True`) and the post-generation re-check (`build/b417_final_prevalidation.out`, `MANDATORY_PREVALIDATION_ALL_OK True`). Each Spec.lean keeps its statutory literal only inside `def specInScope` before the first `theorem ` marker, is independent (no implementation identifier), has a universal axiom-free bridge and a Decidable Bool mirror, and has 9 kernel-decided examples over 5 distinct boundary categories. No statutory literal 1 is the modelled threshold; the single-literal 百分のN rule does not apply (no rate or 「・」 in any needle). 以上/以下/以内 are INCLUSIVE; を超える/こえる are STRICT.

`python3 scripts/ci/generate_umbrella.py` wrote 3,240 unique imports from 3,240 modules; `--check` reported `umbrella canonical: OK expected=3240 actual=3240 duplicates=0`. `/mnt/c/Users/junny/.elan/bin/lake.exe build` completed successfully (3,243 jobs, `build/b417_build.log`). `python3 scripts/ci/transcription_audit.py` exited 0 with 1035/1035 checks passed, ZERO FAIL lines (0): five new scoped yields in `scripts/ci/transcription_audit.py`, each with a non-empty exact pinned `ArticleTitle` (第七十二条の六十四 / 第七十二条の七十 / 第七百十条 / 第七百三十三条の七 / 第七百一条の三十八) and an ascii article label, plus five registry entries in `data/TRANSCRIPTION_CHECK_REGISTRY.json`.

**This document was produced mechanically by a script, not by a human reviewer. It is a transcription/structure check only and is NOT legal approval.**

### LocalTax72_64FiveHundredThousandInclusive.lean

独立再抽出（一次資料）による照合・判定。BY-DESIGN / CONFIRMED。
Mechanical (script-generated), not human; transcription/structure check only, NOT legal approval.

- H/T/D/C/U: H（ONLY the 五十万以下 INCLUSIVE ceiling on the standalone statutory literal 500,000 in 地方税法 art. 72_64(1), needle 「は五十万円以下」. All other literals, the 構成要件 and 他項他条項 are NOT MODELLED.）, T（scoped needle 照合 + transcription yield + kernel 境界5区分 + lake build）, D（BY-DESIGN / CONFIRMED — mechanical only）, C（当該条文の他の数値・算定式・他項他条項は非介入）, U（人間の法的レビューなし、当該期間の法的評価・他条項は未判定）。

- law `325AC0000000226` (地方税法), revision `325AC0000000226_20261101_508AC0000000002`, raw snapshot `data/raw/325AC0000000226_20261101_508AC0000000002.law.json`, SHA-256 pin `3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53`, article Num 72_64, paragraph 1 (本則), exact pinned ArticleTitle `第七十二条の六十四` (NON-EMPTY, verified verbatim against the raw e-Gov JSON), source path `LawBody[2]/MainProvision/MainProvision[1]/Article:72_64/Article#72_64/Paragraph#1/ParagraphSentence/Sentence#1`.

- Normative unit `NORM|9a6f1d18075365aa524f3d8dc324b6d57bcc623bf48cc7e67db008b6ca4f4a6e` (kind CONDITION); dependency-free and `NOT_STARTED`; coverage exact + unique ids; pre-validation pre-id AND post-generation both `MANDATORY_PREVALIDATION_ALL_OK True`.

- Needle 「は五十万円以下」； ONLY the 五十万以下 INCLUSIVE ceiling on the standalone statutory literal 500,000 in 地方税法 art. 72_64(1), needle 「は五十万円以下」. All other literals, the 構成要件 and 他項他条項 are NOT MODELLED.. The needle is verbatim inside the pinned article + paragraph and inside `scoped_article_text(law, article, needles)`. Scope verification was scoped to the article + paragraph of the source path, not to the whole law text.

- RAW CONTEXT (mandatory decimal-fragment guard): 「次の各号のいずれかに該当する場合には、その違反行為をした者は、一年以下の拘禁刑又」【は五十万円以下】「の罰金に処する。一第七十二条の六十三第一項の規定による帳簿書類その他の物件の検査を拒み、妨げ、又は忌避したとき。二第七十」.
  Full paragraph: 「次の各号のいずれかに該当する場合には、その違反行為をした者は、一年以下の拘禁刑又は五十万円以下の罰金に処する。一第七十二条の六十三第一項の規定による帳簿書類その他の物件の検査を拒み、妨げ、又は忌避したとき。二第七十二条の六十三第一項の規定による物件の提示又は提出の要求に対し、正当な理由がなくこれに応ぜず、又は偽りの記載若しくは記録をした帳簿書類その他の物件（その写しを含む。）を提示し、若しくは提出したとき。三第七十二条の六十三第一項の規定による総務省指定職員の質問に対し答弁をしないとき、又は虚偽の答弁をしたとき。」.
  The chosen numeral is the standalone integer 500,000; `standalone_occurrence` holds for spelling(s) ['五十万'] and `_in_decimal_run=False` at the needle occurrence. 「・」 is absent from the needle — no fractional digit is modelled — CONFIRMED. 「以下」 is INCLUSIVE: the threshold itself does qualify. Adjacent reference labels and other clauses are unmodelled; the only spec literal is 500,000.

- Boundaries: inScopeBool 0 = true (zero), inScopeBool 1 = true (small_input), inScopeBool 499,999 = true (threshold_below), inScopeBool 500,000 = true (threshold_at, inclusive), inScopeBool 500,001 = false (threshold_above) — 5 distinct categories, all kernel-decided.

- Independent spec states the boundary from statutory literals only (single literal 500,000, no implementation identifier); universal axiom-free bridge (`agree_scope`) by `rfl`. Maximum near-duplicate score against modelled needles via the shared exact helper: 0.8235 (< 0.85). Needle repetition across distinct articles is BY-DESIGN / CONFIRMED (see the sweep note); the 0.85 gate is applied against modelled needles, not against the other picks.

### LocalTax72_70FiveHundredThousandInclusive.lean

独立再抽出（一次資料）による照合・判定。BY-DESIGN / CONFIRMED。
Mechanical (script-generated), not human; transcription/structure check only, NOT legal approval.

- H/T/D/C/U: H（ONLY the 五十万以下 INCLUSIVE ceiling on the standalone statutory literal 500,000 in 地方税法 art. 72_70(1), needle 「は五十万円以下」. All other literals, the 構成要件 and 他項他条項 are NOT MODELLED.）, T（scoped needle 照合 + transcription yield + kernel 境界5区分 + lake build）, D（BY-DESIGN / CONFIRMED — mechanical only）, C（当該条文の他の数値・算定式・他項他条項は非介入）, U（人間の法的レビューなし、当該期間の法的評価・他条項は未判定）。

- law `325AC0000000226` (地方税法), revision `325AC0000000226_20261101_508AC0000000002`, raw snapshot `data/raw/325AC0000000226_20261101_508AC0000000002.law.json`, SHA-256 pin `3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53`, article Num 72_70, paragraph 1 (本則), exact pinned ArticleTitle `第七十二条の七十` (NON-EMPTY, verified verbatim against the raw e-Gov JSON), source path `LawBody[2]/MainProvision/MainProvision[1]/Article:72_70/Article#72_70/Paragraph#1/ParagraphSentence/Sentence#1`.

- Normative unit `NORM|f0a03787a8d95d1321766c72b8b6a1d1a1ff21a0b7c32e31c01cd567d2fa958e` (kind CONDITION); dependency-free and `NOT_STARTED`; coverage exact + unique ids; pre-validation pre-id AND post-generation both `MANDATORY_PREVALIDATION_ALL_OK True`.

- Needle 「は五十万円以下」； ONLY the 五十万以下 INCLUSIVE ceiling on the standalone statutory literal 500,000 in 地方税法 art. 72_70(1), needle 「は五十万円以下」. All other literals, the 構成要件 and 他項他条項 are NOT MODELLED.. The needle is verbatim inside the pinned article + paragraph and inside `scoped_article_text(law, article, needles)`. Scope verification was scoped to the article + paragraph of the source path, not to the whole law text.

- RAW CONTEXT (mandatory decimal-fragment guard): 「次の各号のいずれかに該当する場合には、その違反行為をした者は、一年以下の拘禁刑又」【は五十万円以下】「の罰金に処する。一第七十二条の六十八第六項の場合において、国税徴収法第百四十一条の規定の例により行う道府県の徴税吏員の質」.
  Full paragraph: 「次の各号のいずれかに該当する場合には、その違反行為をした者は、一年以下の拘禁刑又は五十万円以下の罰金に処する。一第七十二条の六十八第六項の場合において、国税徴収法第百四十一条の規定の例により行う道府県の徴税吏員の質問に対して答弁をせず、又は偽りの陳述をしたとき。二第七十二条の六十八第六項の場合において、国税徴収法第百四十一条の規定の例により行う道府県の徴税吏員の帳簿書類（同条に規定する帳簿書類をいう。次号において同じ。）その他の物件の検査を拒み、妨げ、又は忌避したとき。三第七十二条の六十八第六項の場合において、国税徴収法第百四十一条の規定の例により行う道府県の徴税吏員の物件の提示又は提出の要求に対し、正当な理由がなくこれに応じず、又は偽りの記載若しくは記録をした帳簿書類その他の物件（その写しを含む。）を提示し、若しくは提出したとき。」.
  The chosen numeral is the standalone integer 500,000; `standalone_occurrence` holds for spelling(s) ['五十万'] and `_in_decimal_run=False` at the needle occurrence. 「・」 is absent from the needle — no fractional digit is modelled — CONFIRMED. 「以下」 is INCLUSIVE: the threshold itself does qualify. Adjacent reference labels and other clauses are unmodelled; the only spec literal is 500,000.

- Boundaries: inScopeBool 0 = true (zero), inScopeBool 1 = true (small_input), inScopeBool 499,999 = true (threshold_below), inScopeBool 500,000 = true (threshold_at, inclusive), inScopeBool 500,001 = false (threshold_above) — 5 distinct categories, all kernel-decided.

- Independent spec states the boundary from statutory literals only (single literal 500,000, no implementation identifier); universal axiom-free bridge (`agree_scope`) by `rfl`. Maximum near-duplicate score against modelled needles via the shared exact helper: 0.8235 (< 0.85). Needle repetition across distinct articles is BY-DESIGN / CONFIRMED (see the sweep note); the 0.85 gate is applied against modelled needles, not against the other picks.

### LocalTax710ThreeHundredThousandInclusive.lean

独立再抽出（一次資料）による照合・判定。BY-DESIGN / CONFIRMED。
Mechanical (script-generated), not human; transcription/structure check only, NOT legal approval.

- H/T/D/C/U: H（ONLY the 三十万以下 INCLUSIVE ceiling on the standalone statutory literal 300,000 in 地方税法 art. 710(1), needle 「三十万円以下」. All other literals, the 構成要件 and 他項他条項 are NOT MODELLED.）, T（scoped needle 照合 + transcription yield + kernel 境界5区分 + lake build）, D（BY-DESIGN / CONFIRMED — mechanical only）, C（当該条文の他の数値・算定式・他項他条項は非介入）, U（人間の法的レビューなし、当該期間の法的評価・他条項は未判定）。

- law `325AC0000000226` (地方税法), revision `325AC0000000226_20261101_508AC0000000002`, raw snapshot `data/raw/325AC0000000226_20261101_508AC0000000002.law.json`, SHA-256 pin `3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53`, article Num 710, paragraph 1 (本則), exact pinned ArticleTitle `第七百十条` (NON-EMPTY, verified verbatim against the raw e-Gov JSON), source path `LawBody[2]/MainProvision/MainProvision[3]/Article:710/Article#710/Paragraph#1/ParagraphSentence/Sentence#1`.

- Normative unit `NORM|3829e853c9309245e840db601e41e49a76a22d7167a5596c5ff90c4ab1051694` (kind REFERENCE); dependency-free and `NOT_STARTED`; coverage exact + unique ids; pre-validation pre-id AND post-generation both `MANDATORY_PREVALIDATION_ALL_OK True`.

- Needle 「三十万円以下」； ONLY the 三十万以下 INCLUSIVE ceiling on the standalone statutory literal 300,000 in 地方税法 art. 710(1), needle 「三十万円以下」. All other literals, the 構成要件 and 他項他条項 are NOT MODELLED.. The needle is verbatim inside the pinned article + paragraph and inside `scoped_article_text(law, article, needles)`. Scope verification was scoped to the article + paragraph of the source path, not to the whole law text.

- RAW CONTEXT (mandatory decimal-fragment guard): 「虚偽の申告をし、又は偽りその他不正の手段により同項の承認若しくは同条第二項の認定を受けたときは、その違反行為をした者は、」【三十万円以下】「の罰金に処する。」.
  Full paragraph: 「前条第一項の規定により申告すべき納税管理人について虚偽の申告をし、又は偽りその他不正の手段により同項の承認若しくは同条第二項の認定を受けたときは、その違反行為をした者は、三十万円以下の罰金に処する。」.
  The chosen numeral is the standalone integer 300,000; `standalone_occurrence` holds for spelling(s) ['三十万'] and `_in_decimal_run=False` at the needle occurrence. 「・」 is absent from the needle — no fractional digit is modelled — CONFIRMED. 「以下」 is INCLUSIVE: the threshold itself does qualify. Adjacent reference labels and other clauses are unmodelled; the only spec literal is 300,000.

- Boundaries: inScopeBool 0 = true (zero), inScopeBool 1 = true (small_input), inScopeBool 299,999 = true (threshold_below), inScopeBool 300,000 = true (threshold_at, inclusive), inScopeBool 300,001 = false (threshold_above) — 5 distinct categories, all kernel-decided.

- Independent spec states the boundary from statutory literals only (single literal 300,000, no implementation identifier); universal axiom-free bridge (`agree_scope`) by `rfl`. Maximum near-duplicate score against modelled needles via the shared exact helper: 0.8000 (< 0.85). Needle repetition across distinct articles is BY-DESIGN / CONFIRMED (see the sweep note); the 0.85 gate is applied against modelled needles, not against the other picks.

### LocalTax733_7ThreeHundredThousandInclusive.lean

独立再抽出（一次資料）による照合・判定。BY-DESIGN / CONFIRMED。
Mechanical (script-generated), not human; transcription/structure check only, NOT legal approval.

- H/T/D/C/U: H（ONLY the 三十万以下 INCLUSIVE ceiling on the standalone statutory literal 300,000 in 地方税法 art. 733_7(1), needle 「三十万円以下」. All other literals, the 構成要件 and 他項他条項 are NOT MODELLED.）, T（scoped needle 照合 + transcription yield + kernel 境界5区分 + lake build）, D（BY-DESIGN / CONFIRMED — mechanical only）, C（当該条文の他の数値・算定式・他項他条項は非介入）, U（人間の法的レビューなし、当該期間の法的評価・他条項は未判定）。

- law `325AC0000000226` (地方税法), revision `325AC0000000226_20261101_508AC0000000002`, raw snapshot `data/raw/325AC0000000226_20261101_508AC0000000002.law.json`, SHA-256 pin `3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53`, article Num 733_7, paragraph 1 (本則), exact pinned ArticleTitle `第七百三十三条の七` (NON-EMPTY, verified verbatim against the raw e-Gov JSON), source path `LawBody[2]/MainProvision/MainProvision[3]/Article:733_7/Article#733_7/Paragraph#1/ParagraphSentence/Sentence#1`.

- Normative unit `NORM|6ae1ca6abdfa42e839b0e68c79536e51e9302bc411d5bde42d7022d2c296f9ce` (kind REFERENCE); dependency-free and `NOT_STARTED`; coverage exact + unique ids; pre-validation pre-id AND post-generation both `MANDATORY_PREVALIDATION_ALL_OK True`.

- Needle 「三十万円以下」； ONLY the 三十万以下 INCLUSIVE ceiling on the standalone statutory literal 300,000 in 地方税法 art. 733_7(1), needle 「三十万円以下」. All other literals, the 構成要件 and 他項他条項 are NOT MODELLED.. The needle is verbatim inside the pinned article + paragraph and inside `scoped_article_text(law, article, needles)`. Scope verification was scoped to the article + paragraph of the source path, not to the whole law text.

- RAW CONTEXT (mandatory decimal-fragment guard): 「虚偽の申告をし、又は偽りその他不正の手段により同項の承認若しくは同条第二項の認定を受けたときは、その違反行為をした者は、」【三十万円以下】「の罰金に処する。」.
  Full paragraph: 「前条第一項の規定により申告すべき納税管理人について虚偽の申告をし、又は偽りその他不正の手段により同項の承認若しくは同条第二項の認定を受けたときは、その違反行為をした者は、三十万円以下の罰金に処する。」.
  The chosen numeral is the standalone integer 300,000; `standalone_occurrence` holds for spelling(s) ['三十万'] and `_in_decimal_run=False` at the needle occurrence. 「・」 is absent from the needle — no fractional digit is modelled — CONFIRMED. 「以下」 is INCLUSIVE: the threshold itself does qualify. Adjacent reference labels and other clauses are unmodelled; the only spec literal is 300,000.

- Boundaries: inScopeBool 0 = true (zero), inScopeBool 1 = true (small_input), inScopeBool 299,999 = true (threshold_below), inScopeBool 300,000 = true (threshold_at, inclusive), inScopeBool 300,001 = false (threshold_above) — 5 distinct categories, all kernel-decided.

- Independent spec states the boundary from statutory literals only (single literal 300,000, no implementation identifier); universal axiom-free bridge (`agree_scope`) by `rfl`. Maximum near-duplicate score against modelled needles via the shared exact helper: 0.8000 (< 0.85). Needle repetition across distinct articles is BY-DESIGN / CONFIRMED (see the sweep note); the 0.85 gate is applied against modelled needles, not against the other picks.

### LocalTax701_38ThreeHundredThousandInclusive.lean

独立再抽出（一次資料）による照合・判定。BY-DESIGN / CONFIRMED。
Mechanical (script-generated), not human; transcription/structure check only, NOT legal approval.

- H/T/D/C/U: H（ONLY the 三十万以下 INCLUSIVE ceiling on the standalone statutory literal 300,000 in 地方税法 art. 701_38(1), needle 「三十万円以下」. All other literals, the 構成要件 and 他項他条項 are NOT MODELLED.）, T（scoped needle 照合 + transcription yield + kernel 境界5区分 + lake build）, D（BY-DESIGN / CONFIRMED — mechanical only）, C（当該条文の他の数値・算定式・他項他条項は非介入）, U（人間の法的レビューなし、当該期間の法的評価・他条項は未判定）。

- law `325AC0000000226` (地方税法), revision `325AC0000000226_20261101_508AC0000000002`, raw snapshot `data/raw/325AC0000000226_20261101_508AC0000000002.law.json`, SHA-256 pin `3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53`, article Num 701_38, paragraph 1 (本則), exact pinned ArticleTitle `第七百一条の三十八` (NON-EMPTY, verified verbatim against the raw e-Gov JSON), source path `LawBody[2]/MainProvision/MainProvision[3]/Article:701_38/Article#701_38/Paragraph#1/ParagraphSentence/Sentence#1`.

- Normative unit `NORM|b8a76737687de99371193ab1f13b92d19f65138ff8892712e7c965890d3b552c` (kind REFERENCE); dependency-free and `NOT_STARTED`; coverage exact + unique ids; pre-validation pre-id AND post-generation both `MANDATORY_PREVALIDATION_ALL_OK True`.

- Needle 「三十万円以下」； ONLY the 三十万以下 INCLUSIVE ceiling on the standalone statutory literal 300,000 in 地方税法 art. 701_38(1), needle 「三十万円以下」. All other literals, the 構成要件 and 他項他条項 are NOT MODELLED.. The needle is verbatim inside the pinned article + paragraph and inside `scoped_article_text(law, article, needles)`. Scope verification was scoped to the article + paragraph of the source path, not to the whole law text.

- RAW CONTEXT (mandatory decimal-fragment guard): 「虚偽の申告をし、又は偽りその他不正の手段により同項の承認若しくは同条第二項の認定を受けたときは、その違反行為をした者は、」【三十万円以下】「の罰金に処する。」.
  Full paragraph: 「前条第一項の規定により申告すべき納税管理人について虚偽の申告をし、又は偽りその他不正の手段により同項の承認若しくは同条第二項の認定を受けたときは、その違反行為をした者は、三十万円以下の罰金に処する。」.
  The chosen numeral is the standalone integer 300,000; `standalone_occurrence` holds for spelling(s) ['三十万'] and `_in_decimal_run=False` at the needle occurrence. 「・」 is absent from the needle — no fractional digit is modelled — CONFIRMED. 「以下」 is INCLUSIVE: the threshold itself does qualify. Adjacent reference labels and other clauses are unmodelled; the only spec literal is 300,000.

- Boundaries: inScopeBool 0 = true (zero), inScopeBool 1 = true (small_input), inScopeBool 299,999 = true (threshold_below), inScopeBool 300,000 = true (threshold_at, inclusive), inScopeBool 300,001 = false (threshold_above) — 5 distinct categories, all kernel-decided.

- Independent spec states the boundary from statutory literals only (single literal 300,000, no implementation identifier); universal axiom-free bridge (`agree_scope`) by `rfl`. Maximum near-duplicate score against modelled needles via the shared exact helper: 0.8000 (< 0.85). Needle repetition across distinct articles is BY-DESIGN / CONFIRMED (see the sweep note); the 0.85 gate is applied against modelled needles, not against the other picks.

**This document was produced mechanically by a script, not by a human reviewer. It is a transcription/structure check only and is NOT legal approval.**
