# Adversarial review — batch 341

Mechanical (not human) independent re-extraction of five dependency-free,
single-statutory-literal normative units from the pinned e-Gov snapshots of
相続税法 (law 325AC0000000073, revision 325AC0000000073_20260401_506AC0000000008), 地方税法 (law 325AC0000000226, revision 325AC0000000226_20261101_508AC0000000002).
No human legal approval is recorded here; every unit remains
`LEGAL_REVIEW_PENDING`.

The needles below were re-extracted independently from the primary sources
(一次資料) and matched verbatim against the pinned raw e-Gov JSON, scoped to the
cited article **and paragraph** of the named `source_path` — never accepted as
a number found merely somewhere in the whole law text. The queue records were
filtered with ONE mmap pass of `build/batch341_candidates.py` over
`build/task_queue.json` (880270223 bytes;
40,089
`NOT_STARTED` records; 370 candidates cached under gitignored
`build/batch341_candidates.json`). Filtering kept law id in
{325AC0000000073, 325AC0000000226}, status `NOT_STARTED`, no dependencies,
verifiable kind, empty `unhandled_conditions`, exact coverage + unique ids,
a source path traversing MainProvision only (no 附則), short scoped text
(<800 chars), a threshold marker (以上 / 以下 / 超え / 以内 / をこえ) and a
kanji numeral >= 2. The candidate cache was built against the CURRENT tree, so
needles already modelled by earlier batches (including batch 339) were excluded.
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
NOT run), using `checks_by_module()` (675 modules at selection)
and `tq.build_tasks` for 地方税法 (38,410 tasks)
and 相続税法 (2,775 tasks), and confirming verifiable kind,
empty `unhandled_conditions`, no UNRESOLVED unit, `clause_correspondence` True with basis
`spec numerals / rate ratio in clause`, unit text inside
`scoped_article_text(law, article, needles)`, coverage exact + unique ids, a
source path, SHA-256 pin, revision match, and verbatim law/revision/needle
presence in the article + paragraph of the raw JSON (verbatim scoped hit). All five
units passed (`build/batch341_choose.out`, `MANDATORY_PREVALIDATION_ALL_OK True`;
`build/batch341_final_prevalidation.out`, `MANDATORY_PREVALIDATION_ALL_OK True`).
The generated Spec.lean files were re-checked so that statutory literals live
only inside `def specInScope` before the first `theorem ` marker, with an
independent formula (no implementation identifier), a universal axiom-free
bridge, a Decidable Bool mirror, and 5 distinct kernel-decided boundary
categories in every module. Units are genuine numeric thresholds, never
numeral-only matches; each has one spec literal >= 2 attached to its marker.
「以上」/「以下」/「以内」 are INCLUSIVE; 「を超える」/「超え」 are STRICT. No statutory
literal 1 is used as a threshold value in any spec (single spec literals:
18, 2, 10_000_000, 20, 65). The single-literal `百分のN` rule does not
apply to any of these units. All boundary examples are kernel-decided
(`by unfold ...; decide`, `by decide`), not asserted by prose.

**This document was produced mechanically by a script, not by a human reviewer.
It is a transcription/structure check only and is NOT legal approval.**

### InheritTax21_9HeirAge18Inclusive.lean

独立再抽出（一次資料）による照合・判定。BY-DESIGN / CONFIRMED。
Mechanical (script-generated), not human; transcription/structure check only, NOT legal approval.

- H/T/D/C/U: H（ONLY the 十八歳以上 (heir aged 18 or over) INCLUSIVE age floor in 相続税法 art. 21_9(1) for the 直系卑属 gift-tax presumption. The 六十歳以上 donor age condition, the 推定相続人 status and 他項他条項 are NOT MODELLED.）,
  T（scoped needle 照合 + transcription yield + kernel 境界5区分 + lake build）,
  D（BY-DESIGN / CONFIRMED — mechanical only）,
  C（当該条文の他の数値・算定式・他項他条項は非介入）,
  U（人間の法的レビューなし、当該期間の法的評価・他条項は未判定）。

- law `325AC0000000073` (相続税法), revision `325AC0000000073_20260401_506AC0000000008`,
  raw snapshot `data/raw/325AC0000000073_20260401_506AC0000000008.law.json`, SHA-256 pin `c01bb9be910ce849c82e26f1dd5d262ddf5bb55a1bf042512451460f275043a7`,
  article Num 21_9, paragraph 1 (本則),
  `LawBody[3]/MainProvision/MainProvision[1]/Article:21_9/Article#21_9/Paragraph#1/ParagraphSentence/Sentence#1`.

- Normative unit `NORM|bfeec163e028a014baf0c08e2c41473a35ac7f29043c0b0b236dd8ab9e29b473` (kind PRESUMPTION); dependency-free and `NOT_STARTED`.

- Needle 「贈与により財産を取得した者がその贈与をした者の推定相続人（その贈与をした者の直系卑属である者のうちその年一月一日において十八歳以上であるものに限る。）であり、かつ、その贈与をした者が同日において六十歳以上の者である場合には、その贈与により財産を取得した者は、その贈与に係る財産について、この節の規定の適用を受けることができる。」；
  ONLY the 十八歳以上 (heir aged 18 or over) INCLUSIVE age floor in 相続税法 art. 21_9(1) for the 直系卑属 gift-tax presumption. The 六十歳以上 donor age condition, the 推定相続人 status and 他項他条項 are NOT MODELLED. The needle is verbatim and unique in the pinned article + paragraph
  of the raw snapshot (verbatim scoped hit). Scope verification was scoped to the
  article + paragraph of the source path, not to the whole law text.

- Boundaries: inScopeBool 0 = false (zero), inScopeBool 1 = false (small_input), inScopeBool 17 = false (threshold_below), inScopeBool 18 = true (threshold_at (inclusive)), inScopeBool 19 = true (threshold_above) — 5 distinct categories, all kernel-decided.

- Independent spec states the boundary from statutory literals only
  (single literal 18, no impl identifier); universal axiom-free bridge
  (`agree_scope`) by `rfl`. Statutory literals live only in `def specInScope` before
  the first `theorem ` marker. 「十八歳以上」 is INCLUSIVE (threshold itself qualifies).

### LocalTax154LoadAtMost2TonsInclusive.lean

独立再抽出（一次資料）による照合・判定。BY-DESIGN / CONFIRMED。
Mechanical (script-generated), not human; transcription/structure check only, NOT legal approval.

- H/T/D/C/U: H（ONLY the 二トン以下 (maximum load capacity at most 2 tonnes) INCLUSIVE ceiling in 地方税法 art. 154(1) item (２) for the 自動車税 classification. The 一トンを超え lower bound, the 総排気量 brackets, the 標準税率 and 他項他条項 are NOT MODELLED.）,
  T（scoped needle 照合 + transcription yield + kernel 境界5区分 + lake build）,
  D（BY-DESIGN / CONFIRMED — mechanical only）,
  C（当該条文の他の数値・算定式・他項他条項は非介入）,
  U（人間の法的レビューなし、当該期間の法的評価・他条項は未判定）。

- law `325AC0000000226` (地方税法), revision `325AC0000000226_20261101_508AC0000000002`,
  raw snapshot `data/raw/325AC0000000226_20261101_508AC0000000002.law.json`, SHA-256 pin `3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53`,
  article Num 154, paragraph 1 (本則),
  `LawBody[2]/MainProvision/MainProvision[1]/Article:154/Article#154/Paragraph#1/TableStruct/Table/TableRow/TableColumn/Sentence#1`.

- Normative unit `NORM|692c5b6981dbac35fd47ee4c45d147fb39eec5ffbddfd131dcb782ea3d5f8025` (kind CONDITION); dependency-free and `NOT_STARTED`.

- Needle 「（２）　最大積載量が一トンを超え、二トン以下のもの」；
  ONLY the 二トン以下 (maximum load capacity at most 2 tonnes) INCLUSIVE ceiling in 地方税法 art. 154(1) item (２) for the 自動車税 classification. The 一トンを超え lower bound, the 総排気量 brackets, the 標準税率 and 他項他条項 are NOT MODELLED. The needle is verbatim and unique in the pinned article + paragraph
  of the raw snapshot (verbatim scoped hit). Scope verification was scoped to the
  article + paragraph of the source path, not to the whole law text.

- Boundaries: inScopeBool 0 = true (zero), inScopeBool 1 = true (small_input), inScopeBool 1 = true (threshold_below), inScopeBool 2 = true (threshold_at (inclusive)), inScopeBool 3 = false (threshold_above) — 5 distinct categories, all kernel-decided.

- Independent spec states the boundary from statutory literals only
  (single literal 2, no impl identifier); universal axiom-free bridge
  (`agree_scope`) by `rfl`. Statutory literals live only in `def specInScope` before
  the first `theorem ` marker. 「二トン以下」 is INCLUSIVE (threshold itself qualifies).

### LocalTax314_6IncomeAtMost10MInclusive.lean

独立再抽出（一次資料）による照合・判定。BY-DESIGN / CONFIRMED。
Mechanical (script-generated), not human; transcription/structure check only, NOT legal approval.

- H/T/D/C/U: H（ONLY the 千万円以下 (prior-year total income at most 10,000,000 yen) INCLUSIVE bracket ceiling in 地方税法 art. 314_6(1) item （ｉ） for the 二万円 均等割額. The 九百万円を超え九百五十万円以下 bracket, the 五万円 base amount, the 四万円 bracket and 他項他条項 are NOT MODELLED.）,
  T（scoped needle 照合 + transcription yield + kernel 境界5区分 + lake build）,
  D（BY-DESIGN / CONFIRMED — mechanical only）,
  C（当該条文の他の数値・算定式・他項他条項は非介入）,
  U（人間の法的レビューなし、当該期間の法的評価・他条項は未判定）。

- law `325AC0000000226` (地方税法), revision `325AC0000000226_20261101_508AC0000000002`,
  raw snapshot `data/raw/325AC0000000226_20261101_508AC0000000002.law.json`, SHA-256 pin `3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53`,
  article Num 314_6, paragraph 1 (本則),
  `LawBody[2]/MainProvision/MainProvision[2]/Article:314_6/Article#314_6/Paragraph#1/Item#1/Subitem1#1/TableStruct/Table/TableRow/TableColumn/Sentence#1`.

- Normative unit `NORM|94676635121cae0da3ae70e8b94af62bd3b1cce82c1e7bd5727d5f8520005b77` (kind CONDITION); dependency-free and `NOT_STARTED`.

- Needle 「（ｉ）　（ｉｉ）に掲げる場合以外の場合　五万円（当該納税義務者の前年の合計所得金額が九百万円を超え九百五十万円以下である場合には四万円、当該納税義務者の前年の合計所得金額が九百五十万円を超え千万円以下である場合には二万円）」；
  ONLY the 千万円以下 (prior-year total income at most 10,000,000 yen) INCLUSIVE bracket ceiling in 地方税法 art. 314_6(1) item （ｉ） for the 二万円 均等割額. The 九百万円を超え九百五十万円以下 bracket, the 五万円 base amount, the 四万円 bracket and 他項他条項 are NOT MODELLED. The needle is verbatim and unique in the pinned article + paragraph
  of the raw snapshot (verbatim scoped hit). Scope verification was scoped to the
  article + paragraph of the source path, not to the whole law text.

- Boundaries: inScopeBool 0 = true (zero), inScopeBool 1 = true (small_input), inScopeBool 9_999_999 = true (threshold_below), inScopeBool 10_000_000 = true (threshold_at (inclusive)), inScopeBool 10_000_001 = false (threshold_above) — 5 distinct categories, all kernel-decided.

- Independent spec states the boundary from statutory literals only
  (single literal 10_000_000, no impl identifier); universal axiom-free bridge
  (`agree_scope`) by `rfl`. Statutory literals live only in `def specInScope` before
  the first `theorem ` marker. 「千万円以下」 is INCLUSIVE (threshold itself qualifies).

### LocalTax485_13TobaccoPopulationAge20Inclusive.lean

独立再抽出（一次資料）による照合・判定。BY-DESIGN / CONFIRMED。
Mechanical (script-generated), not human; transcription/structure check only, NOT legal approval.

- H/T/D/C/U: H（ONLY the 二十歳以上 (population aged 20 or over) INCLUSIVE age floor in 地方税法 art. 485_13(1) for the たばこ消費基礎人口 computation. The 前々年度 全国額, the 従業・通学 carve-out, the 特別区 inclusion and 他項他条項 are NOT MODELLED.）,
  T（scoped needle 照合 + transcription yield + kernel 境界5区分 + lake build）,
  D（BY-DESIGN / CONFIRMED — mechanical only）,
  C（当該条文の他の数値・算定式・他項他条項は非介入）,
  U（人間の法的レビューなし、当該期間の法的評価・他条項は未判定）。

- law `325AC0000000226` (地方税法), revision `325AC0000000226_20261101_508AC0000000002`,
  raw snapshot `data/raw/325AC0000000226_20261101_508AC0000000002.law.json`, SHA-256 pin `3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53`,
  article Num 485_13, paragraph 1 (本則),
  `LawBody[2]/MainProvision/MainProvision[2]/Article:485_13/Article#485_13/Paragraph#1/ParagraphSentence/Sentence#1`.

- Normative unit `NORM|7ee20de2a78ef1a21df3e6f0639394ac77ec7a85f27926a26f18c1a79cb7566f` (kind DELEGATION); dependency-free and `NOT_STARTED`.

- Needle 「市町村（特別区を含む。以下この項において同じ。）は、当該市町村に納付された当該年度のたばこ税（特別区たばこ税を含む。以下この項において同じ。）の額に相当する額が、当該年度の前々年度の全国のたばこ税の額の合計額に当該市町村のたばこ消費基礎人口（公表された最近の国勢調査の結果による当該市町村の二十歳以上の人口及び当該市町村以外の市町村に居住する者であつて当該市町村において従業し、又は当該市町村へ通学する者のうち二十歳以上のものの人口の合計をいう。以下この条において同じ。）に二を乗」；
  ONLY the 二十歳以上 (population aged 20 or over) INCLUSIVE age floor in 地方税法 art. 485_13(1) for the たばこ消費基礎人口 computation. The 前々年度 全国額, the 従業・通学 carve-out, the 特別区 inclusion and 他項他条項 are NOT MODELLED. The needle is verbatim and unique in the pinned article + paragraph
  of the raw snapshot (verbatim scoped hit). Scope verification was scoped to the
  article + paragraph of the source path, not to the whole law text.

- Boundaries: inScopeBool 0 = false (zero), inScopeBool 1 = false (small_input), inScopeBool 19 = false (threshold_below), inScopeBool 20 = true (threshold_at (inclusive)), inScopeBool 21 = true (threshold_above) — 5 distinct categories, all kernel-decided.

- Independent spec states the boundary from statutory literals only
  (single literal 20, no impl identifier); universal axiom-free bridge
  (`agree_scope`) by `rfl`. Statutory literals live only in `def specInScope` before
  the first `theorem ` marker. 「二十歳以上」 is INCLUSIVE (threshold itself qualifies).

### LocalTax706ElderlyAge65Inclusive.lean

独立再抽出（一次資料）による照合・判定。BY-DESIGN / CONFIRMED。
Mechanical (script-generated), not human; transcription/structure check only, NOT legal approval.

- H/T/D/C/U: H（ONLY the 六十五歳以上 (insured receiving old-age pension aged 65 or over) INCLUSIVE age floor in 地方税法 art. 706(2) for the 国民健康保険税 特別徴収 exception. The 老齢等年金給付 definition, the 年度の初日 base date and 他項他条項 are NOT MODELLED.）,
  T（scoped needle 照合 + transcription yield + kernel 境界5区分 + lake build）,
  D（BY-DESIGN / CONFIRMED — mechanical only）,
  C（当該条文の他の数値・算定式・他項他条項は非介入）,
  U（人間の法的レビューなし、当該期間の法的評価・他条項は未判定）。

- law `325AC0000000226` (地方税法), revision `325AC0000000226_20261101_508AC0000000002`,
  raw snapshot `data/raw/325AC0000000226_20261101_508AC0000000002.law.json`, SHA-256 pin `3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53`,
  article Num 706, paragraph 2 (本則),
  `LawBody[2]/MainProvision/MainProvision[3]/Article:706/Article#706/Paragraph#2/ParagraphSentence/Sentence#1`.

- Normative unit `NORM|18c2b567043904599481385623674784a2c07a2fbb140687800282cb01df2589` (kind EXCEPTION); dependency-free and `NOT_STARTED`.

- Needle 「前項の規定にかかわらず、市町村は、当該年度の初日において、当該市町村の国民健康保険税の納税義務者が老齢等年金給付（国民年金法による老齢基礎年金その他の同法又は厚生年金保険法による老齢、障害又は死亡を支給事由とする年金たる給付であつて政令で定めるもの及びこれらの年金たる給付に類する老齢若しくは退職、障害又は死亡を支給事由とする年金たる給付であつて政令で定めるものをいう。以下この節において同じ。）の支払を受けている年齢六十五歳以上の被保険者である世帯主（災害その他の特別の事情があ」；
  ONLY the 六十五歳以上 (insured receiving old-age pension aged 65 or over) INCLUSIVE age floor in 地方税法 art. 706(2) for the 国民健康保険税 特別徴収 exception. The 老齢等年金給付 definition, the 年度の初日 base date and 他項他条項 are NOT MODELLED. The needle is verbatim and unique in the pinned article + paragraph
  of the raw snapshot (verbatim scoped hit). Scope verification was scoped to the
  article + paragraph of the source path, not to the whole law text.

- Boundaries: inScopeBool 0 = false (zero), inScopeBool 1 = false (small_input), inScopeBool 64 = false (threshold_below), inScopeBool 65 = true (threshold_at (inclusive)), inScopeBool 66 = true (threshold_above) — 5 distinct categories, all kernel-decided.

- Independent spec states the boundary from statutory literals only
  (single literal 65, no impl identifier); universal axiom-free bridge
  (`agree_scope`) by `rfl`. Statutory literals live only in `def specInScope` before
  the first `theorem ` marker. 「六十五歳以上」 is INCLUSIVE (threshold itself qualifies).

