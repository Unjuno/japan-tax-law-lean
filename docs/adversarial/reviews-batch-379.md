# Adversarial review — batch 379

Mechanical (not human) independent re-extraction of five dependency-free,
single-statutory-literal normative units from the pinned e-Gov snapshots of
地方税法 revision `325AC0000000226_20261101_508AC0000000002`. No human legal approval is recorded here; every unit remains
`LEGAL_REVIEW_PENDING`.

The needles below were re-extracted independently from the primary sources
(一次資料) and matched verbatim against the pinned raw e-Gov JSON, scoped to the
cited article **and paragraph** of the named `source_path` — never accepted as
a number found merely somewhere in the whole law text. The queue records were
filtered with ONE mmap pass of `build/b379_candidates.py` over
`build/task_queue.json` (880264191 bytes;
39,857 `NOT_STARTED` records;
300 narrow candidates and 425
eligible superset tasks cached under gitignored `build/b379_candidates.json` /
`build/b379_wide.json`). Filtering kept law id in
{325AC0000000073, 325AC0000000226}, status `NOT_STARTED`, no dependencies,
verifiable kind, empty `unhandled_conditions`, exact coverage + unique ids,
a source path traversing MainProvision only (no 附則), short scoped text
(<800 chars), a threshold marker (以上 / 以下 / 超え / 以内 / をこえ) and a
single kanji numeral >= 2. The caches were built against the CURRENT tree, so
needles already modelled by earlier batches (through batch 377) were excluded.
Every wide-cache entry was itself filtered to `NOT_STARTED` by that single mmap
pass; no second queue read was performed.

Candidates that FAILED the mandatory pre-validation were REPLACED, never
promoted. The 相続税法 narrow set contributed 27 not-modelled candidates but
none with a single kanji numeral >= 2 threshold (its 「以下」 clauses carry
rates or multiple numerals). The broader `build/b379_mine_all.py` pass produced
2237 verbatim needles over
84 distinct article+paragraph groups;
all fresh needles came from 地方税法. Every needle already present in a module
header, every 「・」 decimal, every threshold carrying the statutory literal 1
(e.g. 「一年以下の拘禁刑」) and every identical trimmed needle was rejected. A
length-bounded EXHAUSTIVE full-difflib rescan of the 774 wide-gated
needle/unit pairs (`build/b379_refilter.py`) rejected 496 pairs whose ratio
against a modelled needle reached 0.85; the 278 survivors were cached in the
gitignored `build/b379_passed_strict.json`. At final pick time a further
149 candidates were replaced (near-duplicate, duplicate
article/id/needle), never promoted. The five finalised units were selected for
distinct articles (267, 144_12, 729, 700_60, 733_25), distinct needles, low pairwise similarity,
diverse statutory literals (300_000, 500_000, 2, 300_000, 2) and clean clause windows.
A difflib near-duplicate sweep of every final needle against all modelled
needles AND pairwise among the five picks is below 0.85 in every case (maximum
pairwise ratio 0.8182). All five picks are distinct
queue units with distinct ids and distinct articles. Threshold markers: 三十万以下/INCLUSIVE, 五十万以下/INCLUSIVE, 二以下/INCLUSIVE, 三十万以下/INCLUSIVE, 二以下/INCLUSIVE;
「以上」/「以下」/「以内」 are INCLUSIVE and 「を超える」/「超え」 are STRICT.

CORRECTION (post-review): the originally selected `LocalTax448FiveInclusive` was
REJECTED. Its needle 「〇五リットル以下のもの又は定格出力が〇」 was a truncated window of
「総排気量が〇・〇五リットル以下のもの又は定格出力が〇・六キロワット以下のもの」: the statute sets
〇・〇五リットル = 0.05 L, so the spec literal 5 was a misformalization. As in prior
batches, all 地方税法 art. 448 sub-one decimal fragments were rejected. It was replaced
by `LocalTax267ThreeHundredThousandInclusive` (art. 267(1), 「者は、三十万円以下の罰金に処」),
whose surrounding context 「…同条第二項の認定を受けたときは、その違反行為をした者は、
三十万円以下の罰金に処する。」 contains no decimal point: 三十万円以下 is a genuine
300,000-yen INCLUSIVE threshold. The replacement passed the same mandatory
pre-validation (`build/b379c_pick.log`, `MANDATORY_PREVALIDATION_REPLACEMENT_ALL_OK True`)
with full difflib < 0.85 against all modelled needles and against each of the four
retained units (maximum retained-pair ratio 0.4800).

Each candidate was then pre-validated by importing
`scripts/ci/generate_verification_evidence.py` (module import only, `main()`
NOT run), using `checks_by_module()` (770 modules at selection)
and `tq.build_tasks` for 地方税法 (38,410 tasks)
and 相続税法 (2,775 tasks), and confirming verifiable kind
(REFERENCE, CONDITION, CONDITION, CONDITION, CONDITION), empty `unhandled_conditions`, no UNRESOLVED unit, dependency-free
`NOT_STARTED` status, `clause_correspondence` True with basis
`spec numerals / rate ratio in clause`, unit text inside
`scoped_article_text(law, article, needles)`, coverage exact + unique ids, a
MainProvision-only source path, SHA-256 pin, revision match, and verbatim
law/revision/needle presence in the article + paragraph of the raw JSON. All
five units passed the pre-id pre-validation (`build/b379_pick.log`,
`MANDATORY_PREVALIDATION_ALL_OK True`) and the post-generation re-check
(`build/b379_final_prevalidation.out`, `MANDATORY_PREVALIDATION_ALL_OK True`).
The generated Spec.lean files were re-checked so that statutory literals live
only inside `def specInScope` before the first `theorem ` marker, with an
independent formula (no implementation identifier), a universal axiom-free
bridge, a Decidable Bool mirror, and 5 distinct kernel-decided boundary
categories in every module. Units are genuine numeric thresholds, never
numeral-only matches; each has one spec literal >= 2 attached to its marker.
No statutory literal 1 is used as a threshold value in any spec (single spec
literals: 300_000, 500_000, 2, 300_000, 2). The single-literal `百分のN` rule does not apply to any of
these units (no rate or decimal marker is present in any needle). All boundary
examples are kernel-decided (`by unfold ...; decide`, `by decide`), not asserted
by prose. `python scripts/ci/generate_umbrella.py` reported
`wrote 2955 unique imports from 2955 modules`, `--check` reported
`umbrella canonical: OK expected=2955 actual=2955 duplicates=0`, and
`lake.exe build` completed successfully (see `build/b379c_build.log`). The
transcription audit passed with exit code 0 (5 new scoped yields in
`scripts/ci/transcription_audit.py` and 5 registry entries).

**This document was produced mechanically by a script, not by a human reviewer.
It is a transcription/structure check only and is NOT legal approval.**

### LocalTax267ThreeHundredThousandInclusive.lean

独立再抽出（一次資料）による照合・判定。BY-DESIGN / CONFIRMED。
Mechanical (script-generated), not human; transcription/structure check only, NOT legal approval.

- H/T/D/C/U: H（ONLY the 三十万以下 INCLUSIVE ceiling on the 罰金 (fine of at most 300_000 yen) in 地方税法 art. 267(1). The 違反行為の構成要件 and 他項他条項 are NOT MODELLED.）,
  T（scoped needle 照合 + transcription yield + kernel 境界5区分 + lake build）,
  D（BY-DESIGN / CONFIRMED — mechanical only）,
  C（当該条文の他の数値・算定式・他項他条項は非介入）,
  U（人間の法的レビューなし、当該期間の法的評価・他条項は未判定）。

- law `325AC0000000226` (地方税法), revision `325AC0000000226_20261101_508AC0000000002`,
  raw snapshot `data/raw/325AC0000000226_20261101_508AC0000000002.law.json`, SHA-256 pin `3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53`,
  article Num 267, paragraph 1 (本則),
  `LawBody[2]/MainProvision/MainProvision[1]/Article:267/Article#267/Paragraph#1/ParagraphSentence/Sentence#1`.

- Normative unit `NORM|9ca07c751f424fa64738da12ec2fdb5c6a9a2a5a1f6d7fef43b8e176a08281f8` (kind REFERENCE); dependency-free and `NOT_STARTED`.

- Needle 「者は、三十万円以下の罰金に処」；
  ONLY the 三十万以下 INCLUSIVE ceiling on the 罰金 (fine of at most 300_000 yen) in 地方税法 art. 267(1). The 違反行為の構成要件 and 他項他条項 are NOT MODELLED. The needle is verbatim inside the pinned article + paragraph
  of the raw snapshot (verbatim scoped hit). Scope verification was scoped to the
  article + paragraph of the source path, not to the whole law text.
- RAW CONTEXT (manual decimal check): 「の手段により同項の承認若しくは同条第二項の認定を受けたときは、その違反行為をした」【者は、三十万円以下の罰金に処】「する。」.
  Full paragraph: 「前条第一項の規定により申告すべき納税管理人について虚偽の申告をし、又は偽りその他不正の手段により同項の承認若しくは同条第二項の認定を受けたときは、その違反行為をした者は、三十万円以下の罰金に処する。」. No 「・」 decimal occurs in this
  paragraph; the literal is a genuine standalone kanji numeral.

- Boundaries: inScopeBool 0 = true (zero), inScopeBool 1 = true (small_input), inScopeBool 299_999 = true (threshold_below), inScopeBool 300_000 = true (threshold_at (inclusive)), inScopeBool 300_001 = false (threshold_above) — 5 distinct categories, all kernel-decided.

- Independent spec states the boundary from statutory literals only
  (single literal 300_000, no impl identifier); universal axiom-free bridge
  (`agree_scope`) by `rfl`. Statutory literals live only in `def specInScope` before
  the first `theorem ` marker. 「三十万以下」 is INCLUSIVE (threshold itself qualifies).

### LocalTax144_12FiveHundredThousandInclusive.lean

独立再抽出（一次資料）による照合・判定。BY-DESIGN / CONFIRMED。
Mechanical (script-generated), not human; transcription/structure check only, NOT legal approval.

- H/T/D/C/U: H（ONLY the 五十万以下 INCLUSIVE threshold on the statutory subject in 地方税法 art. 144_12(1). The other literals, the 構成要件 and 他項他条項 are NOT MODELLED.）,
  T（scoped needle 照合 + transcription yield + kernel 境界5区分 + lake build）,
  D（BY-DESIGN / CONFIRMED — mechanical only）,
  C（当該条文の他の数値・算定式・他項他条項は非介入）,
  U（人間の法的レビューなし、当該期間の法的評価・他条項は未判定）。

- law `325AC0000000226` (地方税法), revision `325AC0000000226_20261101_508AC0000000002`,
  raw snapshot `data/raw/325AC0000000226_20261101_508AC0000000002.law.json`, SHA-256 pin `3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53`,
  article Num 144_12, paragraph 1 (本則),
  `LawBody[2]/MainProvision/MainProvision[1]/Article:144_12/Article#144_12/Paragraph#1/ParagraphSentence/Sentence#1`.

- Normative unit `NORM|2b60daf60452b150072b22f26c567572dbded5e11b42d717989e09db78d0ef6e` (kind CONDITION); dependency-free and `NOT_STARTED`.

- Needle 「年以下の拘禁刑又は五十万円以下」；
  ONLY the 五十万以下 INCLUSIVE threshold on the statutory subject in 地方税法 art. 144_12(1). The other literals, the 構成要件 and 他項他条項 are NOT MODELLED. The needle is verbatim inside the pinned article + paragraph
  of the raw snapshot (verbatim scoped hit). Scope verification was scoped to the
  article + paragraph of the source path, not to the whole law text.

- Boundaries: inScopeBool 0 = true (zero), inScopeBool 1 = true (small_input), inScopeBool 499_999 = true (threshold_below), inScopeBool 500_000 = true (threshold_at (inclusive)), inScopeBool 500_001 = false (threshold_above) — 5 distinct categories, all kernel-decided.

- Independent spec states the boundary from statutory literals only
  (single literal 500_000, no impl identifier); universal axiom-free bridge
  (`agree_scope`) by `rfl`. Statutory literals live only in `def specInScope` before
  the first `theorem ` marker. 「五十万以下」 is INCLUSIVE (threshold itself qualifies).

### LocalTax729TwoInclusive.lean

独立再抽出（一次資料）による照合・判定。BY-DESIGN / CONFIRMED。
Mechanical (script-generated), not human; transcription/structure check only, NOT legal approval.

- H/T/D/C/U: H（ONLY the 二以下 INCLUSIVE threshold on the statutory subject in 地方税法 art. 729(3). The other literals, the 構成要件 and 他項他条項 are NOT MODELLED.）,
  T（scoped needle 照合 + transcription yield + kernel 境界5区分 + lake build）,
  D（BY-DESIGN / CONFIRMED — mechanical only）,
  C（当該条文の他の数値・算定式・他項他条項は非介入）,
  U（人間の法的レビューなし、当該期間の法的評価・他条項は未判定）。

- law `325AC0000000226` (地方税法), revision `325AC0000000226_20261101_508AC0000000002`,
  raw snapshot `data/raw/325AC0000000226_20261101_508AC0000000002.law.json`, SHA-256 pin `3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53`,
  article Num 729, paragraph 3 (本則),
  `LawBody[2]/MainProvision/MainProvision[3]/Article:729/Article#729/Paragraph#3/ParagraphSentence/Sentence#1`.

- Normative unit `NORM|b5b82058333b3b7fc973381ea990b91b3d78a9c4e247e03144dfc38226d51873` (kind CONDITION); dependency-free and `NOT_STARTED`.

- Needle 「者は、二年以下の拘禁刑」；
  ONLY the 二以下 INCLUSIVE threshold on the statutory subject in 地方税法 art. 729(3). The other literals, the 構成要件 and 他項他条項 are NOT MODELLED. The needle is verbatim inside the pinned article + paragraph
  of the raw snapshot (verbatim scoped hit). Scope verification was scoped to the
  article + paragraph of the source path, not to the whole law text.

- Boundaries: inScopeBool 0 = true (zero), inScopeBool 1 = true (small_input), inScopeBool 1 = true (threshold_below), inScopeBool 2 = true (threshold_at (inclusive)), inScopeBool 3 = false (threshold_above) — 5 distinct categories, all kernel-decided.

- Independent spec states the boundary from statutory literals only
  (single literal 2, no impl identifier); universal axiom-free bridge
  (`agree_scope`) by `rfl`. Statutory literals live only in `def specInScope` before
  the first `theorem ` marker. 「二以下」 is INCLUSIVE (threshold itself qualifies).

### LocalTax700_60ThreeHundredThousandInclusive.lean

独立再抽出（一次資料）による照合・判定。BY-DESIGN / CONFIRMED。
Mechanical (script-generated), not human; transcription/structure check only, NOT legal approval.

- H/T/D/C/U: H（ONLY the 三十万以下 INCLUSIVE threshold on the statutory subject in 地方税法 art. 700_60(1). The other literals, the 構成要件 and 他項他条項 are NOT MODELLED.）,
  T（scoped needle 照合 + transcription yield + kernel 境界5区分 + lake build）,
  D（BY-DESIGN / CONFIRMED — mechanical only）,
  C（当該条文の他の数値・算定式・他項他条項は非介入）,
  U（人間の法的レビューなし、当該期間の法的評価・他条項は未判定）。

- law `325AC0000000226` (地方税法), revision `325AC0000000226_20261101_508AC0000000002`,
  raw snapshot `data/raw/325AC0000000226_20261101_508AC0000000002.law.json`, SHA-256 pin `3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53`,
  article Num 700_60, paragraph 1 (本則),
  `LawBody[2]/MainProvision/MainProvision[3]/Article:700_60/Article#700_60/Paragraph#1/ParagraphSentence/Sentence#1`.

- Normative unit `NORM|8700106aee04bfd2408cfa2537f10f427bb891f2535b768e9de753720bcbe6e1` (kind CONDITION); dependency-free and `NOT_STARTED`.

- Needle 「ずれかに該当する場合には、その違反行為をした者は、三十万円以下」；
  ONLY the 三十万以下 INCLUSIVE threshold on the statutory subject in 地方税法 art. 700_60(1). The other literals, the 構成要件 and 他項他条項 are NOT MODELLED. The needle is verbatim inside the pinned article + paragraph
  of the raw snapshot (verbatim scoped hit). Scope verification was scoped to the
  article + paragraph of the source path, not to the whole law text.

- Boundaries: inScopeBool 0 = true (zero), inScopeBool 1 = true (small_input), inScopeBool 299_999 = true (threshold_below), inScopeBool 300_000 = true (threshold_at (inclusive)), inScopeBool 300_001 = false (threshold_above) — 5 distinct categories, all kernel-decided.

- Independent spec states the boundary from statutory literals only
  (single literal 300_000, no impl identifier); universal axiom-free bridge
  (`agree_scope`) by `rfl`. Statutory literals live only in `def specInScope` before
  the first `theorem ` marker. 「三十万以下」 is INCLUSIVE (threshold itself qualifies).

### LocalTax733_25TwoInclusive.lean

独立再抽出（一次資料）による照合・判定。BY-DESIGN / CONFIRMED。
Mechanical (script-generated), not human; transcription/structure check only, NOT legal approval.

- H/T/D/C/U: H（ONLY the 二以下 INCLUSIVE threshold on the statutory subject in 地方税法 art. 733_25(3). The other literals, the 構成要件 and 他項他条項 are NOT MODELLED.）,
  T（scoped needle 照合 + transcription yield + kernel 境界5区分 + lake build）,
  D（BY-DESIGN / CONFIRMED — mechanical only）,
  C（当該条文の他の数値・算定式・他項他条項は非介入）,
  U（人間の法的レビューなし、当該期間の法的評価・他条項は未判定）。

- law `325AC0000000226` (地方税法), revision `325AC0000000226_20261101_508AC0000000002`,
  raw snapshot `data/raw/325AC0000000226_20261101_508AC0000000002.law.json`, SHA-256 pin `3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53`,
  article Num 733_25, paragraph 3 (本則),
  `LawBody[2]/MainProvision/MainProvision[3]/Article:733_25/Article#733_25/Paragraph#3/ParagraphSentence/Sentence#1`.

- Normative unit `NORM|ac0583e69f8cad36c80b121cce29e94f0ce6ca4f1ee33ba8df06b84cf3206884` (kind CONDITION); dependency-free and `NOT_STARTED`.

- Needle 「した者は、二年以下の拘」；
  ONLY the 二以下 INCLUSIVE threshold on the statutory subject in 地方税法 art. 733_25(3). The other literals, the 構成要件 and 他項他条項 are NOT MODELLED. The needle is verbatim inside the pinned article + paragraph
  of the raw snapshot (verbatim scoped hit). Scope verification was scoped to the
  article + paragraph of the source path, not to the whole law text.

- Boundaries: inScopeBool 0 = true (zero), inScopeBool 1 = true (small_input), inScopeBool 1 = true (threshold_below), inScopeBool 2 = true (threshold_at (inclusive)), inScopeBool 3 = false (threshold_above) — 5 distinct categories, all kernel-decided.

- Independent spec states the boundary from statutory literals only
  (single literal 2, no impl identifier); universal axiom-free bridge
  (`agree_scope`) by `rfl`. Statutory literals live only in `def specInScope` before
  the first `theorem ` marker. 「二以下」 is INCLUSIVE (threshold itself qualifies).

