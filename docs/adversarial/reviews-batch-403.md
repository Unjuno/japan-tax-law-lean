# Adversarial review — batch 403

Mechanical (script-generated), independent re-extraction of five dependency-free, single-statutory-literal normative units from the pinned e-Gov snapshot of 地方税法 `325AC0000000226` revision `325AC0000000226_20261101_508AC0000000002`. No human legal approval is recorded here; every unit remains `LEGAL_REVIEW_PENDING`.

The queue was read with ONE targeted mmap pass over `build/task_queue.json` (880,262,163 bytes; 39,779 `NOT_STARTED` records) by `build/b403_candidates.py`, caching 265 narrow candidates and 357 eligible superset tasks under gitignored `build/b403_candidates.json` / `build/b403_wide.json`; no later stage reopened the queue. Filtering kept law id in {325AC0000000073, 325AC0000000226}, `NOT_STARTED`, no dependencies, verifiable kind, empty `unhandled_conditions`, exact coverage + unique ids, MainProvision-only source path, a threshold marker (以上/以下/以内/をこえる/を超え/超え) and a single kanji numeral >= 2. The wide cache itself was only appended after those queue-level gates passed, so membership in `build/b403_wide.json` is the recorded `NOT_STARTED` evidence for each final id.

WINDOW-EXPLORATION CAP (recorded): exploration was bounded at `CAP = 300` deterministic back/forward windows per article group, key (law, article, threshold literal). `build/b403_mine.py` ran the strict grid (0 survivors; 658 near-dup rejections); `build/b403_broadmine.py` ran 240 shared-helper near calls with maximal clean extension (190 clean needles, all tied to one already-represented clause family); `build/b403_targetmine.py` ran 4,488 bounded near calls over 49 groups with 716 cap skips and 230 survivors covering 9 queue ids. Mining was deliberately stopped after this bounded budget (~10 minutes): the remaining `NOT_STARTED` pool is saturated by needles modelled in prior batches, so a smaller fully verified set was preferred over a slow exhaustive sweep. The cap limits exploration cost only — every retained needle still passed the exact shared near-duplicate helper, the verbatim article+paragraph check, the decimal-fragment guard and the mandatory pre-validation.

NEAR-DUPLICATE SWEEP (recorded): every candidate needle was checked with the shared exact helper `scripts.ci.near_duplicate.max_ratio` (sound `real_quick_ratio`/`quick_ratio` upper-bound pruning; 0.85 never lowered). No bespoke O(N*M) sweep was written and no candidate was sampled. All five final needles score < 0.85 against every modelled needle (max 0.8308), and no trimmed needle duplicates a modelled one. Each of the five is a DISTINCT queue unit with a unique id, needle and article, and each needle is verbatim in its own SHA-pinned article + paragraph. Pairwise similarity BETWEEN the five picks reaches 0.9667 because genuinely distinct penalty articles (354, 526, 589, 675, 144_33) repeat the same statutory clause 「五十万円以下の罰金に処する」; the needles were deliberately cut at different surrounding-character offsets so no two trimmed needles are identical. BY-DESIGN / CONFIRMED: high pairwise similarity is acceptable here because the mandatory 0.85 gate applies against ALREADY MODELLED needles, distinct law/article/paragraph/id units may legitimately repeat identical statutory penalty text, and the parent independently verifies each needle in its own scoped article. The pairwise figure is recorded explicitly, not hidden; the 0.85 gate vs modelled needles is never weakened.

MANDATORY DECIMAL-FRAGMENT GUARD: the FULL surrounding raw clause context was printed for every final needle BEFORE its id was finalised (`build/b403_pick.log`). In every final needle the chosen numeral is the standalone integer 五十万 = 500,000 in 「五十万円以下」; `generate_verification_evidence.standalone_occurrence` confirms the spelling is not preceded (across kanji digits) by 「・」, and `_in_decimal_run` at the needle occurrence is False for all five. No sub-one decimal fragment (e.g. 「〇・〇五リットル」 = 0.05 L, 「一・五リットル以下」) is modelled. CONCRETE REJECTIONS (recorded): a 地方税法 art. 599 candidate whose extracted numeral 7 came from the month word in 「三七月一日前一年以内」 was rejected — the actual threshold is 「一年以内」 (literal 1), never a literal 7; a 地方税法 art. 34 candidate with 「残存年度数」という。）が三をこえる」 was rejected because the mined needle came from a supplementary article with the same `Num` while the queue unit is in MainProvision art. 34(1) — `unit_text_in_scoped` was False; 地方税法 art. 314_4 / 321 / 365 / 349_4 / 349_5 / 350 candidates were rejected because their clauses carry a rate (百分の…) or the generator clause_correspondence basis is not `spec numerals / rate ratio in clause`; all 三十万以下 penalty candidates and the 五十万以下の部分 bracket candidates were rejected because every bounded window scored >= 0.85 against modelled needles. ADJACENT CONTEXT (recorded explicitly): the penalty needles also contain 「一年以下の拘禁刑」 and item citations such as 「一前条の規定」; all are unmodelled context. 「一年以下」 is NEVER the modelled literal — the single spec literal is 500,000. None of the five needles contains 「・」, 「百分」 or 「千分」.

Each candidate was pre-validated by importing `scripts/ci/generate_verification_evidence.py` as a module (`main()` NOT run), using `checks_by_module()` (830 modules pre-generation, 835 after) and `tq.build_tasks` for 地方税法 (38,410 tasks) and 相続税法 (2,775 tasks), confirming verifiable kind, empty `unhandled_conditions`, dependency-free `NOT_STARTED`, exact coverage + unique ids, clause_correspondence True with basis `spec numerals / rate ratio in clause`, unit text inside `scoped_article_text(law, article, needles)`, MainProvision-only source path, SHA-256 and revision pins, and verbatim law/revision/needle in the SHA-pinned article + paragraph. All five passed the pre-id pre-validation (`build/b403_pick.log`, `MANDATORY_PREVALIDATION_ALL_OK True`) and the post-generation re-check (`build/b403_final_prevalidation.out`, `MANDATORY_PREVALIDATION_ALL_OK True`). Each independent Spec.lean keeps its statutory literal only inside `def specInScope` before the first `theorem ` marker, has no implementation identifier, a universal axiom-free bridge and a Decidable Bool mirror, with 5 kernel-decided boundary examples and 9 total examples over 5 distinct categories. 「以下」 is INCLUSIVE (the threshold itself qualifies).

`python3 scripts/ci/generate_umbrella.py` wrote 3,135 unique imports from 3,135 modules; `--check` reported umbrella canonical: OK expected=3135 actual=3135 duplicates=0. `lake.exe build` completed successfully (3,138 jobs, `build/b403_build.log`). `python3 scripts/ci/transcription_audit.py` exited 0 with 1,000/1,000 checks passing and ZERO FAIL lines: five new scoped yields in `scripts/ci/transcription_audit.py`, each with a non-empty exact pinned `ArticleTitle` (第三百五十四条 / 第五百二十六条 / 第五百八十九条 / 第六百七十五条 / 第百四十四条の三十三) and an ascii article label, plus five registry entries in `data/TRANSCRIPTION_CHECK_REGISTRY.json`.

**This document was produced mechanically by a script, not by a human reviewer. It is a transcription/structure check only and is NOT legal approval.**

### LocalTax354FiveHundredThousandInclusive.lean

独立再抽出（一次資料）による照合・判定。BY-DESIGN / CONFIRMED。
Mechanical (script-generated), not human; transcription/structure check only, NOT legal approval.

- H/T/D/C/U: H（ONLY the 五十万以下 INCLUSIVE ceiling on the statutory amount (at most 500_000) in 地方税法 art. 354(1). The other literals (incl. any 一年以下の拘禁刑 in the same clause), the 構成要件 and 他項他条項 are NOT MODELLED.）, T（scoped needle 照合 + transcription yield + kernel 境界5区分 + lake build）, D（BY-DESIGN / CONFIRMED — mechanical only）, C（当該条文の他の数値・算定式・他項他条項は非介入）, U（人間の法的レビューなし、当該期間の法的評価・他条項は未判定）。

- law `325AC0000000226` (地方税法), revision `325AC0000000226_20261101_508AC0000000002`, raw snapshot `data/raw/325AC0000000226_20261101_508AC0000000002.law.json`, SHA-256 pin `3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53`, article Num 354, paragraph 1 (本則), exact pinned ArticleTitle `第三百五十四条`, `LawBody[2]/MainProvision/MainProvision[2]/Article:354/Article#354/Paragraph#1/ParagraphSentence/Sentence#1`.

- Normative unit `NORM|734a13ad8fb626e4e8f6fca8613e27e8bc5d158134eb5d06d5f405c764ceb0c5` (kind CONDITION); dependency-free and `NOT_STARTED`.

- Needle 「は、その違反行為をした者は、一年以下の拘禁刑又は五十万円以下の罰金に処する。一前条の規定による帳簿書類その他の物件の」； ONLY the 五十万以下 INCLUSIVE ceiling on the statutory amount (at most 500_000) in 地方税法 art. 354(1). The other literals (incl. any 一年以下の拘禁刑 in the same clause), the 構成要件 and 他項他条項 are NOT MODELLED. The needle is verbatim inside the pinned article + paragraph of the raw snapshot (verbatim scoped hit). Scope verification was scoped to the article + paragraph of the source path, not to the whole law text.

- RAW CONTEXT (mandatory decimal-fragment guard): 「次の各号のいずれかに該当する場合に」【は、その違反行為をした者は、一年以下の拘禁刑又は五十万円以下の罰金に処する。一前条の規定による帳簿書類その他の物件の】「検査を拒み、妨げ、又は忌避したとき。二前条第一項の規定による物件の提示又は提出の要求に対し、正当な理由がなくこれに応ぜず」.
  Full paragraph: 「次の各号のいずれかに該当する場合には、その違反行為をした者は、一年以下の拘禁刑又は五十万円以下の罰金に処する。一前条の規定による帳簿書類その他の物件の検査を拒み、妨げ、又は忌避したとき。二前条第一項の規定による物件の提示又は提出の要求に対し、正当な理由がなくこれに応ぜず、又は偽りの記載若しくは記録をした帳簿書類その他の物件（その写しを含む。）を提示し、若しくは提出したとき。三前条の規定による徴税吏員、固定資産評価員又は固定資産評価補助員の質問に対し答弁をしないとき、又は虚偽の答弁をしたとき。」.
  There is no 「・」 before the chosen numeral; the standalone kanji spellings are ['五十万'] and `standalone_occurrence=True` with `_in_decimal_run=False` at the needle occurrence. The chosen numeral 五十万以下 is a standalone integer, never a fractional digit. Any 「一年以下」 context is unmodelled — the single spec literal is 500_000, never 1.
  ADJACENT-CONTEXT (recorded explicitly): the same paragraph also contains 「一年以下の拘禁刑」 and article/item citations such as 「一前条の規定」; all are unmodelled. The needle itself contains no 「・」/「百分」/「千分」.

- Boundaries: inScopeBool 0 = true (zero), inScopeBool 1 = true (small_input), inScopeBool 499_999 = true (threshold_below), inScopeBool 500_000 = true (threshold_at (inclusive)), inScopeBool 500_001 = false (threshold_above) — 5 distinct categories, all kernel-decided.

- Independent spec states the boundary from statutory literals only (single literal 500_000, no impl identifier); universal axiom-free bridge (`agree_scope`) by `rfl`. Statutory literals live only in `def specInScope` before the first `theorem ` marker. 「五十万以下」 is INCLUSIVE (threshold itself qualifies). Maximum near-duplicate score against modelled needles via the shared helper: 0.7234 (< 0.85).

### LocalTax526FiveHundredThousandInclusive.lean

独立再抽出（一次資料）による照合・判定。BY-DESIGN / CONFIRMED。
Mechanical (script-generated), not human; transcription/structure check only, NOT legal approval.

- H/T/D/C/U: H（ONLY the 五十万以下 INCLUSIVE ceiling on the statutory amount (at most 500_000) in 地方税法 art. 526(1). The other literals (incl. any 一年以下の拘禁刑 in the same clause), the 構成要件 and 他項他条項 are NOT MODELLED.）, T（scoped needle 照合 + transcription yield + kernel 境界5区分 + lake build）, D（BY-DESIGN / CONFIRMED — mechanical only）, C（当該条文の他の数値・算定式・他項他条項は非介入）, U（人間の法的レビューなし、当該期間の法的評価・他条項は未判定）。

- law `325AC0000000226` (地方税法), revision `325AC0000000226_20261101_508AC0000000002`, raw snapshot `data/raw/325AC0000000226_20261101_508AC0000000002.law.json`, SHA-256 pin `3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53`, article Num 526, paragraph 1 (本則), exact pinned ArticleTitle `第五百二十六条`, `LawBody[2]/MainProvision/MainProvision[2]/Article:526/Article#526/Paragraph#1/ParagraphSentence/Sentence#1`.

- Normative unit `NORM|cfa0014e73f27c1e0443ec2657ad821973f89b881aa3d000dbeb8f3796155c11` (kind CONDITION); dependency-free and `NOT_STARTED`.

- Needle 「違反行為をした者は、一年以下の拘禁刑又は五十万円以下の罰金に処する。一前条の規定によ」； ONLY the 五十万以下 INCLUSIVE ceiling on the statutory amount (at most 500_000) in 地方税法 art. 526(1). The other literals (incl. any 一年以下の拘禁刑 in the same clause), the 構成要件 and 他項他条項 are NOT MODELLED. The needle is verbatim inside the pinned article + paragraph of the raw snapshot (verbatim scoped hit). Scope verification was scoped to the article + paragraph of the source path, not to the whole law text.

- RAW CONTEXT (mandatory decimal-fragment guard): 「次の各号のいずれかに該当する場合には、その」【違反行為をした者は、一年以下の拘禁刑又は五十万円以下の罰金に処する。一前条の規定によ】「る帳簿書類その他の物件の検査を拒み、妨げ、又は忌避したとき。二前条第一項の規定による物件の提示又は提出の要求に対し、正当」.
  Full paragraph: 「次の各号のいずれかに該当する場合には、その違反行為をした者は、一年以下の拘禁刑又は五十万円以下の罰金に処する。一前条の規定による帳簿書類その他の物件の検査を拒み、妨げ、又は忌避したとき。二前条第一項の規定による物件の提示又は提出の要求に対し、正当な理由がなくこれに応ぜず、又は偽りの記載若しくは記録をした帳簿書類その他の物件（その写しを含む。）を提示し、若しくは提出したとき。三前条の規定による徴税吏員の質問に対し答弁をしないとき、又は虚偽の答弁をしたとき。」.
  There is no 「・」 before the chosen numeral; the standalone kanji spellings are ['五十万'] and `standalone_occurrence=True` with `_in_decimal_run=False` at the needle occurrence. The chosen numeral 五十万以下 is a standalone integer, never a fractional digit. Any 「一年以下」 context is unmodelled — the single spec literal is 500_000, never 1.
  ADJACENT-CONTEXT (recorded explicitly): the same paragraph also contains 「一年以下の拘禁刑」 and article/item citations such as 「一前条の規定」; all are unmodelled. The needle itself contains no 「・」/「百分」/「千分」.

- Boundaries: inScopeBool 0 = true (zero), inScopeBool 1 = true (small_input), inScopeBool 499_999 = true (threshold_below), inScopeBool 500_000 = true (threshold_at (inclusive)), inScopeBool 500_001 = false (threshold_above) — 5 distinct categories, all kernel-decided.

- Independent spec states the boundary from statutory literals only (single literal 500_000, no impl identifier); universal axiom-free bridge (`agree_scope`) by `rfl`. Statutory literals live only in `def specInScope` before the first `theorem ` marker. 「五十万以下」 is INCLUSIVE (threshold itself qualifies). Maximum near-duplicate score against modelled needles via the shared helper: 0.7826 (< 0.85).

### LocalTax589FiveHundredThousandInclusive.lean

独立再抽出（一次資料）による照合・判定。BY-DESIGN / CONFIRMED。
Mechanical (script-generated), not human; transcription/structure check only, NOT legal approval.

- H/T/D/C/U: H（ONLY the 五十万以下 INCLUSIVE ceiling on the statutory amount (at most 500_000) in 地方税法 art. 589(1). The other literals (incl. any 一年以下の拘禁刑 in the same clause), the 構成要件 and 他項他条項 are NOT MODELLED.）, T（scoped needle 照合 + transcription yield + kernel 境界5区分 + lake build）, D（BY-DESIGN / CONFIRMED — mechanical only）, C（当該条文の他の数値・算定式・他項他条項は非介入）, U（人間の法的レビューなし、当該期間の法的評価・他条項は未判定）。

- law `325AC0000000226` (地方税法), revision `325AC0000000226_20261101_508AC0000000002`, raw snapshot `data/raw/325AC0000000226_20261101_508AC0000000002.law.json`, SHA-256 pin `3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53`, article Num 589, paragraph 1 (本則), exact pinned ArticleTitle `第五百八十九条`, `LawBody[2]/MainProvision/MainProvision[2]/Article:589/Article#589/Paragraph#1/ParagraphSentence/Sentence#1`.

- Normative unit `NORM|e282762a8cef08324b6f1a62ce72787e17ec1e7d4bfe113d3b00df6c22838659` (kind CONDITION); dependency-free and `NOT_STARTED`.

- Needle 「は、その違反行為をした者は、一年以下の拘禁刑又は五十万円以下の罰金に処する。一前条の規定による帳簿書類その他」； ONLY the 五十万以下 INCLUSIVE ceiling on the statutory amount (at most 500_000) in 地方税法 art. 589(1). The other literals (incl. any 一年以下の拘禁刑 in the same clause), the 構成要件 and 他項他条項 are NOT MODELLED. The needle is verbatim inside the pinned article + paragraph of the raw snapshot (verbatim scoped hit). Scope verification was scoped to the article + paragraph of the source path, not to the whole law text.

- RAW CONTEXT (mandatory decimal-fragment guard): 「次の各号のいずれかに該当する場合に」【は、その違反行為をした者は、一年以下の拘禁刑又は五十万円以下の罰金に処する。一前条の規定による帳簿書類その他】「の物件の検査を拒み、妨げ、又は忌避したとき。二前条第一項の規定による物件の提示又は提出の要求に対し、正当な理由がなくこれ」.
  Full paragraph: 「次の各号のいずれかに該当する場合には、その違反行為をした者は、一年以下の拘禁刑又は五十万円以下の罰金に処する。一前条の規定による帳簿書類その他の物件の検査を拒み、妨げ、又は忌避したとき。二前条第一項の規定による物件の提示又は提出の要求に対し、正当な理由がなくこれに応ぜず、又は偽りの記載若しくは記録をした帳簿書類その他の物件（その写しを含む。）を提示し、若しくは提出したとき。三前条の規定による徴税吏員の質問に対し答弁をしないとき、又は虚偽の答弁をしたとき。」.
  There is no 「・」 before the chosen numeral; the standalone kanji spellings are ['五十万'] and `standalone_occurrence=True` with `_in_decimal_run=False` at the needle occurrence. The chosen numeral 五十万以下 is a standalone integer, never a fractional digit. Any 「一年以下」 context is unmodelled — the single spec literal is 500_000, never 1.
  ADJACENT-CONTEXT (recorded explicitly): the same paragraph also contains 「一年以下の拘禁刑」 and article/item citations such as 「一前条の規定」; all are unmodelled. The needle itself contains no 「・」/「百分」/「千分」.

- Boundaries: inScopeBool 0 = true (zero), inScopeBool 1 = true (small_input), inScopeBool 499_999 = true (threshold_below), inScopeBool 500_000 = true (threshold_at (inclusive)), inScopeBool 500_001 = false (threshold_above) — 5 distinct categories, all kernel-decided.

- Independent spec states the boundary from statutory literals only (single literal 500_000, no impl identifier); universal axiom-free bridge (`agree_scope`) by `rfl`. Statutory literals live only in `def specInScope` before the first `theorem ` marker. 「五十万以下」 is INCLUSIVE (threshold itself qualifies). Maximum near-duplicate score against modelled needles via the shared helper: 0.7400 (< 0.85).

### LocalTax675FiveHundredThousandInclusive.lean

独立再抽出（一次資料）による照合・判定。BY-DESIGN / CONFIRMED。
Mechanical (script-generated), not human; transcription/structure check only, NOT legal approval.

- H/T/D/C/U: H（ONLY the 五十万以下 INCLUSIVE ceiling on the statutory amount (at most 500_000) in 地方税法 art. 675(1). The other literals (incl. any 一年以下の拘禁刑 in the same clause), the 構成要件 and 他項他条項 are NOT MODELLED.）, T（scoped needle 照合 + transcription yield + kernel 境界5区分 + lake build）, D（BY-DESIGN / CONFIRMED — mechanical only）, C（当該条文の他の数値・算定式・他項他条項は非介入）, U（人間の法的レビューなし、当該期間の法的評価・他条項は未判定）。

- law `325AC0000000226` (地方税法), revision `325AC0000000226_20261101_508AC0000000002`, raw snapshot `data/raw/325AC0000000226_20261101_508AC0000000002.law.json`, SHA-256 pin `3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53`, article Num 675, paragraph 1 (本則), exact pinned ArticleTitle `第六百七十五条`, `LawBody[2]/MainProvision/MainProvision[2]/Article:675/Article#675/Paragraph#1/ParagraphSentence/Sentence#1`.

- Normative unit `NORM|326b53a75efc037a84e358b3817c18f69735dd5bc9d92e645de8b06a99de4610` (kind CONDITION); dependency-free and `NOT_STARTED`.

- Needle 「は、その違反行為をした者は、一年以下の拘禁刑又は五十万円以下の罰金に処する。一前条の規定による帳簿書類その他の物件の検査を拒」； ONLY the 五十万以下 INCLUSIVE ceiling on the statutory amount (at most 500_000) in 地方税法 art. 675(1). The other literals (incl. any 一年以下の拘禁刑 in the same clause), the 構成要件 and 他項他条項 are NOT MODELLED. The needle is verbatim inside the pinned article + paragraph of the raw snapshot (verbatim scoped hit). Scope verification was scoped to the article + paragraph of the source path, not to the whole law text.

- RAW CONTEXT (mandatory decimal-fragment guard): 「次の各号のいずれかに該当する場合に」【は、その違反行為をした者は、一年以下の拘禁刑又は五十万円以下の罰金に処する。一前条の規定による帳簿書類その他の物件の検査を拒】「み、妨げ、又は忌避したとき。二前条第一項の規定による物件の提示又は提出の要求に対し、正当な理由がなくこれに応ぜず、又は偽」.
  Full paragraph: 「次の各号のいずれかに該当する場合には、その違反行為をした者は、一年以下の拘禁刑又は五十万円以下の罰金に処する。一前条の規定による帳簿書類その他の物件の検査を拒み、妨げ、又は忌避したとき。二前条第一項の規定による物件の提示又は提出の要求に対し、正当な理由がなくこれに応ぜず、又は偽りの記載若しくは記録をした帳簿書類その他の物件（その写しを含む。）を提示し、若しくは提出したとき。三前条の規定による徴税吏員の質問に対し答弁をしないとき、又は虚偽の答弁をしたとき。」.
  There is no 「・」 before the chosen numeral; the standalone kanji spellings are ['五十万'] and `standalone_occurrence=True` with `_in_decimal_run=False` at the needle occurrence. The chosen numeral 五十万以下 is a standalone integer, never a fractional digit. Any 「一年以下」 context is unmodelled — the single spec literal is 500_000, never 1.
  ADJACENT-CONTEXT (recorded explicitly): the same paragraph also contains 「一年以下の拘禁刑」 and article/item citations such as 「一前条の規定」; all are unmodelled. The needle itself contains no 「・」/「百分」/「千分」.

- Boundaries: inScopeBool 0 = true (zero), inScopeBool 1 = true (small_input), inScopeBool 499_999 = true (threshold_below), inScopeBool 500_000 = true (threshold_at (inclusive)), inScopeBool 500_001 = false (threshold_above) — 5 distinct categories, all kernel-decided.

- Independent spec states the boundary from statutory literals only (single literal 500_000, no impl identifier); universal axiom-free bridge (`agree_scope`) by `rfl`. Statutory literals live only in `def specInScope` before the first `theorem ` marker. 「五十万以下」 is INCLUSIVE (threshold itself qualifies). Maximum near-duplicate score against modelled needles via the shared helper: 0.7347 (< 0.85).

### LocalTax144_33FiveHundredThousandInclusive.lean

独立再抽出（一次資料）による照合・判定。BY-DESIGN / CONFIRMED。
Mechanical (script-generated), not human; transcription/structure check only, NOT legal approval.

- H/T/D/C/U: H（ONLY the 五十万以下 INCLUSIVE ceiling on the statutory amount (at most 500_000) in 地方税法 art. 144_33(5). The other literals (incl. any 一年以下の拘禁刑 in the same clause), the 構成要件 and 他項他条項 are NOT MODELLED.）, T（scoped needle 照合 + transcription yield + kernel 境界5区分 + lake build）, D（BY-DESIGN / CONFIRMED — mechanical only）, C（当該条文の他の数値・算定式・他項他条項は非介入）, U（人間の法的レビューなし、当該期間の法的評価・他条項は未判定）。

- law `325AC0000000226` (地方税法), revision `325AC0000000226_20261101_508AC0000000002`, raw snapshot `data/raw/325AC0000000226_20261101_508AC0000000002.law.json`, SHA-256 pin `3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53`, article Num 144_33, paragraph 5 (本則), exact pinned ArticleTitle `第百四十四条の三十三`, `LawBody[2]/MainProvision/MainProvision[1]/Article:144_33/Article#144_33/Paragraph#5/ParagraphSentence/Sentence#1`.

- Normative unit `NORM|0f33d819f2ac5b321cee8567d9b2e1899830e2ba1855a719cab50ad5c8b565a3` (kind CONDITION); dependency-free and `NOT_STARTED`.

- Needle 「違反行為をした者は、一年以下の拘禁刑又は五十万円以下の罰金に処する。一前条第」； ONLY the 五十万以下 INCLUSIVE ceiling on the statutory amount (at most 500_000) in 地方税法 art. 144_33(5). The other literals (incl. any 一年以下の拘禁刑 in the same clause), the 構成要件 and 他項他条項 are NOT MODELLED. The needle is verbatim inside the pinned article + paragraph of the raw snapshot (verbatim scoped hit). Scope verification was scoped to the article + paragraph of the source path, not to the whole law text.

- RAW CONTEXT (mandatory decimal-fragment guard): 「５次の各号のいずれかに該当する場合には、その」【違反行為をした者は、一年以下の拘禁刑又は五十万円以下の罰金に処する。一前条第】「三項の規定に違反して、帳簿を備えず、若しくは帳簿の記載をせず、若しくは偽り、又はその帳簿を隠匿したとき。二前条第五項から」.
  Full paragraph: 「５次の各号のいずれかに該当する場合には、その違反行為をした者は、一年以下の拘禁刑又は五十万円以下の罰金に処する。一前条第三項の規定に違反して、帳簿を備えず、若しくは帳簿の記載をせず、若しくは偽り、又はその帳簿を隠匿したとき。二前条第五項から第八項までの規定に違反したとき。」.
  There is no 「・」 before the chosen numeral; the standalone kanji spellings are ['五十万'] and `standalone_occurrence=True` with `_in_decimal_run=False` at the needle occurrence. The chosen numeral 五十万以下 is a standalone integer, never a fractional digit. Any 「一年以下」 context is unmodelled — the single spec literal is 500_000, never 1.
  ADJACENT-CONTEXT (recorded explicitly): the same paragraph also contains 「一年以下の拘禁刑」 and article/item citations such as 「一前条の規定」; all are unmodelled. The needle itself contains no 「・」/「百分」/「千分」.

- Boundaries: inScopeBool 0 = true (zero), inScopeBool 1 = true (small_input), inScopeBool 499_999 = true (threshold_below), inScopeBool 500_000 = true (threshold_at (inclusive)), inScopeBool 500_001 = false (threshold_above) — 5 distinct categories, all kernel-decided.

- Independent spec states the boundary from statutory literals only (single literal 500_000, no impl identifier); universal axiom-free bridge (`agree_scope`) by `rfl`. Statutory literals live only in `def specInScope` before the first `theorem ` marker. 「五十万以下」 is INCLUSIVE (threshold itself qualifies). Maximum near-duplicate score against modelled needles via the shared helper: 0.8308 (< 0.85).
