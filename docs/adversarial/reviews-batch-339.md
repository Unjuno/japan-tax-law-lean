# Adversarial review — batch 339

Mechanical (not human) independent re-extraction of five dependency-free,
single-statutory-literal normative units from the pinned e-Gov snapshots of
地方税法 (law 325AC0000000226, revision 325AC0000000226_20261101_508AC0000000002).
No human legal approval is recorded here; every unit remains
`LEGAL_REVIEW_PENDING`.

The needles below were re-extracted independently from the primary sources
(一次資料) and matched verbatim against the pinned raw e-Gov JSON, scoped to the
cited article **and paragraph** of the named `source_path` — never accepted as
a number found merely somewhere in the whole law text. The queue records were
filtered with ONE mmap pass of `build/batch339_candidates.py` over
`build/task_queue.json` (880270457 bytes;
40,098
`NOT_STARTED` records; 378 candidates cached under gitignored
`build/batch339_candidates.json`). Filtering kept law id in
{325AC0000000073, 325AC0000000226}, status `NOT_STARTED`, no dependencies,
verifiable kind, empty `unhandled_conditions`, exact coverage + unique ids,
a source path traversing MainProvision only (no 附則), short scoped text
(<800 chars), a threshold marker (以上 / 以下 / 超え / 以内 / をこえ) and a
kanji numeral >= 2. The candidate cache was built against the CURRENT tree, so
needles already modelled by earlier batches (including batch 337) were excluded.
The 300-character window used by earlier batches was exhausted: every remaining
short candidate was either already modelled or a >= 0.85 near-duplicate of a
modelled unit, so the single mmap script was widened to 800 characters (all
retained needles are still <= 240 characters). One unit
(地方税法 art. 72_2(1)) carries its threshold literal 二億円を超える in the
unit text beyond the verbatim 240-character needle fragment; both the needle
and the unit text are verbatim inside the scoped article + paragraph.

Candidates that FAILED the mandatory pre-validation were REPLACED, never
promoted: 相続税法 art. 38/52 「十分の五以上」 (a 5/10 ratio, not a standalone
statutory literal), rate fragments containing 百分の/千分の or 「・」 decimals,
numeral-only asset counts, concealment/evasion penalty needles that are
near-duplicates (difflib ratio >= 0.85) of already modelled units, and needles
whose pinned article + paragraph does not contain exactly one verbatim hit.
Each finalised unit carries exactly one statutory literal (>= 2) in the
independent spec, attached to its threshold marker; whole needles are absent
from `JapanTaxLaw/*.lean`, the transcription checks, the check registry and the
durable pins (whole-needle search plus a difflib near-duplicate sweep, including
a pairwise sweep among the five picks — all five pairwise ratios are below 0.85).

Each candidate was then pre-validated by importing
`scripts/ci/generate_verification_evidence.py` (module import only, `main()`
NOT run), using `checks_by_module()` (670 modules at selection)
and `tq.build_tasks` for 地方税法 (38,410 tasks)
and 相続税法 (2,775 tasks), and confirming verifiable kind,
empty `unhandled_conditions`, no UNRESOLVED unit, `clause_correspondence` True with basis
`spec numerals / rate ratio in clause`, unit text inside
`scoped_article_text(law, article, needles)`, coverage exact + unique ids, a
source path, SHA-256 pin, revision match, and verbatim law/revision/needle
presence in the article + paragraph of the raw JSON (one scoped hit). All five
units passed (`build/batch339_choose.out`, `MANDATORY_PREVALIDATION_ALL_OK True`;
`build/batch339_final_prevalidation.out`, `MANDATORY_PREVALIDATION_ALL_OK True`).
The generated Spec.lean files were re-checked so that statutory literals live
only inside `def specInScope` before the first `theorem ` marker, with an
independent formula (no implementation identifier), a universal axiom-free
bridge, a Decidable Bool mirror, and 5 distinct kernel-decided boundary
categories in every module. Units are genuine numeric thresholds, never
numeral-only matches; each has one spec literal >= 2 attached to its marker.
「以上」/「以下」/「以内」 are INCLUSIVE; 「を超える」/「超え」 are STRICT. No statutory
literal 1 is used as a threshold value in any spec (single spec literals:
3_000_000, 200_000_000, 3, 20, 2). The single-literal `百分のN` rule does not
apply to any of these units. All boundary examples are kernel-decided
(`by unfold ...; decide`, `by decide`), not asserted by prose.

**This document was produced mechanically by a script, not by a human reviewer.
It is a transcription/structure check only and is NOT legal approval.**

### LocalTax71_35AccumulatedTaxOver3MStrict.lean

独立再抽出（一次資料）による照合・判定。BY-DESIGN / CONFIRMED。
Mechanical (script-generated), not human; transcription/structure check only, NOT legal approval.

- H/T/D/C/U: H（ONLY the 三百万円を超える (accumulated additional tax amount > 3000000) STRICT floor in 地方税法 art. 71_35(5) for the 不申告加算金額 recomputation. The 加算後累積納入税額 computation, the 前二項の規定にかかわらず clause, the 各号 rate brackets and 他項他条項 are NOT MODELLED.）,
  T（scoped needle 照合 + transcription yield + kernel 境界5区分 + lake build）,
  D（BY-DESIGN / CONFIRMED — mechanical only）,
  C（当該条文の他の数値・算定式・他項他条項は非介入）,
  U（人間の法的レビューなし、当該期間の法的評価・他条項は未判定）。

- law `325AC0000000226` (地方税法), revision `325AC0000000226_20261101_508AC0000000002`,
  raw snapshot `data/raw/325AC0000000226_20261101_508AC0000000002.law.json`, SHA-256 pin `3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53`,
  article Num 71_35, paragraph 5 (本則),
  `LawBody[2]/MainProvision/MainProvision[1]/Article:71_35/Article#71_35/Paragraph#5/ParagraphSentence/Sentence#1`.

- Normative unit `NORM|9e855c50ad7cd34883bf53e0e6d103dde1d3f4c38a0f9d5555a2b9c14cdb851c` (kind EXCEPTION); dependency-free and `NOT_STARTED`.

- Needle 「第三項の規定に該当する場合において、加算後累積納入税額（当該加算後累積納入税額の計算の基礎となつた事実のうちに同項各号に規定する納入申告、決定又は更正前の税額（還付金の額に相当する税額を含む。）の計算の基礎とされていなかつたことについて当該特別徴収義務者の責めに帰すべき事由がないと認められるものがあるときは、その事実に基づく税額として政令で定めるところにより計算した金額を控除した税額）が三百万円を超えるときは、同項に規定する不申告加算金額は、前二項の規定にかかわらず、加算後累」；
  ONLY the 三百万円を超える (accumulated additional tax amount > 3000000) STRICT floor in 地方税法 art. 71_35(5) for the 不申告加算金額 recomputation. The 加算後累積納入税額 computation, the 前二項の規定にかかわらず clause, the 各号 rate brackets and 他項他条項 are NOT MODELLED. The needle is verbatim and unique in the pinned article + paragraph
  of the raw snapshot (one scoped hit). Scope verification was scoped to the
  article + paragraph of the source path, not to the whole law text.

- Boundaries: inScopeBool 0 = false (zero), inScopeBool 1 = false (small_input), inScopeBool 2_999_999 = false (threshold_below), inScopeBool 3_000_000 = false (threshold_at (exclusive)), inScopeBool 3_000_001 = true (threshold_above) — 5 distinct categories, all kernel-decided.

- Independent spec states the boundary from statutory literals only
  (single literal 3_000_000, no impl identifier); universal axiom-free bridge
  (`agree_scope`) by `rfl`. Statutory literals live only in `def specInScope` before
  the first `theorem ` marker. 「三百万円を超える」 is STRICT (threshold itself does NOT qualify).

### LocalTax72_2CapitalOver200MStrict.lean

独立再抽出（一次資料）による照合・判定。BY-DESIGN / CONFIRMED。
Mechanical (script-generated), not human; transcription/structure check only, NOT legal approval.

- H/T/D/C/U: H（ONLY the 二億円を超える (adjusted paid-in capital > 200000000) STRICT floor for the 完全支配関係/配当・払戻し exception in 地方税法 art. 72_2(1) item (2). The みなし共有 stock condition, the 剰余金の配当又は出資の払戻し adjustment, the （１）に掲げる法人 carve-out and 他項他条項 are NOT MODELLED.）,
  T（scoped needle 照合 + transcription yield + kernel 境界5区分 + lake build）,
  D（BY-DESIGN / CONFIRMED — mechanical only）,
  C（当該条文の他の数値・算定式・他項他条項は非介入）,
  U（人間の法的レビューなし、当該期間の法的評価・他条項は未判定）。

- law `325AC0000000226` (地方税法), revision `325AC0000000226_20261101_508AC0000000002`,
  raw snapshot `data/raw/325AC0000000226_20261101_508AC0000000002.law.json`, SHA-256 pin `3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53`,
  article Num 72_2, paragraph 1 (本則),
  `LawBody[2]/MainProvision/MainProvision[1]/Article:72_2/Article#72_2/Paragraph#1/Item#1/Subitem1#2/Subitem2#2/Subitem2Sentence/Sentence#1`.

- Normative unit `NORM|0b354c0daa5fe97a6958c9343e65b0435beafa92cdd1531f4a8a686b84d1ce8d` (kind EXCEPTION); dependency-free and `NOT_STARTED`.

- Needle 「法人との間に完全支配関係がある全ての特定法人が有する株式及び出資の全部を当該全ての特定法人のうちいずれか一のものが有するものとみなした場合において当該いずれか一のものと当該法人との間に当該いずれか一のものによる完全支配関係があることとなるときの当該法人のうち払込資本の額（地方税法等の一部を改正する法律（令和六年法律第四号）の公布の日以後に、特定親法人（当該事業年度において当該法人と他の法人との間に当該他の法人による完全支配関係がある場合における当該他の法人をいう。以下（２）に」；
  ONLY the 二億円を超える (adjusted paid-in capital > 200000000) STRICT floor for the 完全支配関係/配当・払戻し exception in 地方税法 art. 72_2(1) item (2). The みなし共有 stock condition, the 剰余金の配当又は出資の払戻し adjustment, the （１）に掲げる法人 carve-out and 他項他条項 are NOT MODELLED. The needle is verbatim and unique in the pinned article + paragraph
  of the raw snapshot (one scoped hit). Scope verification was scoped to the
  article + paragraph of the source path, not to the whole law text.

- Boundaries: inScopeBool 0 = false (zero), inScopeBool 1 = false (small_input), inScopeBool 199_999_999 = false (threshold_below), inScopeBool 200_000_000 = false (threshold_at (exclusive)), inScopeBool 200_000_001 = true (threshold_above) — 5 distinct categories, all kernel-decided.

- Independent spec states the boundary from statutory literals only
  (single literal 200_000_000, no impl identifier); universal axiom-free bridge
  (`agree_scope`) by `rfl`. Statutory literals live only in `def specInScope` before
  the first `theorem ` marker. 「二億円を超える」 is STRICT (threshold itself does NOT qualify).

### LocalTax72_43OfficesAtLeast3Inclusive.lean

独立再抽出（一次資料）による照合・判定。BY-DESIGN / CONFIRMED。
Mechanical (script-generated), not human; transcription/structure check only, NOT legal approval.

- H/T/D/C/U: H（ONLY the 三以上 (three or more branch offices/factories/other offices) INCLUSIVE office-count floor in 地方税法 art. 72_43(2). The 二分の一以上 and 三分の二以上 shareholding ratios, the 所長等 past-business and 容認 conditions, the 事業税負担不当減少 result element and 他項他条項 are NOT MODELLED.）,
  T（scoped needle 照合 + transcription yield + kernel 境界5区分 + lake build）,
  D（BY-DESIGN / CONFIRMED — mechanical only）,
  C（当該条文の他の数値・算定式・他項他条項は非介入）,
  U（人間の法的レビューなし、当該期間の法的評価・他条項は未判定）。

- law `325AC0000000226` (地方税法), revision `325AC0000000226_20261101_508AC0000000002`,
  raw snapshot `data/raw/325AC0000000226_20261101_508AC0000000002.law.json`, SHA-256 pin `3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53`,
  article Num 72_43, paragraph 2 (本則),
  `LawBody[2]/MainProvision/MainProvision[1]/Article:72_43/Article#72_43/Paragraph#2/ParagraphSentence/Sentence#1`.

- Normative unit `NORM|409d6723ecea594f04c9c59a3fb59a3a31343ba7c4c2446515ef458b7f6d5e49` (kind EXCEPTION); dependency-free and `NOT_STARTED`.

- Needle 「前項の規定は、三以上の支店、工場その他の事務所又は事業所（以下この項において「事業所等」という。）を有する法人で、その事業所等の二分の一以上に当たる事業所等につき、当該事業所等の所長、主任その他の当該事業所等に係る事業の主宰者又は当該主宰者の親族その他の当該主宰者と政令で定める特殊の関係のある個人（以下この項において「所長等」という。）が前に当該事業所等において個人として事業を営んでいた事実があり、かつ、当該所長等の有するその法人の株式の数又は出資の金額の合計額がその法人の発」；
  ONLY the 三以上 (three or more branch offices/factories/other offices) INCLUSIVE office-count floor in 地方税法 art. 72_43(2). The 二分の一以上 and 三分の二以上 shareholding ratios, the 所長等 past-business and 容認 conditions, the 事業税負担不当減少 result element and 他項他条項 are NOT MODELLED. The needle is verbatim and unique in the pinned article + paragraph
  of the raw snapshot (one scoped hit). Scope verification was scoped to the
  article + paragraph of the source path, not to the whole law text.

- Boundaries: inScopeBool 0 = false (zero), inScopeBool 1 = false (small_input), inScopeBool 2 = false (threshold_below), inScopeBool 3 = true (threshold_at (inclusive)), inScopeBool 4 = true (threshold_above) — 5 distinct categories, all kernel-decided.

- Independent spec states the boundary from statutory literals only
  (single literal 3, no impl identifier); universal axiom-free bridge
  (`agree_scope`) by `rfl`. Statutory literals live only in `def specInScope` before
  the first `theorem ` marker. 「三以上」 is INCLUSIVE (threshold itself qualifies).

### LocalTax419InspectionAtLeast20DaysInclusive.lean

独立再抽出（一次資料）による照合・判定。BY-DESIGN / CONFIRMED。
Mechanical (script-generated), not human; transcription/structure check only, NOT legal approval.

- H/T/D/C/U: H（ONLY the 二十日以上 (twenty or more days) INCLUSIVE public-inspection period from the preparation date in 地方税法 art. 419(6). The 第四項 preparation condition, the 電磁的記録 book substitute, the 土地/家屋 fixed-asset taxpayer inspection duty and 他項他条項 are NOT MODELLED.）,
  T（scoped needle 照合 + transcription yield + kernel 境界5区分 + lake build）,
  D（BY-DESIGN / CONFIRMED — mechanical only）,
  C（当該条文の他の数値・算定式・他項他条項は非介入）,
  U（人間の法的レビューなし、当該期間の法的評価・他条項は未判定）。

- law `325AC0000000226` (地方税法), revision `325AC0000000226_20261101_508AC0000000002`,
  raw snapshot `data/raw/325AC0000000226_20261101_508AC0000000002.law.json`, SHA-256 pin `3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53`,
  article Num 419, paragraph 6 (本則),
  `LawBody[2]/MainProvision/MainProvision[2]/Article:419/Article#419/Paragraph#6/ParagraphSentence/Sentence#1`.

- Normative unit `NORM|3f25fa5b9e25ea283247de01bc1e984d8dfe78c5faf770835212e12483aa2d48` (kind CONDITION); dependency-free and `NOT_STARTED`.

- Needle 「市町村長は、第四項の規定によつて、土地価格等縦覧帳簿又は家屋価格等縦覧帳簿を作成した場合においては、その作成の日から二十日以上の期間、その指定する場所において、当該土地価格等縦覧帳簿若しくはその写し（当該土地価格等縦覧帳簿の作成が前項の規定により電磁的記録の作成をもつて行われている場合にあつては、当該土地価格等縦覧帳簿に記録をされている事項を記載した書類。次項において同じ。）を当該市町村内に所在する土地に対して課する固定資産税の納税者の縦覧に供し、又は家屋価格等縦覧帳簿若しく」；
  ONLY the 二十日以上 (twenty or more days) INCLUSIVE public-inspection period from the preparation date in 地方税法 art. 419(6). The 第四項 preparation condition, the 電磁的記録 book substitute, the 土地/家屋 fixed-asset taxpayer inspection duty and 他項他条項 are NOT MODELLED. The needle is verbatim and unique in the pinned article + paragraph
  of the raw snapshot (one scoped hit). Scope verification was scoped to the
  article + paragraph of the source path, not to the whole law text.

- Boundaries: inScopeBool 0 = false (zero), inScopeBool 1 = false (small_input), inScopeBool 19 = false (threshold_below), inScopeBool 20 = true (threshold_at (inclusive)), inScopeBool 21 = true (threshold_above) — 5 distinct categories, all kernel-decided.

- Independent spec states the boundary from statutory literals only
  (single literal 20, no impl identifier); universal axiom-free bridge
  (`agree_scope`) by `rfl`. Statutory literals live only in `def specInScope` before
  the first `theorem ` marker. 「二十日以上」 is INCLUSIVE (threshold itself qualifies).

### LocalTax603_2_2ExemptionPeriodOver2YearsStrict.lean

独立再抽出（一次資料）による照合・判定。BY-DESIGN / CONFIRMED。
Mechanical (script-generated), not human; transcription/structure check only, NOT legal approval.

- H/T/D/C/U: H（ONLY the 二年を超える (construction/development period normally exceeding two years) STRICT year floor in 地方税法 art. 603_2_2(1), authorising extension of the 納税義務の免除に係る期間. The 二年を経過する日までの期間 base period, the 五年を超えない範囲内 extension ceiling, the 市町村長認定 and 確認 conditions and 他項他条項 are NOT MODELLED.）,
  T（scoped needle 照合 + transcription yield + kernel 境界5区分 + lake build）,
  D（BY-DESIGN / CONFIRMED — mechanical only）,
  C（当該条文の他の数値・算定式・他項他条項は非介入）,
  U（人間の法的レビューなし、当該期間の法的評価・他条項は未判定）。

- law `325AC0000000226` (地方税法), revision `325AC0000000226_20261101_508AC0000000002`,
  raw snapshot `data/raw/325AC0000000226_20261101_508AC0000000002.law.json`, SHA-256 pin `3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53`,
  article Num 603_2_2, paragraph 1 (本則),
  `LawBody[2]/MainProvision/MainProvision[2]/Article:603_2_2/Article#603_2_2/Paragraph#1/ParagraphSentence/Sentence#1`.

- Normative unit `NORM|040068f9a106a0f172688d98c7157cefc7be09fe6250fcf54df11f83d4a00762` (kind EXCEPTION); dependency-free and `NOT_STARTED`.

- Needle 「市町村は、土地の所有者等が、その所有する土地を前条第一項の規定に該当する土地（以下本項において「免除土地」という。）として使用し、又は使用させようとする場合において、市町村長が当該事実を認定したところに基づいて定める日から二年を経過する日までの期間（当該認定に係る建物若しくは構築物の建設又は特定施設の整備に要する期間が通常二年を超えることその他その期間を延長することにつきやむを得ない理由があると市町村長が認める場合には、土地の所有者等の申請に基づき五年を超えない範囲内で市町村」；
  ONLY the 二年を超える (construction/development period normally exceeding two years) STRICT year floor in 地方税法 art. 603_2_2(1), authorising extension of the 納税義務の免除に係る期間. The 二年を経過する日までの期間 base period, the 五年を超えない範囲内 extension ceiling, the 市町村長認定 and 確認 conditions and 他項他条項 are NOT MODELLED. The needle is verbatim and unique in the pinned article + paragraph
  of the raw snapshot (one scoped hit). Scope verification was scoped to the
  article + paragraph of the source path, not to the whole law text.

- Boundaries: inScopeBool 0 = false (zero), inScopeBool 1 = false (small_input), inScopeBool 1 = false (threshold_below), inScopeBool 2 = false (threshold_at (exclusive)), inScopeBool 3 = true (threshold_above) — 5 distinct categories, all kernel-decided.

- Independent spec states the boundary from statutory literals only
  (single literal 2, no impl identifier); universal axiom-free bridge
  (`agree_scope`) by `rfl`. Statutory literals live only in `def specInScope` before
  the first `theorem ` marker. 「二年を超える」 is STRICT (threshold itself does NOT qualify).

