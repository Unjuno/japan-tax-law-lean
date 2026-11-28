# Adversarial review — batch 343

Mechanical (not human) independent re-extraction of five dependency-free,
single-statutory-literal normative units from the pinned e-Gov snapshots of
相続税法 (law 325AC0000000073, revision 325AC0000000073_20260401_506AC0000000008), 地方税法 (law 325AC0000000226, revision 325AC0000000226_20261101_508AC0000000002).
No human legal approval is recorded here; every unit remains
`LEGAL_REVIEW_PENDING`.

The needles below were re-extracted independently from the primary sources
(一次資料) and matched verbatim against the pinned raw e-Gov JSON, scoped to the
cited article **and paragraph** of the named `source_path` — never accepted as
a number found merely somewhere in the whole law text. The queue records were
filtered with ONE mmap pass of `build/batch343_candidates.py` over
`build/task_queue.json` (880269937 bytes;
40,078
`NOT_STARTED` records; 366 candidates cached under gitignored
`build/batch343_candidates.json`). Filtering kept law id in
{325AC0000000073, 325AC0000000226}, status `NOT_STARTED`, no dependencies,
verifiable kind, empty `unhandled_conditions`, exact coverage + unique ids,
a source path traversing MainProvision only (no 附則), short scoped text
(<800 chars), a threshold marker (以上 / 以下 / 超え / 以内 / をこえ) and a
kanji numeral >= 2. The candidate cache was built against the CURRENT tree, so
needles already modelled by earlier batches (including batch 341) were excluded.
Every retained needle is a short (<= 240 character) verbatim substring of the
unit text; the unit texts themselves (up to ~500 characters in the queue) carry
the statutory threshold where the shorter fragment sometimes cannot. In every
finalised unit both the needle and the unit text are verbatim inside the scoped
article + paragraph of the pinned raw JSON.

Candidates that FAILED the mandatory pre-validation were REPLACED, never
promoted: 相続税法 art. 38/52 「十分の五以上」 (a 5/10 ratio, not a standalone
statutory literal), rate fragments containing 百分の/千分の or 「・」 decimals,
numeral-only asset counts, concealment/evasion penalty needles that are
near-duplicates (difflib ratio >= 0.85) of already modelled units, and needles
absent from the pinned article + paragraph of the raw JSON.
Each finalised unit carries exactly one statutory literal (>= 2) in the
independent spec, attached to its threshold marker; whole needles are absent
from `JapanTaxLaw/*.lean`, the transcription checks, the check registry and the
durable pins (whole-needle search plus a difflib near-duplicate sweep, including
a pairwise sweep among the five picks — all five pairwise ratios are below 0.85).

Each candidate was then pre-validated by importing
`scripts/ci/generate_verification_evidence.py` (module import only, `main()`
NOT run), using `checks_by_module()` (680 modules at selection)
and `tq.build_tasks` for 地方税法 (38,410 tasks)
and 相続税法 (2,775 tasks), and confirming verifiable kind,
empty `unhandled_conditions`, no UNRESOLVED unit, `clause_correspondence` True with basis
`spec numerals / rate ratio in clause`, unit text inside
`scoped_article_text(law, article, needles)`, coverage exact + unique ids, a
source path, SHA-256 pin, revision match, and verbatim law/revision/needle
presence in the article + paragraph of the raw JSON (verbatim scoped hit). All five
units passed (`build/batch343_choose.out`, `MANDATORY_PREVALIDATION_ALL_OK True`;
`build/batch343_final_prevalidation.out`, `MANDATORY_PREVALIDATION_ALL_OK True`).
The generated Spec.lean files were re-checked so that statutory literals live
only inside `def specInScope` before the first `theorem ` marker, with an
independent formula (no implementation identifier), a universal axiom-free
bridge, a Decidable Bool mirror, and 5 distinct kernel-decided boundary
categories in every module. Units are genuine numeric thresholds, never
numeral-only matches; each has one spec literal >= 2 attached to its marker.
「以上」/「以下」/「以内」 are INCLUSIVE; 「を超える」/「超え」 are STRICT. No statutory
literal 1 is used as a threshold value in any spec (single spec literals:
2, 60, 10_000_000, 10, 3). The single-literal `百分のN` rule does not
apply to any of these units. All boundary examples are kernel-decided
(`by unfold ...; decide`, `by decide`), not asserted by prose.

**This document was produced mechanically by a script, not by a human reviewer.
It is a transcription/structure check only and is NOT legal approval.**

### LocalTax321_8_2CorrectionRequestTwoMonthsInclusive.lean

独立再抽出（一次資料）による照合・判定。BY-DESIGN / CONFIRMED。
Mechanical (script-generated), not human; transcription/structure check only, NOT legal approval.

- H/T/D/C/U: H（ONLY the 二月以内 (correction request made within two months of the tax-office correction notice) INCLUSIVE deadline in 地方税法 art. 321_8_2(1) for the 法人税割額 correction request. The 前条申告書 conditions, the 総務省令 delegation and 他項他条項 are NOT MODELLED.）,
  T（scoped needle 照合 + transcription yield + kernel 境界5区分 + lake build）,
  D（BY-DESIGN / CONFIRMED — mechanical only）,
  C（当該条文の他の数値・算定式・他項他条項は非介入）,
  U（人間の法的レビューなし、当該期間の法的評価・他条項は未判定）。

- law `325AC0000000226` (地方税法), revision `325AC0000000226_20261101_508AC0000000002`,
  raw snapshot `data/raw/325AC0000000226_20261101_508AC0000000002.law.json`, SHA-256 pin `3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53`,
  article Num 321_8_2, paragraph 1 (本則),
  `LawBody[2]/MainProvision/MainProvision[2]/Article:321_8_2/Article#321_8_2/Paragraph#1/ParagraphSentence/Sentence#1`.

- Normative unit `NORM|8b7daf645472f4258fddbc1a22a31a6a31eb28e500cca1b9a6e835d029bcb18b` (kind REFERENCE); dependency-free and `NOT_STARTED`.

- Needle 「国の税務官署が当該更正の通知をした日から二月以内に限り、総務省令の定めるところにより、市町村長に対し、当該法人税額又は法人税割額につき、更正の請求をすることができる。」；
  ONLY the 二月以内 (correction request made within two months of the tax-office correction notice) INCLUSIVE deadline in 地方税法 art. 321_8_2(1) for the 法人税割額 correction request. The 前条申告書 conditions, the 総務省令 delegation and 他項他条項 are NOT MODELLED. The needle is verbatim and unique in the pinned article + paragraph
  of the raw snapshot (verbatim scoped hit). Scope verification was scoped to the
  article + paragraph of the source path, not to the whole law text.

- Boundaries: inScopeBool 0 = true (zero), inScopeBool 1 = true (small_input), inScopeBool 1 = true (threshold_below), inScopeBool 2 = true (threshold_at (inclusive)), inScopeBool 3 = false (threshold_above) — 5 distinct categories, all kernel-decided.

- Independent spec states the boundary from statutory literals only
  (single literal 2, no impl identifier); universal axiom-free bridge
  (`agree_scope`) by `rfl`. Statutory literals live only in `def specInScope` before
  the first `theorem ` marker. 「二月以内」 is INCLUSIVE (threshold itself qualifies).

### InheritTax21_9_4DonorAge60Inclusive.lean

独立再抽出（一次資料）による照合・判定。BY-DESIGN / CONFIRMED。
Mechanical (script-generated), not human; transcription/structure check only, NOT legal approval.

- H/T/D/C/U: H（ONLY the 六十歳以上 (donor aged 60 or over) INCLUSIVE age floor in 相続税法 art. 21_9(4) for the adoptive-heir exception. The 十八歳以上 donee age, the 養子/推定相続人 status and 他項他条項 are NOT MODELLED.）,
  T（scoped needle 照合 + transcription yield + kernel 境界5区分 + lake build）,
  D（BY-DESIGN / CONFIRMED — mechanical only）,
  C（当該条文の他の数値・算定式・他項他条項は非介入）,
  U（人間の法的レビューなし、当該期間の法的評価・他条項は未判定）。

- law `325AC0000000073` (相続税法), revision `325AC0000000073_20260401_506AC0000000008`,
  raw snapshot `data/raw/325AC0000000073_20260401_506AC0000000008.law.json`, SHA-256 pin `c01bb9be910ce849c82e26f1dd5d262ddf5bb55a1bf042512451460f275043a7`,
  article Num 21_9, paragraph 4 (本則),
  `LawBody[3]/MainProvision/MainProvision[1]/Article:21_9/Article#21_9/Paragraph#4/ParagraphSentence/Sentence#1`.

- Normative unit `NORM|fb0b5da85334f82ea042727b53d93e703956aaa7be12d6d19fb6f7b8deb3a9cb` (kind EXCEPTION); dependency-free and `NOT_STARTED`.

- Needle 「六十歳以上の者からの贈与により財産を取得した場合にその年の中途においてその者の養子となつたこと」；
  ONLY the 六十歳以上 (donor aged 60 or over) INCLUSIVE age floor in 相続税法 art. 21_9(4) for the adoptive-heir exception. The 十八歳以上 donee age, the 養子/推定相続人 status and 他項他条項 are NOT MODELLED. The needle is verbatim and unique in the pinned article + paragraph
  of the raw snapshot (verbatim scoped hit). Scope verification was scoped to the
  article + paragraph of the source path, not to the whole law text.

- Boundaries: inScopeBool 0 = false (zero), inScopeBool 1 = false (small_input), inScopeBool 59 = false (threshold_below), inScopeBool 60 = true (threshold_at (inclusive)), inScopeBool 61 = true (threshold_above) — 5 distinct categories, all kernel-decided.

- Independent spec states the boundary from statutory literals only
  (single literal 60, no impl identifier); universal axiom-free bridge
  (`agree_scope`) by `rfl`. Statutory literals live only in `def specInScope` before
  the first `theorem ` marker. 「六十歳以上」 is INCLUSIVE (threshold itself qualifies).

### LocalTax144_41FineExcess10MStrict.lean

独立再抽出（一次資料）による照合・判定。BY-DESIGN / CONFIRMED。
Mechanical (script-generated), not human; transcription/structure check only, NOT legal approval.

- H/T/D/C/U: H（ONLY the 千万円を超える (unpaid, evaded or refunded amount exceeding 10,000,000 yen) STRICT floor in 地方税法 art. 144_41(4) for the enhanced fine ceiling. The 情状により discretion, the 額以下 cap and 他項他条項 are NOT MODELLED.）,
  T（scoped needle 照合 + transcription yield + kernel 境界5区分 + lake build）,
  D（BY-DESIGN / CONFIRMED — mechanical only）,
  C（当該条文の他の数値・算定式・他項他条項は非介入）,
  U（人間の法的レビューなし、当該期間の法的評価・他条項は未判定）。

- law `325AC0000000226` (地方税法), revision `325AC0000000226_20261101_508AC0000000002`,
  raw snapshot `data/raw/325AC0000000226_20261101_508AC0000000002.law.json`, SHA-256 pin `3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53`,
  article Num 144_41, paragraph 4 (本則),
  `LawBody[2]/MainProvision/MainProvision[1]/Article:144_41/Article#144_41/Paragraph#4/ParagraphSentence/Sentence#1`.

- Normative unit `NORM|f696b37841b62e958f180dc7b5f7c653a65b30b991f16bb531cc54013131f3da` (kind EXCEPTION); dependency-free and `NOT_STARTED`.

- Needle 「当該各項の罰金の額は、当該各項の規定にかかわらず、千万円を超える額でその納入しなかつた金額、免れた税額又は還付を受けた金額に相当する額以下の額とすることができる。」；
  ONLY the 千万円を超える (unpaid, evaded or refunded amount exceeding 10,000,000 yen) STRICT floor in 地方税法 art. 144_41(4) for the enhanced fine ceiling. The 情状により discretion, the 額以下 cap and 他項他条項 are NOT MODELLED. The needle is verbatim and unique in the pinned article + paragraph
  of the raw snapshot (verbatim scoped hit). Scope verification was scoped to the
  article + paragraph of the source path, not to the whole law text.

- Boundaries: inScopeBool 0 = false (zero), inScopeBool 1 = false (small_input), inScopeBool 9_999_999 = false (threshold_below), inScopeBool 10_000_000 = false (threshold_at (exclusive)), inScopeBool 10_000_001 = true (threshold_above) — 5 distinct categories, all kernel-decided.

- Independent spec states the boundary from statutory literals only
  (single literal 10_000_000, no impl identifier); universal axiom-free bridge
  (`agree_scope`) by `rfl`. Statutory literals live only in `def specInScope` before
  the first `theorem ` marker. 「千万円を超える」 is STRICT (threshold itself does NOT qualify).

### LocalTax144_22ExciseTenYearsInclusive.lean

独立再抽出（一次資料）による照合・判定。BY-DESIGN / CONFIRMED。
Mechanical (script-generated), not human; transcription/structure check only, NOT legal approval.

- H/T/D/C/U: H（ONLY the 十年以下 (imprisonment for at most ten years) INCLUSIVE ceiling in 地方税法 art. 144_22(1) for the 免税軽油 evasion offence. The 千万円以下 fine, the 併科 and 他項他条項 are NOT MODELLED.）,
  T（scoped needle 照合 + transcription yield + kernel 境界5区分 + lake build）,
  D（BY-DESIGN / CONFIRMED — mechanical only）,
  C（当該条文の他の数値・算定式・他項他条項は非介入）,
  U（人間の法的レビューなし、当該期間の法的評価・他条項は未判定）。

- law `325AC0000000226` (地方税法), revision `325AC0000000226_20261101_508AC0000000002`,
  raw snapshot `data/raw/325AC0000000226_20261101_508AC0000000002.law.json`, SHA-256 pin `3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53`,
  article Num 144_22, paragraph 1 (本則),
  `LawBody[2]/MainProvision/MainProvision[1]/Article:144_22/Article#144_22/Paragraph#1/ParagraphSentence/Sentence#1`.

- Normative unit `NORM|4a60db1615e6b7dcd5a2dbd925dc871d77780f823e173d0120e99e6400ca243f` (kind CONDITION); dependency-free and `NOT_STARTED`.

- Needle 「免税証の交付を受け、免税軽油の引取りを行つたときは、その違反行為をした者は、十年以下の拘禁刑若し」；
  ONLY the 十年以下 (imprisonment for at most ten years) INCLUSIVE ceiling in 地方税法 art. 144_22(1) for the 免税軽油 evasion offence. The 千万円以下 fine, the 併科 and 他項他条項 are NOT MODELLED. The needle is verbatim and unique in the pinned article + paragraph
  of the raw snapshot (verbatim scoped hit). Scope verification was scoped to the
  article + paragraph of the source path, not to the whole law text.

- Boundaries: inScopeBool 0 = true (zero), inScopeBool 1 = true (small_input), inScopeBool 9 = true (threshold_below), inScopeBool 10 = true (threshold_at (inclusive)), inScopeBool 11 = false (threshold_above) — 5 distinct categories, all kernel-decided.

- Independent spec states the boundary from statutory literals only
  (single literal 10, no impl identifier); universal axiom-free bridge
  (`agree_scope`) by `rfl`. Statutory literals live only in `def specInScope` before
  the first `theorem ` marker. 「十年以下」 is INCLUSIVE (threshold itself qualifies).

### LocalTax724WaterBenefitThreeYearsInclusive.lean

独立再抽出（一次資料）による照合・判定。BY-DESIGN / CONFIRMED。
Mechanical (script-generated), not human; transcription/structure check only, NOT legal approval.

- H/T/D/C/U: H（ONLY the 三年以下 (imprisonment for at most three years) INCLUSIVE ceiling in 地方税法 art. 724(1) for the 水利地益税等 evasion offence. The 百万円以下 fine, the 併科 and 他項他条項 are NOT MODELLED.）,
  T（scoped needle 照合 + transcription yield + kernel 境界5区分 + lake build）,
  D（BY-DESIGN / CONFIRMED — mechanical only）,
  C（当該条文の他の数値・算定式・他項他条項は非介入）,
  U（人間の法的レビューなし、当該期間の法的評価・他条項は未判定）。

- law `325AC0000000226` (地方税法), revision `325AC0000000226_20261101_508AC0000000002`,
  raw snapshot `data/raw/325AC0000000226_20261101_508AC0000000002.law.json`, SHA-256 pin `3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53`,
  article Num 724, paragraph 1 (本則),
  `LawBody[2]/MainProvision/MainProvision[3]/Article:724/Article#724/Paragraph#1/ParagraphSentence/Sentence#1`.

- Normative unit `NORM|00612064b8fe4bfd2c0215113598132faceb6146ea9851ab7588653444530554` (kind CONDITION); dependency-free and `NOT_STARTED`.

- Needle 「水利地益税等の全部又は一部を免れたときは、その違反行為をした者は、三年以下の拘禁刑若し」；
  ONLY the 三年以下 (imprisonment for at most three years) INCLUSIVE ceiling in 地方税法 art. 724(1) for the 水利地益税等 evasion offence. The 百万円以下 fine, the 併科 and 他項他条項 are NOT MODELLED. The needle is verbatim and unique in the pinned article + paragraph
  of the raw snapshot (verbatim scoped hit). Scope verification was scoped to the
  article + paragraph of the source path, not to the whole law text.

- Boundaries: inScopeBool 0 = true (zero), inScopeBool 1 = true (small_input), inScopeBool 2 = true (threshold_below), inScopeBool 3 = true (threshold_at (inclusive)), inScopeBool 4 = false (threshold_above) — 5 distinct categories, all kernel-decided.

- Independent spec states the boundary from statutory literals only
  (single literal 3, no impl identifier); universal axiom-free bridge
  (`agree_scope`) by `rfl`. Statutory literals live only in `def specInScope` before
  the first `theorem ` marker. 「三年以下」 is INCLUSIVE (threshold itself qualifies).

