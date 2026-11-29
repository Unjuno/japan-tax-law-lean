# Adversarial review — batch 381

Mechanical (not human) independent re-extraction of five dependency-free,
single-statutory-literal normative units from the pinned e-Gov snapshots of
地方税法 revision `325AC0000000226_20261101_508AC0000000002`. No human legal approval is recorded here; every unit remains
`LEGAL_REVIEW_PENDING`.

The needles below were re-extracted independently from the primary sources
(一次資料) and matched verbatim against the pinned raw e-Gov JSON, scoped to the
cited article **and paragraph** of the named `source_path` — never accepted as
a number found merely somewhere in the whole law text. The queue records were
filtered with ONE mmap pass of `build/b381_candidates.py` over
`build/task_queue.json` (880263983 bytes;
39,849 `NOT_STARTED` records;
297 narrow candidates and 419
eligible superset tasks cached under gitignored `build/b381_candidates.json` /
`build/b381_wide.json`). Filtering kept law id in
{325AC0000000073, 325AC0000000226}, status `NOT_STARTED`, no dependencies,
verifiable kind, empty `unhandled_conditions`, exact coverage + unique ids,
a source path traversing MainProvision only (no 附則), short scoped text
(<800 chars), a threshold marker (以上 / 以下 / 超え / 以内 / をこえ) and a
single kanji numeral >= 2. The caches were built against the CURRENT tree, so
needles already modelled by earlier batches (through batch 379) were excluded.
Every wide-cache entry was itself filtered to `NOT_STARTED` by that single mmap
pass; no second queue read was performed.

The 相続税法 narrow set contributed 27 not-modelled candidates but none with a
single kanji numeral >= 2 threshold (its 「以下」 clauses carry rates or multiple
numerals). The broader `build/b381_mine_all.py` pass produced
1481 verbatim needles over 77 distinct article+paragraph groups;
all fresh needles came from 地方税法. Every needle already present in a module
header, every 「・」 decimal, every identical trimmed needle and every candidate
whose queue id is already modelled was rejected. A first gate pass
(`build/b381_passed_wide.json`) that also excluded any needle whose *context*
mentioned 「一年以下」 kept only 388 candidates over 9 distinct needles,
too few for five pairwise-distinct picks. That conservative context filter was
relaxed (`build/b381_passed_wide2.json`, 7568 candidates over
294 distinct needles): the **spec literal is never 1** — it is
500_000, 500_000, 300_000, 500_000, 500_000 in every case — and the adjacent 「一年以下の拘禁刑」 is unmodelled context,
not a modelled threshold. A length-bounded exhaustive full-difflib rescan of
every surviving needle against all modelled needles kept only those with ratio
< 0.85. The five finalised units were selected by a size-capped clique search
(`build/b381_pick_clique.py`) for distinct articles (733_11, 471, 301, 189, 701_36), distinct
needles, distinct ids and low pairwise similarity. A difflib near-duplicate
sweep of every final needle against all modelled needles AND pairwise among the
five picks is below 0.85 in every case (maximum pairwise ratio 0.8182).
All five picks are distinct queue units with distinct ids and distinct articles.
Threshold markers: 五十万以下/INCLUSIVE, 五十万以下/INCLUSIVE, 三十万以下/INCLUSIVE, 五十万以下/INCLUSIVE, 五十万以下/INCLUSIVE; 「以上」/「以下」/「以内」 are INCLUSIVE and
「を超える」/「超え」 are STRICT.

MANDATORY DECIMAL-FRAGMENT GUARD: for each final needle the FULL surrounding raw
clause context was printed before the id was finalised (see
`build/b381_pick.log`). In every case the chosen kanji numeral is a standalone
integer, not a fractional digit: the pinned paragraph contains no 「・」 at all,
and `generate_verification_evidence.standalone_occurrence` confirms the spelling
is not preceded (across kanji digits) by 「・」. No sub-one decimal fragment such
as 「〇・〇五リットル」 (= 0.05 L) is modelled. Any candidate failing this guard was
rejected, never promoted.

Each candidate was then pre-validated by importing
`scripts/ci/generate_verification_evidence.py` (module import only, `main()`
NOT run), using `checks_by_module()` (775 modules at selection)
and `tq.build_tasks` for 地方税法 (38,410 tasks)
and 相続税法 (2,775 tasks), and confirming verifiable kind
(REFERENCE, CONDITION, REFERENCE, CONDITION, CONDITION), empty `unhandled_conditions`, no UNRESOLVED unit, dependency-free
`NOT_STARTED` status, `clause_correspondence` True with basis
`spec numerals / rate ratio in clause`, unit text inside
`scoped_article_text(law, article, needles)`, coverage exact + unique ids, a
MainProvision-only source path, SHA-256 pin, revision match, and verbatim
law/revision/needle presence in the article + paragraph of the raw JSON. All
five units passed the pre-id pre-validation (`build/b381_pick.log`,
`MANDATORY_PREVALIDATION_ALL_OK True`) and the post-generation re-check
(`build/b381_final_prevalidation.out`, `MANDATORY_PREVALIDATION_ALL_OK True`).
The generated Spec.lean files were re-checked so that statutory literals live
only inside `def specInScope` before the first `theorem ` marker, with an
independent formula (no implementation identifier), a universal axiom-free
bridge, a Decidable Bool mirror, and 5 distinct kernel-decided boundary
categories in every module. Units are genuine numeric thresholds, never
numeral-only matches; each has one spec literal >= 2 attached to its marker.
No statutory literal 1 is used as the threshold value in any spec (single spec
literals: 500_000, 500_000, 300_000, 500_000, 500_000). The single-literal `百分のN` rule does not apply to any of
these units (no rate or decimal marker is present in any needle). All boundary
examples are kernel-decided (`by unfold ...; decide`, `by decide`), not asserted
by prose. `python scripts/ci/generate_umbrella.py` reported
`wrote 2970 unique imports from 2970 modules`, `--check` reported
`umbrella canonical: OK expected=2970 actual=2970 duplicates=0`, and
`lake.exe build` completed successfully (2973 jobs, see `build/b381_build.log`). The
transcription audit passed with exit code 0 (5 new scoped yields in
`scripts/ci/transcription_audit.py` and 5 registry entries).

**This document was produced mechanically by a script, not by a human reviewer.
It is a transcription/structure check only and is NOT legal approval.**

### LocalTax733_11FiveHundredThousandInclusive.lean

独立再抽出（一次資料）による照合・判定。BY-DESIGN / CONFIRMED。
Mechanical (script-generated), not human; transcription/structure check only, NOT legal approval.

- H/T/D/C/U: H（ONLY the 五十万以下 INCLUSIVE ceiling on the 罰金 (fine of at most 500_000 yen) in 地方税法 art. 733_11(1). The other literals (incl. 一年以下), the 構成要件 and 他項他条項 are NOT MODELLED.）,
  T（scoped needle 照合 + transcription yield + kernel 境界5区分 + lake build）,
  D（BY-DESIGN / CONFIRMED — mechanical only）,
  C（当該条文の他の数値・算定式・他項他条項は非介入）,
  U（人間の法的レビューなし、当該期間の法的評価・他条項は未判定）。

- law `325AC0000000226` (地方税法), revision `325AC0000000226_20261101_508AC0000000002`,
  raw snapshot `data/raw/325AC0000000226_20261101_508AC0000000002.law.json`, SHA-256 pin `3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53`,
  article Num 733_11, paragraph 1 (本則),
  `LawBody[2]/MainProvision/MainProvision[3]/Article:733_11/Article#733_11/Paragraph#1/ParagraphSentence/Sentence#1`.

- Normative unit `NORM|2d44dc3f3e5b48955b785573ef37afa6135ecead7ead761d33bcbd230b258f4c` (kind REFERENCE); dependency-free and `NOT_STARTED`.

- Needle 「は報告をしたときは、その違反行為をした者は、一年以下の拘禁刑又は五十万円以下の」；
  ONLY the 五十万以下 INCLUSIVE ceiling on the 罰金 (fine of at most 500_000 yen) in 地方税法 art. 733_11(1). The other literals (incl. 一年以下), the 構成要件 and 他項他条項 are NOT MODELLED. The needle is verbatim inside the pinned article + paragraph
  of the raw snapshot (verbatim scoped hit). Scope verification was scoped to the
  article + paragraph of the source path, not to the whole law text.

- RAW CONTEXT (mandatory decimal-fragment guard): 「前条の規定により申告し、又は報告すべき事項について虚偽の申告又」【は報告をしたときは、その違反行為をした者は、一年以下の拘禁刑又は五十万円以下の】「罰金に処する。」.
  Full paragraph: 「前条の規定により申告し、又は報告すべき事項について虚偽の申告又は報告をしたときは、その違反行為をした者は、一年以下の拘禁刑又は五十万円以下の罰金に処する。」.
  There is NO 「・」 in this paragraph; the chosen kanji numeral 五十万以下 is a
  standalone integer (`standalone_occurrence=True`), never a fractional digit.
  The adjacent 「一年以下」 is unmodelled context — the only spec literal is
  500_000, so no statutory literal 1 is modelled.

- Boundaries: inScopeBool 0 = true (zero), inScopeBool 1 = true (small_input), inScopeBool 499_999 = true (threshold_below), inScopeBool 500_000 = true (threshold_at (inclusive)), inScopeBool 500_001 = false (threshold_above) — 5 distinct categories, all kernel-decided.

- Independent spec states the boundary from statutory literals only
  (single literal 500_000, no impl identifier); universal axiom-free bridge
  (`agree_scope`) by `rfl`. Statutory literals live only in `def specInScope` before
  the first `theorem ` marker. 「五十万以下」 is INCLUSIVE (threshold itself qualifies).

### LocalTax471FiveHundredThousandInclusive.lean

独立再抽出（一次資料）による照合・判定。BY-DESIGN / CONFIRMED。
Mechanical (script-generated), not human; transcription/structure check only, NOT legal approval.

- H/T/D/C/U: H（ONLY the 五十万以下 INCLUSIVE ceiling on the 罰金 (fine of at most 500_000 yen) in 地方税法 art. 471(1). The other literals (incl. 一年以下), the 構成要件 and 他項他条項 are NOT MODELLED.）,
  T（scoped needle 照合 + transcription yield + kernel 境界5区分 + lake build）,
  D（BY-DESIGN / CONFIRMED — mechanical only）,
  C（当該条文の他の数値・算定式・他項他条項は非介入）,
  U（人間の法的レビューなし、当該期間の法的評価・他条項は未判定）。

- law `325AC0000000226` (地方税法), revision `325AC0000000226_20261101_508AC0000000002`,
  raw snapshot `data/raw/325AC0000000226_20261101_508AC0000000002.law.json`, SHA-256 pin `3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53`,
  article Num 471, paragraph 1 (本則),
  `LawBody[2]/MainProvision/MainProvision[2]/Article:471/Article#471/Paragraph#1/ParagraphSentence/Sentence#1`.

- Normative unit `NORM|43d78cb3883b7507b69c0229556303616970c84697096492212a78747b45f8e8` (kind CONDITION); dependency-free and `NOT_STARTED`.

- Needle 「の違反行為をした者は、一年以下の拘禁刑又は五十万円以下」；
  ONLY the 五十万以下 INCLUSIVE ceiling on the 罰金 (fine of at most 500_000 yen) in 地方税法 art. 471(1). The other literals (incl. 一年以下), the 構成要件 and 他項他条項 are NOT MODELLED. The needle is verbatim inside the pinned article + paragraph
  of the raw snapshot (verbatim scoped hit). Scope verification was scoped to the
  article + paragraph of the source path, not to the whole law text.

- RAW CONTEXT (mandatory decimal-fragment guard): 「次の各号のいずれかに該当する場合には、そ」【の違反行為をした者は、一年以下の拘禁刑又は五十万円以下】「の罰金に処する。一前条第一項の規定による徴税吏員の質問に対し」.
  Full paragraph: 「次の各号のいずれかに該当する場合には、その違反行為をした者は、一年以下の拘禁刑又は五十万円以下の罰金に処する。一前条第一項の規定による徴税吏員の質問に対して答弁をせず、又は偽りの陳述をしたとき。二前条第一項の規定による帳簿書類その他の物件の検査又は同条第三項の規定による採取を拒み、妨げ、又は忌避したとき。三前条第一項の規定による物件の提示又は提出の要求に対し、正当な理由がなくこれに応ぜず、又は偽りの記載若しくは記録をした帳簿書類その他の物件（その写しを含む。）を提示し、若しくは提出したとき。」.
  There is NO 「・」 in this paragraph; the chosen kanji numeral 五十万以下 is a
  standalone integer (`standalone_occurrence=True`), never a fractional digit.
  The adjacent 「一年以下」 is unmodelled context — the only spec literal is
  500_000, so no statutory literal 1 is modelled.

- Boundaries: inScopeBool 0 = true (zero), inScopeBool 1 = true (small_input), inScopeBool 499_999 = true (threshold_below), inScopeBool 500_000 = true (threshold_at (inclusive)), inScopeBool 500_001 = false (threshold_above) — 5 distinct categories, all kernel-decided.

- Independent spec states the boundary from statutory literals only
  (single literal 500_000, no impl identifier); universal axiom-free bridge
  (`agree_scope`) by `rfl`. Statutory literals live only in `def specInScope` before
  the first `theorem ` marker. 「五十万以下」 is INCLUSIVE (threshold itself qualifies).

### LocalTax301ThreeHundredThousandInclusive.lean

独立再抽出（一次資料）による照合・判定。BY-DESIGN / CONFIRMED。
Mechanical (script-generated), not human; transcription/structure check only, NOT legal approval.

- H/T/D/C/U: H（ONLY the 三十万以下 INCLUSIVE ceiling on the 罰金 (fine of at most 300_000 yen) in 地方税法 art. 301(1). The other literals (incl. 一年以下), the 構成要件 and 他項他条項 are NOT MODELLED.）,
  T（scoped needle 照合 + transcription yield + kernel 境界5区分 + lake build）,
  D（BY-DESIGN / CONFIRMED — mechanical only）,
  C（当該条文の他の数値・算定式・他項他条項は非介入）,
  U（人間の法的レビューなし、当該期間の法的評価・他条項は未判定）。

- law `325AC0000000226` (地方税法), revision `325AC0000000226_20261101_508AC0000000002`,
  raw snapshot `data/raw/325AC0000000226_20261101_508AC0000000002.law.json`, SHA-256 pin `3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53`,
  article Num 301, paragraph 1 (本則),
  `LawBody[2]/MainProvision/MainProvision[2]/Article:301/Article#301/Paragraph#1/ParagraphSentence/Sentence#1`.

- Normative unit `NORM|e1148f76943f55d61e587924c68a3f6f5e43ebf2119577f12f42a105a8d2c67b` (kind REFERENCE); dependency-free and `NOT_STARTED`.

- Needle 「項の認定を受けたときは、その違反行為をした者は、三十万円以下」；
  ONLY the 三十万以下 INCLUSIVE ceiling on the 罰金 (fine of at most 300_000 yen) in 地方税法 art. 301(1). The other literals (incl. 一年以下), the 構成要件 and 他項他条項 are NOT MODELLED. The needle is verbatim inside the pinned article + paragraph
  of the raw snapshot (verbatim scoped hit). Scope verification was scoped to the
  article + paragraph of the source path, not to the whole law text.

- RAW CONTEXT (mandatory decimal-fragment guard): 「納税管理人について虚偽の申告をし、又は偽りその他不正の手段により同項の承認若しくは同条第二」【項の認定を受けたときは、その違反行為をした者は、三十万円以下】「の罰金に処する。」.
  Full paragraph: 「前条第一項の規定により申告すべき納税管理人について虚偽の申告をし、又は偽りその他不正の手段により同項の承認若しくは同条第二項の認定を受けたときは、その違反行為をした者は、三十万円以下の罰金に処する。」.
  There is NO 「・」 in this paragraph; the chosen kanji numeral 三十万以下 is a
  standalone integer (`standalone_occurrence=True`), never a fractional digit.
  The adjacent 「一年以下」 is unmodelled context — the only spec literal is
  300_000, so no statutory literal 1 is modelled.

- Boundaries: inScopeBool 0 = true (zero), inScopeBool 1 = true (small_input), inScopeBool 299_999 = true (threshold_below), inScopeBool 300_000 = true (threshold_at (inclusive)), inScopeBool 300_001 = false (threshold_above) — 5 distinct categories, all kernel-decided.

- Independent spec states the boundary from statutory literals only
  (single literal 300_000, no impl identifier); universal axiom-free bridge
  (`agree_scope`) by `rfl`. Statutory literals live only in `def specInScope` before
  the first `theorem ` marker. 「三十万以下」 is INCLUSIVE (threshold itself qualifies).

### LocalTax189FiveHundredThousandInclusive.lean

独立再抽出（一次資料）による照合・判定。BY-DESIGN / CONFIRMED。
Mechanical (script-generated), not human; transcription/structure check only, NOT legal approval.

- H/T/D/C/U: H（ONLY the 五十万以下 INCLUSIVE ceiling on the 罰金 (fine of at most 500_000 yen) in 地方税法 art. 189(1). The other literals (incl. 一年以下), the 構成要件 and 他項他条項 are NOT MODELLED.）,
  T（scoped needle 照合 + transcription yield + kernel 境界5区分 + lake build）,
  D（BY-DESIGN / CONFIRMED — mechanical only）,
  C（当該条文の他の数値・算定式・他項他条項は非介入）,
  U（人間の法的レビューなし、当該期間の法的評価・他条項は未判定）。

- law `325AC0000000226` (地方税法), revision `325AC0000000226_20261101_508AC0000000002`,
  raw snapshot `data/raw/325AC0000000226_20261101_508AC0000000002.law.json`, SHA-256 pin `3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53`,
  article Num 189, paragraph 1 (本則),
  `LawBody[2]/MainProvision/MainProvision[1]/Article:189/Article#189/Paragraph#1/ParagraphSentence/Sentence#1`.

- Normative unit `NORM|af2b285dc863447a1e8a135d48e5b35b03b5bcaf5aa7ade9f8dec886b0705167` (kind CONDITION); dependency-free and `NOT_STARTED`.

- Needle 「する場合には、その違反行為をした者は、一年以下の拘禁刑又は五十万円以下の罰金に」；
  ONLY the 五十万以下 INCLUSIVE ceiling on the 罰金 (fine of at most 500_000 yen) in 地方税法 art. 189(1). The other literals (incl. 一年以下), the 構成要件 and 他項他条項 are NOT MODELLED. The needle is verbatim inside the pinned article + paragraph
  of the raw snapshot (verbatim scoped hit). Scope verification was scoped to the
  article + paragraph of the source path, not to the whole law text.

- RAW CONTEXT (mandatory decimal-fragment guard): 「次の各号のいずれかに該当」【する場合には、その違反行為をした者は、一年以下の拘禁刑又は五十万円以下の罰金に】「処する。一前条の規定による帳簿書類その他の物件の検査を拒み、」.
  Full paragraph: 「次の各号のいずれかに該当する場合には、その違反行為をした者は、一年以下の拘禁刑又は五十万円以下の罰金に処する。一前条の規定による帳簿書類その他の物件の検査を拒み、妨げ、又は忌避したとき。二前条第一項の規定による物件の提示又は提出の要求に対し、正当な理由がなくこれに応ぜず、又は偽りの記載若しくは記録をした帳簿書類その他の物件（その写しを含む。）を提示し、若しくは提出したとき。三前条の規定による徴税吏員の質問に対し答弁をしないとき、又は虚偽の答弁をしたとき。」.
  There is NO 「・」 in this paragraph; the chosen kanji numeral 五十万以下 is a
  standalone integer (`standalone_occurrence=True`), never a fractional digit.
  The adjacent 「一年以下」 is unmodelled context — the only spec literal is
  500_000, so no statutory literal 1 is modelled.

- Boundaries: inScopeBool 0 = true (zero), inScopeBool 1 = true (small_input), inScopeBool 499_999 = true (threshold_below), inScopeBool 500_000 = true (threshold_at (inclusive)), inScopeBool 500_001 = false (threshold_above) — 5 distinct categories, all kernel-decided.

- Independent spec states the boundary from statutory literals only
  (single literal 500_000, no impl identifier); universal axiom-free bridge
  (`agree_scope`) by `rfl`. Statutory literals live only in `def specInScope` before
  the first `theorem ` marker. 「五十万以下」 is INCLUSIVE (threshold itself qualifies).

### LocalTax701_36FiveHundredThousandInclusive.lean

独立再抽出（一次資料）による照合・判定。BY-DESIGN / CONFIRMED。
Mechanical (script-generated), not human; transcription/structure check only, NOT legal approval.

- H/T/D/C/U: H（ONLY the 五十万以下 INCLUSIVE ceiling on the 罰金 (fine of at most 500_000 yen) in 地方税法 art. 701_36(1). The other literals (incl. 一年以下), the 構成要件 and 他項他条項 are NOT MODELLED.）,
  T（scoped needle 照合 + transcription yield + kernel 境界5区分 + lake build）,
  D（BY-DESIGN / CONFIRMED — mechanical only）,
  C（当該条文の他の数値・算定式・他項他条項は非介入）,
  U（人間の法的レビューなし、当該期間の法的評価・他条項は未判定）。

- law `325AC0000000226` (地方税法), revision `325AC0000000226_20261101_508AC0000000002`,
  raw snapshot `data/raw/325AC0000000226_20261101_508AC0000000002.law.json`, SHA-256 pin `3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53`,
  article Num 701_36, paragraph 1 (本則),
  `LawBody[2]/MainProvision/MainProvision[3]/Article:701_36/Article#701_36/Paragraph#1/ParagraphSentence/Sentence#1`.

- Normative unit `NORM|c2998c3dd8ebefe13dfdb769e5517f30ab7e31b0457e04ab358c3c347f00b882` (kind CONDITION); dependency-free and `NOT_STARTED`.

- Needle 「をした者は、一年以下の拘禁刑又は五十万円以下の罰金に処」；
  ONLY the 五十万以下 INCLUSIVE ceiling on the 罰金 (fine of at most 500_000 yen) in 地方税法 art. 701_36(1). The other literals (incl. 一年以下), the 構成要件 and 他項他条項 are NOT MODELLED. The needle is verbatim inside the pinned article + paragraph
  of the raw snapshot (verbatim scoped hit). Scope verification was scoped to the
  article + paragraph of the source path, not to the whole law text.

- RAW CONTEXT (mandatory decimal-fragment guard): 「次の各号のいずれかに該当する場合には、その違反行為」【をした者は、一年以下の拘禁刑又は五十万円以下の罰金に処】「する。一前条の規定による帳簿書類その他の物件の検査を拒み、妨」.
  Full paragraph: 「次の各号のいずれかに該当する場合には、その違反行為をした者は、一年以下の拘禁刑又は五十万円以下の罰金に処する。一前条の規定による帳簿書類その他の物件の検査を拒み、妨げ、又は忌避したとき。二前条第一項の規定による物件の提示又は提出の要求に対し、正当な理由がなくこれに応ぜず、又は偽りの記載若しくは記録をした帳簿書類その他の物件（その写しを含む。）を提示し、若しくは提出したとき。三前条の規定による徴税吏員の質問に対し答弁をしないとき、又は虚偽の答弁をしたとき。」.
  There is NO 「・」 in this paragraph; the chosen kanji numeral 五十万以下 is a
  standalone integer (`standalone_occurrence=True`), never a fractional digit.
  The adjacent 「一年以下」 is unmodelled context — the only spec literal is
  500_000, so no statutory literal 1 is modelled.

- Boundaries: inScopeBool 0 = true (zero), inScopeBool 1 = true (small_input), inScopeBool 499_999 = true (threshold_below), inScopeBool 500_000 = true (threshold_at (inclusive)), inScopeBool 500_001 = false (threshold_above) — 5 distinct categories, all kernel-decided.

- Independent spec states the boundary from statutory literals only
  (single literal 500_000, no impl identifier); universal axiom-free bridge
  (`agree_scope`) by `rfl`. Statutory literals live only in `def specInScope` before
  the first `theorem ` marker. 「五十万以下」 is INCLUSIVE (threshold itself qualifies).

