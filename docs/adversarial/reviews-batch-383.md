# Adversarial review — batch 383

Mechanical (not human) independent re-extraction of five dependency-free,
single-statutory-literal normative units from the pinned e-Gov snapshots of
地方税法 revision `325AC0000000226_20261101_508AC0000000002`. No human legal approval is recorded here; every unit remains
`LEGAL_REVIEW_PENDING`.

The needles below were re-extracted independently from the primary sources
(一次資料) and matched verbatim against the pinned raw e-Gov JSON, scoped to the
cited article **and paragraph** of the named `source_path` — never accepted as
a number found merely somewhere in the whole law text. The queue records were
filtered with ONE mmap pass of `build/b383_candidates.py` over
`build/task_queue.json` (880263879 bytes;
39,845 `NOT_STARTED` records;
296 narrow candidates and 415
eligible superset tasks cached under gitignored `build/b383_candidates.json` /
`build/b383_wide.json`). Filtering kept law id in
{325AC0000000073, 325AC0000000226}, status `NOT_STARTED`, no dependencies,
verifiable kind, empty `unhandled_conditions`, exact coverage + unique ids,
a source path traversing MainProvision only (no 附則), short scoped text
(<800 chars), a threshold marker (以上 / 以下 / 超え / 以内 / をこえ) and a
single kanji numeral >= 2. The 相続税法 narrow set contributed no fresh
candidate with a single kanji numeral >= 2 threshold.

The broad `build/b383_mine_all.py` pass produced 1015 verbatim needles
over 71 distinct article+paragraph groups, all 地方税法 罰金 ceilings
(五十万以下 / 三十万以下). Every needle already present in a module header,
every 「・」 decimal, every identical trimmed needle and every candidate whose
queue id is already modelled was rejected. The strict gate
(`build/b383_passed_wide.json`) kept 351 candidates over only
8 distinct needles; the relaxed gate
(`build/b383_passed_wide2.json`) kept 503 candidates over
46 distinct needles, but an exhaustive
near-duplicate rescan left no five mutually dissimilar needles.

NEAR-DUPLICATE SWEEP OPTIMISATION (recorded): the naive exhaustive sweep
exceeded five minutes and was stopped. Per sponsor guidance the shared exact
helper `scripts/ci/near_duplicate.max_ratio` (sound `real_quick_ratio` /
`quick_ratio` upper-bound pruning, verified equal to a naive full sweep) was
adopted, with a sound length-band prefilter and a deterministic cap of 300
windows per article group for the raw-paragraph miner (`build/b383_mine3.py`).
No 0.85 threshold was lowered and no decimal-fragment context check was
skipped. The final units were instead drawn from batch-385's already gated
broad pool (`build/batch385_passed_wide.json`): every fresh id was re-checked
against the CURRENT tree with that shared helper and the 0.85 threshold before
selection. The five picks are distinct queue units with distinct ids
(dfea2b08efab, 5acba603d0a5, 8b0aff53f4df, 4ec4432f6a3e, 9908deddf797), distinct needles and distinct
articles (71_55, 169, 314_2, 72_49_3, 295). The difflib near-duplicate sweep against all modelled
needles and pairwise among the five picks is < 0.85 in every case (maximum
pairwise ratio 0.5366); identical trimmed needles were
rejected. Threshold markers: 三百万円を超える/STRICT, 二年以下/INCLUSIVE, 二万五千円を超える/STRICT, 五百万円を超える/STRICT, 百三十五万円を超える/STRICT; 「以上」/「以下」/「以内」 are
INCLUSIVE and 「を超える」/「超え」 are STRICT.

MANDATORY DECIMAL-FRAGMENT GUARD: for each final needle the FULL surrounding raw
clause context was printed before the id was finalised (see
`build/b383_pick.log`). In every case the chosen kanji numeral is a standalone
integer, not a fractional digit: the pinned paragraph contains no 「・」 at all,
and `generate_verification_evidence.standalone_occurrence` confirms the spelling
is not preceded (across kanji digits) by 「・」. No sub-one decimal fragment such
as 「〇・〇五リットル」 (= 0.05 L) or 「一・五リットル」 (= 1.5 L) is modelled;
the narrow scan surfaced such fragments (地方税法 art. 154 / 314_4 / 321 /
448) and they were rejected, never promoted.

Each candidate was then pre-validated by importing
`scripts/ci/generate_verification_evidence.py` (module import only, `main()`
NOT run), using `checks_by_module()` (785 modules at selection)
and `tq.build_tasks` for 地方税法 (38,410 tasks)
and 相続税法 (2,775 tasks), and confirming verifiable kind
(EXCEPTION, CONDITION, CONDITION, EXCEPTION, EXCEPTION), empty `unhandled_conditions`, no UNRESOLVED unit, dependency-free
`NOT_STARTED` status, `clause_correspondence` True with basis
`spec numerals / rate ratio in clause`, unit text inside
`scoped_article_text(law, article, needles)`, coverage exact + unique ids, a
MainProvision-only source path, SHA-256 pin, revision match, and verbatim
law/revision/needle presence in the article + paragraph of the raw JSON. All
five units passed the pre-id pre-validation (`build/b383_pick.log`,
`MANDATORY_PREVALIDATION_ALL_OK True`) and the post-generation re-check
(`build/b383_final_prevalidation.out`, `MANDATORY_PREVALIDATION_ALL_OK True`).
The generated Spec.lean files were re-checked so that statutory literals live
only inside `def specInScope` before the first `theorem ` marker, with an
independent formula (no implementation identifier), a universal axiom-free
bridge, a Decidable Bool mirror, and kernel-decided boundary categories in
every module. Units are genuine numeric thresholds, never numeral-only matches;
each has one spec literal >= 2 attached to its marker. No statutory literal 1
is used as the threshold value in any spec (single spec literals: 3_000_000, 2, 25_000, 5_000_000, 1_350_000).
The single-literal `百分のN` rule does not apply to any of these units (no rate
or decimal marker is present in any needle). All boundary examples are
kernel-decided (`by unfold ...; decide`, `by decide`), not asserted by prose.
`python scripts/ci/generate_umbrella.py` reported
`wrote 3000 unique imports from 3000 modules`, `--check` reported
`umbrella canonical: OK expected=3000 actual=3000 duplicates=0`, and
`lake.exe build` completed successfully (see `build/b383_build.log`). The
transcription audit passed with exit code 0 (5 new scoped yields in
`scripts/ci/transcription_audit.py` and 5 registry entries).

**This document was produced mechanically by a script, not by a human reviewer.
It is a transcription/structure check only and is NOT legal approval.**

### LocalTax71_55ThreeMillionStrict.lean

独立再抽出（一次資料）による照合・判定。BY-DESIGN / CONFIRMED。
Mechanical (script-generated), not human; transcription/structure check only, NOT legal approval.

- H/T/D/C/U: H（ONLY the 三百万円を超える STRICT threshold on the 加算後累積納入税額 (the late-payment levy base exceeding 3_000_000 yen) in 地方税法 art. 71_55(5). The other literals, the 構成要件 and 他項他条項 are NOT MODELLED.）,
  T（scoped needle 照合 + transcription yield + kernel 境界5区分 + lake build）,
  D（BY-DESIGN / CONFIRMED — mechanical only）,
  C（当該条文の他の数値・算定式・他項他条項は非介入）,
  U（人間の法的レビューなし、当該期間の法的評価・他条項は未判定）。

- law `325AC0000000226` (地方税法), revision `325AC0000000226_20261101_508AC0000000002`,
  raw snapshot `data/raw/325AC0000000226_20261101_508AC0000000002.law.json`, SHA-256 pin `3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53`,
  article Num 71_55, paragraph 5 (本則),
  `LawBody[2]/MainProvision/MainProvision[1]/Article:71_55/Article#71_55/Paragraph#5/ParagraphSentence/Sentence#1`.

- Normative unit `NORM|5acd83a8fc6f29f0676bfbf6e868356b1656978cf434f4973019dfea2b08efab` (kind EXCEPTION); dependency-free and `NOT_STARTED`.

- Needle 「ないと認められるものがあるときは、その事実に基づく税額として政令で定めるところにより計算した金額を控除した税額）が三百万円を超える」；
  ONLY the 三百万円を超える STRICT threshold on the 加算後累積納入税額 (the late-payment levy base exceeding 3_000_000 yen) in 地方税法 art. 71_55(5). The other literals, the 構成要件 and 他項他条項 are NOT MODELLED. The needle is verbatim inside the pinned article + paragraph
  of the raw snapshot (verbatim scoped hit). Scope verification was scoped to the
  article + paragraph of the source path, not to the whole law text.

- RAW CONTEXT (mandatory decimal-fragment guard): 「含む。）の計算の基礎とされていなかつたことについて当該特別徴収義務者の責めに帰すべき事由が」【ないと認められるものがあるときは、その事実に基づく税額として政令で定めるところにより計算した金額を控除した税額）が三百万円を超える】「ときは、同項に規定する不申告加算金額は、前二項の規定にかかわ」.
  Full paragraph: 「５第三項の規定に該当する場合において、加算後累積納入税額（当該加算後累積納入税額の計算の基礎となつた事実のうちに同項各号に規定する納入申告、決定又は更正前の税額（還付金の額に相当する税額を含む。）の計算の基礎とされていなかつたことについて当該特別徴収義務者の責めに帰すべき事由がないと認められるものがあるときは、その事実に基づく税額として政令で定めるところにより計算した金額を控除した税額）が三百万円を超えるときは、同項に規定する不申告加算金額は、前二項の規定にかかわらず、加算後累積納入税額を次の各号に掲げる金額に区分してそれぞれの金額に当該各号に定める割合を乗じて計算した金額の合計額から累積納入税額を当該各号に掲げる金額に区分してそれぞれの金額に当該各号に定める割合を乗じて計算した金額の合計額を控除した金額とする。一五十万円以下の部分に相当する金額百分の十五の割合二五十万円を超え三百万円以下の部分に相当する金額百分の二十の割合三三百万円を超える部分に相当する金額百分の三十の割合」.
  There is NO 「・」 in this paragraph; the chosen kanji numeral 三百万円を超える is a
  standalone integer (`standalone_occurrence=True`), never a fractional digit.
  Other statutory numbers/phrases in the paragraph are unmodelled context — the
  only spec literal is 3_000_000, so no statutory literal 1 is modelled.

- Boundaries: inScopeBool 0 = false (zero), inScopeBool 1 = false (small_input), inScopeBool 2_999_999 = false (threshold_below), inScopeBool 3_000_000 = false (threshold_at (exclusive)), inScopeBool 3_000_001 = true (threshold_above) — kernel-decided.

- Independent spec states the boundary from statutory literals only
  (single literal 3_000_000, no impl identifier); universal axiom-free bridge
  (`agree_scope`) by `rfl`. Statutory literals live only in `def specInScope` before
  the first `theorem ` marker. 「三百万円を超える」 is STRICT (threshold itself does NOT qualify).

### LocalTax169TwoInclusive.lean

独立再抽出（一次資料）による照合・判定。BY-DESIGN / CONFIRMED。
Mechanical (script-generated), not human; transcription/structure check only, NOT legal approval.

- H/T/D/C/U: H（ONLY the 二年以下 INCLUSIVE ceiling on the 拘禁刑 (imprisonment of at most 2 years) in 地方税法 art. 169(3). The other literal 百五十万円以下, the 構成要件 and 他項他条項 are NOT MODELLED.）,
  T（scoped needle 照合 + transcription yield + kernel 境界5区分 + lake build）,
  D（BY-DESIGN / CONFIRMED — mechanical only）,
  C（当該条文の他の数値・算定式・他項他条項は非介入）,
  U（人間の法的レビューなし、当該期間の法的評価・他条項は未判定）。

- law `325AC0000000226` (地方税法), revision `325AC0000000226_20261101_508AC0000000002`,
  raw snapshot `data/raw/325AC0000000226_20261101_508AC0000000002.law.json`, SHA-256 pin `3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53`,
  article Num 169, paragraph 3 (本則),
  `LawBody[2]/MainProvision/MainProvision[1]/Article:169/Article#169/Paragraph#3/ParagraphSentence/Sentence#1`.

- Normative unit `NORM|7d39b388e329bb72aed1421ca6fbbce8d56b603e5f2616f888b15acba603d0a5` (kind CONDITION); dependency-free and `NOT_STARTED`.

- Needle 「行為をした者は、二年以下」；
  ONLY the 二年以下 INCLUSIVE ceiling on the 拘禁刑 (imprisonment of at most 2 years) in 地方税法 art. 169(3). The other literal 百五十万円以下, the 構成要件 and 他項他条項 are NOT MODELLED. The needle is verbatim inside the pinned article + paragraph
  of the raw snapshot (verbatim scoped hit). Scope verification was scoped to the
  article + paragraph of the source path, not to the whole law text.

- RAW CONTEXT (mandatory decimal-fragment guard): 「為につき納税者又はその財産を占有する第三者の相手方となつたときは、その相手方としてその違反」【行為をした者は、二年以下】「の拘禁刑若しくは百五十万円以下の罰金に処し、又はこれを併科す」.
  Full paragraph: 「３情を知つて前二項の行為につき納税者又はその財産を占有する第三者の相手方となつたときは、その相手方としてその違反行為をした者は、二年以下の拘禁刑若しくは百五十万円以下の罰金に処し、又はこれを併科する。」.
  There is NO 「・」 in this paragraph; the chosen kanji numeral 二年以下 is a
  standalone integer (`standalone_occurrence=True`), never a fractional digit.
  Other statutory numbers/phrases in the paragraph are unmodelled context — the
  only spec literal is 2, so no statutory literal 1 is modelled.

- Boundaries: inScopeBool 0 = true (zero), inScopeBool 1 = true (small_input), inScopeBool 1 = true (threshold_below), inScopeBool 2 = true (threshold_at (inclusive)), inScopeBool 3 = false (threshold_above) — kernel-decided.

- Independent spec states the boundary from statutory literals only
  (single literal 2, no impl identifier); universal axiom-free bridge
  (`agree_scope`) by `rfl`. Statutory literals live only in `def specInScope` before
  the first `theorem ` marker. 「二年以下」 is INCLUSIVE (threshold itself qualifies).

### LocalTax314_2TwentyFiveThousandStrict.lean

独立再抽出（一次資料）による照合・判定。BY-DESIGN / CONFIRMED。
Mechanical (script-generated), not human; transcription/structure check only, NOT legal approval.

- H/T/D/C/U: H（ONLY the 二万五千円を超える STRICT cap on the 地震保険料控除額 (the 25_000 yen cap in the earthquake-insurance-premium deduction) in 地方税法 art. 314_2(1). The other literals, the 構成要件 and 他項他条項 are NOT MODELLED.）,
  T（scoped needle 照合 + transcription yield + kernel 境界5区分 + lake build）,
  D（BY-DESIGN / CONFIRMED — mechanical only）,
  C（当該条文の他の数値・算定式・他項他条項は非介入）,
  U（人間の法的レビューなし、当該期間の法的評価・他条項は未判定）。

- law `325AC0000000226` (地方税法), revision `325AC0000000226_20261101_508AC0000000002`,
  raw snapshot `data/raw/325AC0000000226_20261101_508AC0000000002.law.json`, SHA-256 pin `3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53`,
  article Num 314_2, paragraph 1 (本則),
  `LawBody[2]/MainProvision/MainProvision[2]/Article:314_2/Article#314_2/Paragraph#1/Item#5_3/ItemSentence/Column#2/Sentence#1`.

- Normative unit `NORM|e5ab42239c7068f318df902c5457dbb7c9c5d490bc9ef91225638b0aff53f4df` (kind CONDITION); dependency-free and `NOT_STARTED`.

- Needle 「額が二万五千円を超える場合には、二万五千円）」；
  ONLY the 二万五千円を超える STRICT cap on the 地震保険料控除額 (the 25_000 yen cap in the earthquake-insurance-premium deduction) in 地方税法 art. 314_2(1). The other literals, the 構成要件 and 他項他条項 are NOT MODELLED. The needle is verbatim inside the pinned article + paragraph
  of the raw snapshot (verbatim scoped hit). Scope verification was scoped to the
  article + paragraph of the source path, not to the whole law text.

- RAW CONTEXT (mandatory decimal-fragment guard): 「の額（地震保険料に係る部分の金額に限る。）を控除した残額）の二分の一に相当する金額（その金」【額が二万五千円を超える場合には、二万五千円）】「六障害者である所得割の納税義務者又は障害者である同一生計配偶」.
  Full paragraph: 「市町村は、所得割の納税義務者が次の各号に掲げる者のいずれかに該当する場合には、それぞれ当該各号に定める金額をその者の前年の所得について算定した総所得金額、退職所得金額又は山林所得金額から控除するものとする。一前年中に災害又は盗難若しくは横領（以下この号において「災害等」という。）により自己又は自己と生計を一にする配偶者その他の親族で政令で定めるものの有する資産（第三百十三条第十項に規定する資産及び生活に通常必要でない資産として政令で定める資産を除く。）について損失を受けた場合（当該災害等に関連して政令で定めるやむを得ない支出をした場合を含む。）において、当該損失の金額（当該支出をした金額を含み、保険金、損害賠償金その他これらに類するものにより埋められた部分の金額を除く。以下この号において「損失の金額」という。）の合計額が、次に掲げる場合の区分に応じ、それぞれ次に定める金額を超える所得割の納税義務者次に掲げる場合の区分に応じ、それぞれ次に定める金額を超える場合におけるその超える金額イ損失の金額に含まれる災害関連支出の金額（損失の金額のうち災害に直接関連して支出をした金額として政令で定める金額をいう。以下この号において同じ。）が五万円以下である場合（災害関連支出の金額がない場合を含む。）当該納税義務者の前年の総所得金額、退職所得金額及び山林所得金額の合計額の十分の一に相当する金額ロ損失の金額に含まれる災害関連支出の金額が五万円を超える場合損失の金額の合計額から災害関連支出の金額のうち五万円を超える部分の金額を控除した金額とイに定める金額とのいずれか低い金額ハ損失の金額が全て災害関連支出の金額である場合五万円とイに定める金額とのいずれか低い金額二前年中に自己又は自己と生計を一にする配偶者その他の親族に係る医療費（医師又は歯科医師による診療又は治療、治療又は療養に必要な医薬品の購入その他医療又はこれに関連する人的役務の提供の対価のうち通常必要であると認められるものとして政令で定めるものをいう。）を支払い、その支払つた医療費の金額（保険金、損害賠償金その他これらに類するものにより埋められた部分の金額を除く。）の合計額が、前年の総所得金額、退職所得金額及び山林所得金額の合計額の百分の五に相当する金額（その金額が十万円を超える場合には、十万円）を超える所得割の納税義務者その超える金額（その金額が二百万円を超える場合には、二百万円）三前年中に自己又は自己と生計を一にする配偶者その他の親族の負担すべき社会保険料（所得税法第七十四条第二項に規定する社会保険料（租税特別措置法第四十一条の七第二項において社会保険料とみなされる金銭の額を含む。）をいう。）を支払つた、又は給与から控除される所得割の納税義務者その支払つた、又は給与から控除される金額四前年中に次に掲げる掛金を支払つた所得割の納税義務者その支払つた金額の合計額イ小規模企業共済法第二条第二項に規定する共済契約（政令で定めるものを除く。）に基づく掛金ロ確定拠出年金法第三条第三項第七号の二に規定する企業型年金加入者掛金又は同法第五十五条第二項第四号に規定する個人型年金加入者掛金ハ条例の規定により地方公共団体が精神又は身体に障害のある者に関して実施する共済制度で政令で定めるものに係る契約に基づく掛金五前年中にイに規定する新生命保険料若しくは旧生命保険料、ロに規定する介護医療保険料又はハに規定する新個人年金保険料若しくは旧個人年金保険料を支払つた所得割の納税義務者次のイからハまでに掲げる場合の区分に応じ、それぞれイからハまでに定める金額の合計額（当該合計額が七万円を超える場合には、七万円）イ新生命保険契約等に係る保険料若しくは掛金（第七項第一号イからハまでに掲げる契約に係るものにあつては生存又は死亡に基因して一定額の保険金、共済金その他の給付金（以下この号及び第七項において「保険金等」という。）を支払うことを約する部分（ハにおいて「生存死亡部分」という。）に係るものその他政令で定めるものに限るものとし、ロに規定する介護医療保険料及びハに規定する新個人年金保険料を除く。以下イ及びロにおいて「新生命保険料」という。）又は旧生命保険契約等に係る保険料若しくは掛金（ハに規定する旧個人年金保険料その他政令で定めるものを除く。以下イにおいて「旧生命保険料」という。）を支払つた場合次に掲げる場合の区分に応じ、それぞれ次に定める金額（１）新生命保険料を支払つた場合（（３）に掲げる場合を除く。）次に掲げる場合の区分に応じ、それぞれ次に定める金額（ｉ）前年中に支払つた新生命保険料の金額の合計額（前年中において新生命保険契約等に基づく剰余金の分配若しくは割戻金の割戻しを受け、又は新生命保険契約等に基づき分配を受ける剰余金若しくは割戻しを受ける割戻金をもつて新生命保険料の払込みに充てた場合には、当該剰余金又は割戻金の額（新生命保険料に係る部分の金額として政令で定めるところにより計算した金額に限る。）を控除した残額。以下（１）及び（３）（ｉ）において同じ。）が一万二千円以下である場合当該合計額（ｉｉ）前年中に支払つた新生命保険料の金額の合計額が一万二千円を超え三万二千円以下である場合一万二千円と当該合計額から一万二千円を控除した金額の二分の一に相当する金額との合計額（ｉｉｉ）前年中に支払つた新生命保険料の金額の合計額が三万二千円を超え五万六千円以下である場合二万二千円と当該合計額から三万二千円を控除した金額の四分の一に相当する金額との合計額（ｉｖ）前年中に支払つた新生命保険料の金額の合計額が五万六千円を超える場合二万八千円（２）旧生命保険料を支払つた場合（（３）に掲げる場合を除く。）次に掲げる場合の区分に応じ、それぞれ次に定める金額（ｉ）前年中に支払つた旧生命保険料の金額の合計額（前年中において旧生命保険契約等に基づく剰余金の分配若しくは割戻金の割戻しを受け、又は旧生命保険契約等に基づき分配を受ける剰余金若しくは割戻しを受ける割戻金をもつて旧生命保険料の払込みに充てた場合には、当該剰余金又は割戻金の額（旧生命保険料に係る部分の金額に限る。）を控除した残額。以下（２）及び（３）（ｉｉ）において同じ。）が一万五千円以下である場合当該合計額（ｉｉ）前年中に支払つた旧生命保険料の金額の合計額が一万五千円を超え四万円以下である場合一万五千円と当該合計額から一万五千円を控除した金額の二分の一に相当する金額との合計額（ｉｉｉ）前年中に支払つた旧生命保険料の金額の合計額が四万円を超え七万円以下である場合二万七千五百円と当該合計額から四万円を控除した金額の四分の一に相当する金額との合計額（ｉｖ）前年中に支払つた旧生命保険料の金額の合計額が七万円を超える場合三万五千円（３）新生命保険料及び旧生命保険料を支払つた場合その支払つた次に掲げる保険料の区分に応じ、それぞれ次に定める金額の合計額（当該合計額が二万八千円を超える場合には、二万八千円）（ｉ）新生命保険料前年中に支払つた新生命保険料の金額の合計額の（１）（ｉ）から（ｉｖ）までに掲げる場合の区分に応じ、それぞれ（１）（ｉ）から（ｉｖ）までに定める金額（ｉｉ）旧生命保険料前年中に支払つた旧生命保険料の金額の合計額の（２）（ｉ）から（ｉｖ）までに掲げる場合の区分に応じ、それぞれ（２）（ｉ）から（ｉｖ）までに定める金額ロ介護医療保険契約等に係る保険料又は掛金（病院又は診療所に入院して第二号に規定する医療費を支払つたことその他の政令で定める事由（第七項第二号及び第三号において「医療費等支払事由」という。）に基因して保険金等を支払うことを約する部分に係るものその他政令で定めるものに限るものとし、新生命保険料を除く。以下ロにおいて「介護医療保険料」という。）を支払つた場合次に掲げる場合の区分に応じ、それぞれ次に定める金額（１）前年中に支払つた介護医療保険料の金額の合計額（前年中において介護医療保険契約等に基づく剰余金の分配若しくは割戻金の割戻しを受け、又は介護医療保険契約等に基づき分配を受ける剰余金若しくは割戻しを受ける割戻金をもつて介護医療保険料の払込みに充てた場合には、当該剰余金又は割戻金の額（介護医療保険料に係る部分の金額として政令で定めるところにより計算した金額に限る。）を控除した残額。以下ロにおいて同じ。）が一万二千円以下である場合当該合計額（２）前年中に支払つた介護医療保険料の金額の合計額が一万二千円を超え三万二千円以下である場合一万二千円と当該合計額から一万二千円を控除した金額の二分の一に相当する金額との合計額（３）前年中に支払つた介護医療保険料の金額の合計額が三万二千円を超え五万六千円以下である場合二万二千円と当該合計額から三万二千円を控除した金額の四分の一に相当する金額との合計額（４）前年中に支払つた介護医療保険料の金額の合計額が五万六千円を超える場合二万八千円ハ新個人年金保険契約等に係る保険料若しくは掛金（生存死亡部分に係るものに限る。以下ハにおいて「新個人年金保険料」という。）又は旧個人年金保険契約等に係る保険料若しくは掛金（その者の疾病又は身体の傷害その他これらに類する事由に基因して保険金等を支払う旨の特約が付されている契約にあつては、当該特約に係る保険料又は掛金を除く。以下ハにおいて「旧個人年金保険料」という。）を支払つた場合次に掲げる場合の区分に応じ、それぞれ次に定める金額（１）新個人年金保険料を支払つた場合（（３）に掲げる場合を除く。）次に掲げる場合の区分に応じ、それぞれ次に定める金額（ｉ）前年中に支払つた新個人年金保険料の金額の合計額（前年中において新個人年金保険契約等に基づく剰余金の分配若しくは割戻金の割戻しを受け、又は新個人年金保険契約等に基づき分配を受ける剰余金若しくは割戻しを受ける割戻金をもつて新個人年金保険料の払込みに充てた場合には、当該剰余金又は割戻金の額（新個人年金保険料に係る部分の金額として政令で定めるところにより計算した金額に限る。）を控除した残額。以下（１）及び（３）（ｉ）において同じ。）が一万二千円以下である場合当該合計額（ｉｉ）前年中に支払つた新個人年金保険料の金額の合計額が一万二千円を超え三万二千円以下である場合一万二千円と当該合計額から一万二千円を控除した金額の二分の一に相当する金額との合計額（ｉｉｉ）前年中に支払つた新個人年金保険料の金額の合計額が三万二千円を超え五万六千円以下である場合二万二千円と当該合計額から三万二千円を控除した金額の四分の一に相当する金額との合計額（ｉｖ）前年中に支払つた新個人年金保険料の金額の合計額が五万六千円を超える場合二万八千円（２）旧個人年金保険料を支払つた場合（（３）に掲げる場合を除く。）次に掲げる場合の区分に応じ、それぞれ次に定める金額（ｉ）前年中に支払つた旧個人年金保険料の金額の合計額（前年中において旧個人年金保険契約等に基づく剰余金の分配若しくは割戻金の割戻しを受け、又は旧個人年金保険契約等に基づき分配を受ける剰余金若しくは割戻しを受ける割戻金をもつて旧個人年金保険料の払込みに充てた場合には、当該剰余金又は割戻金の額（旧個人年金保険料に係る部分の金額に限る。）を控除した残額。以下（２）及び（３）（ｉｉ）において同じ。）が一万五千円以下である場合当該合計額（ｉｉ）前年中に支払つた旧個人年金保険料の金額の合計額が一万五千円を超え四万円以下である場合一万五千円と当該合計額から一万五千円を控除した金額の二分の一に相当する金額との合計額（ｉｉｉ）前年中に支払つた旧個人年金保険料の金額の合計額が四万円を超え七万円以下である場合二万七千五百円と当該合計額から四万円を控除した金額の四分の一に相当する金額との合計額（ｉｖ）前年中に支払つた旧個人年金保険料の金額の合計額が七万円を超える場合三万五千円（３）新個人年金保険料及び旧個人年金保険料を支払つた場合その支払つた次に掲げる保険料の区分に応じ、それぞれ次に定める金額の合計額（当該合計額が二万八千円を超える場合には、二万八千円）（ｉ）新個人年金保険料前年中に支払つた新個人年金保険料の金額の合計額の（１）（ｉ）から（ｉｖ）までに掲げる場合の区分に応じ、それぞれ（１）（ｉ）から（ｉｖ）までに定める金額（ｉｉ）旧個人年金保険料前年中に支払つた旧個人年金保険料の金額の合計額の（２）（ｉ）から（ｉｖ）までに掲げる場合の区分に応じ、それぞれ（２）（ｉ）から（ｉｖ）までに定める金額五の二削除五の三前年中に、自己若しくは自己と生計を一にする配偶者その他の親族の有する家屋で常時その居住の用に供するもの又はこれらの者の有する所得税法第九条第一項第九号に規定する資産を保険又は共済の目的とし、かつ、地震若しくは噴火又はこれらによる津波を直接又は間接の原因とする火災、損壊、埋没又は流失による損害（以下この号において「地震等損害」という。）によりこれらの資産について生じた損失の額を塡補する保険金又は共済金が支払われる損害保険契約等に係る地震等損害部分の保険料又は掛金（政令で定めるものを除く。以下この号において「地震保険料」という。）を支払つた所得割の納税義務者前年中に支払つた地震保険料の金額の合計額（前年中において損害保険契約等に基づく剰余金の分配若しくは割戻金の割戻しを受け、又は損害保険契約等に基づき分配を受ける剰余金若しくは割戻しを受ける割戻金をもつて地震保険料の払込みに充てた場合には、当該剰余金又は割戻金の額（地震保険料に係る部分の金額に限る。）を控除した残額）の二分の一に相当する金額（その金額が二万五千円を超える場合には、二万五千円）六障害者である所得割の納税義務者又は障害者である同一生計配偶者若しくは扶養親族を有する所得割の納税義務者各障害者につき二十六万円（その者が特別障害者（障害者のうち、精神又は身体に重度の障害がある者で政令で定めるものをいう。第三項及び第八項並びに第三百十四条の六において同じ。）である場合には、三十万円）七削除八寡婦である所得割の納税義務者二十六万円八の二ひとり親である所得割の納税義務者三十万円九勤労学生である所得割の納税義務者二十六万円十控除対象配偶者を有する所得割の納税義務者次に掲げる場合の区分に応じ、それぞれ次に定める金額イ当該納税義務者の前年の合計所得金額が九百万円以下である場合三十三万円（その控除対象配偶者が老人控除対象配偶者（控除対象配偶者のうち、年齢七十歳以上の者をいう。以下この条及び第三百十四条の六第一号イにおいて同じ。）である場合には、三十八万円）ロ当該納税義務者の前年の合計所得金額が九百万円を超え九百五十万円以下である場合二十二万円（その控除対象配偶者が老人控除対象配偶者である場合には、二十六万円）ハ当該納税義務者の前年の合計所得金額が九百五十万円を超え千万円以下である場合十一万円（その控除対象配偶者が老人控除対象配偶者である場合には、十三万円）十の二自己と生計を一にする配偶者（第三百十三条第三項に規定する青色事業専従者に該当するもので同項に規定する給与の支払を受けるもの及び同条第四項に規定する事業専従者に該当するものを除き、前年の合計所得金額が百三十三万円以下であるものに限る。）で控除対象配偶者に該当しないものを有する所得割の納税義務者（その配偶者が前号又はこの号に規定する所得割の納税義務者としてこれらの規定の適用を受けているものを除き、前年の合計所得金額が千万円以下であるものに限る。）次に掲げる場合の区分に応じ、それぞれ次に定める金額イ当該納税義務者の前年の合計所得金額が九百万円以下である場合当該配偶者の次に掲げる区分に応じ、それぞれ次に定める金額（１）前年の合計所得金額が百万円以下である配偶者三十三万円（２）前年の合計所得金額が百万円を超え百三十万円以下である配偶者三十八万円から当該配偶者の前年の合計所得金額のうち九十三万一円を超える部分の金額（当該超える部分の金額が五万円の整数倍の金額から三万円を控除した金額でないときは、五万円の整数倍の金額から三万円を控除した金額で当該超える部分の金額に満たないもののうち最も多い金額とする。）を控除した金額（３）前年の合計所得金額が百三十万円を超える配偶者三万円ロ当該納税義務者の前年の合計所得金額が九百万円を超え九百五十万円以下である場合当該配偶者のイ（１）から（３）までに掲げる区分に応じ、それぞれイ（１）から（３）までに定める金額の三分の二に相当する金額（当該金額に一万円未満の端数がある場合には、これを切り上げた金額）ハ当該納税義務者の前年の合計所得金額が九百五十万円を超え千万円以下である場合当該配偶者のイ（１）から（３）までに掲げる区分に応じ、それぞれイ（１）から（３）までに定める金額の三分の一に相当する金額（当該金額に一万円未満の端数がある場合には、これを切り上げた金額）十一控除対象扶養親族（扶養親族のうち、次に掲げる者の区分に応じそれぞれ次に定める者をいう。以下この款及び第三百十七条の三の三第一項において同じ。）を有する所得割の納税義務者各控除対象扶養親族につき三十三万円（その者が特定扶養親族（控除対象扶養親族のうち、年齢十九歳以上二十三歳未満の者をいう。第八項及び第三百十四条の六において同じ。）である場合には四十五万円、その者が老人扶養親族（控除対象扶養親族のうち、年齢七十歳以上の者をいう。第四項及び第八項並びに第三百十四条の六において同じ。）である場合には三十八万円）イ所得税法第二条第一項第三号に規定する居住者年齢十六歳以上の者ロ所得税法第二条第一項第五号に規定する非居住者年齢十六歳以上三十歳未満の者及び年齢七十歳以上の者並びに年齢三十歳以上七十歳未満の者であつて次に掲げる者のいずれかに該当するもの（１）留学によりこの法律の施行地に住所及び居所を有しなくなつた者（２）障害者（３）その市町村民税の納税義務者から前年において生活費又は教育費に充てるための支払を三十八万円以上受けている者十二自己と生計を一にする年齢十九歳以上二十三歳未満の親族（自己の配偶者を除く。）及び児童福祉法第二十七条第一項第三号の規定により同法第六条の四に規定する里親に委託された児童（第三百十三条第三項に規定する青色事業専従者に該当するもので同項に規定する給与の支払を受けるもの及び同条第四項に規定する事業専従者に該当するものを除き、前年の合計所得金額が百二十三万円以下であるものに限る。）で控除対象扶養親族に該当しないもの（以下この節において「特定親族」という。）を有する所得割の納税義務者（その特定親族が前号又はこの号に規定する所得割の納税義務者としてこれらの規定の適用を受けているものを除く。）各特定親族につき当該特定親族の次に掲げる区分に応じ、それぞれ次に定める金額イ前年の合計所得金額が九十五万円以下である特定親族四十五万円ロ前年の合計所得金額が九十五万円を超え百十五万円以下である特定親族六十三万円から当該特定親族の前年の合計所得金額のうち八十四万一円を超える部分の金額に二を乗じた金額（当該乗じた金額が十万円の整数倍の金額から八万円を控除した金額でないときは、十万円の整数倍の金額から八万円を控除した金額で当該乗じた金額に満たないもののうち最も多い金額とする。）を控除した金額ハ前年の合計所得金額が百十五万円を超え百二十万円以下である特定親族六万円ニ前年の合計所得金額が百二十万円を超える特定親族三万円」.
  There is NO 「・」 in this paragraph; the chosen kanji numeral 二万五千円を超える is a
  standalone integer (`standalone_occurrence=True`), never a fractional digit.
  Other statutory numbers/phrases in the paragraph are unmodelled context — the
  only spec literal is 25_000, so no statutory literal 1 is modelled.

- Boundaries: inScopeBool 0 = false (zero), inScopeBool 1 = false (small_input), inScopeBool 24_999 = false (threshold_below), inScopeBool 25_000 = false (threshold_at (exclusive)), inScopeBool 25_001 = true (threshold_above) — kernel-decided.

- Independent spec states the boundary from statutory literals only
  (single literal 25_000, no impl identifier); universal axiom-free bridge
  (`agree_scope`) by `rfl`. Statutory literals live only in `def specInScope` before
  the first `theorem ` marker. 「二万五千円を超える」 is STRICT (threshold itself does NOT qualify).

### LocalTax72_49_3FiveMillionStrict.lean

独立再抽出（一次資料）による照合・判定。BY-DESIGN / CONFIRMED。
Mechanical (script-generated), not human; transcription/structure check only, NOT legal approval.

- H/T/D/C/U: H（ONLY the 五百万円を超える STRICT threshold on the 免れた税額 (unpaid tax amount exceeding 5_000_000 yen) in 地方税法 art. 72_49_3(4). The other literals, the 構成要件 and 他項他条項 are NOT MODELLED.）,
  T（scoped needle 照合 + transcription yield + kernel 境界5区分 + lake build）,
  D（BY-DESIGN / CONFIRMED — mechanical only）,
  C（当該条文の他の数値・算定式・他項他条項は非介入）,
  U（人間の法的レビューなし、当該期間の法的評価・他条項は未判定）。

- law `325AC0000000226` (地方税法), revision `325AC0000000226_20261101_508AC0000000002`,
  raw snapshot `data/raw/325AC0000000226_20261101_508AC0000000002.law.json`, SHA-256 pin `3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53`,
  article Num 72_49_3, paragraph 4 (本則),
  `LawBody[2]/MainProvision/MainProvision[1]/Article:72_49_3/Article#72_49_3/Paragraph#4/ParagraphSentence/Sentence#1`.

- Normative unit `NORM|1ff6e8c8fe23aa2d3feedc2e49580b72a55f312206d26e2dfe104ec4432f6a3e` (kind EXCEPTION); dependency-free and `NOT_STARTED`.

- Needle 「額が五百万円を超える場合には、情状により、同項の罰金の額は、同項の規定にかかわらず、」；
  ONLY the 五百万円を超える STRICT threshold on the 免れた税額 (unpaid tax amount exceeding 5_000_000 yen) in 地方税法 art. 72_49_3(4). The other literals, the 構成要件 and 他項他条項 are NOT MODELLED. The needle is verbatim inside the pinned article + paragraph
  of the raw snapshot (verbatim scoped hit). Scope verification was scoped to the
  article + paragraph of the source path, not to the whole law text.

- RAW CONTEXT (mandatory decimal-fragment guard): 「４前項の免れた税」【額が五百万円を超える場合には、情状により、同項の罰金の額は、同項の規定にかかわらず、】「五百万円を超える額でその免れた税額に相当する額以下の額とする」.
  Full paragraph: 「４前項の免れた税額が五百万円を超える場合には、情状により、同項の罰金の額は、同項の規定にかかわらず、五百万円を超える額でその免れた税額に相当する額以下の額とすることができる。」.
  There is NO 「・」 in this paragraph; the chosen kanji numeral 五百万円を超える is a
  standalone integer (`standalone_occurrence=True`), never a fractional digit.
  Other statutory numbers/phrases in the paragraph are unmodelled context — the
  only spec literal is 5_000_000, so no statutory literal 1 is modelled.

- Boundaries: inScopeBool 0 = false (zero), inScopeBool 1 = false (small_input), inScopeBool 4_999_999 = false (threshold_below), inScopeBool 5_000_000 = false (threshold_at (exclusive)), inScopeBool 5_000_001 = true (threshold_above) — kernel-decided.

- Independent spec states the boundary from statutory literals only
  (single literal 5_000_000, no impl identifier); universal axiom-free bridge
  (`agree_scope`) by `rfl`. Statutory literals live only in `def specInScope` before
  the first `theorem ` marker. 「五百万円を超える」 is STRICT (threshold itself does NOT qualify).

### LocalTax295OneMillionThreeHundredFiftyThousandStrict.lean

独立再抽出（一次資料）による照合・判定。BY-DESIGN / CONFIRMED。
Mechanical (script-generated), not human; transcription/structure check only, NOT legal approval.

- H/T/D/C/U: H（ONLY the 百三十五万円を超える STRICT total-income threshold (1_350_000 yen, excluding the specified persons) in 地方税法 art. 295(1). The other literals, the 構成要件 and 他項他条項 are NOT MODELLED.）,
  T（scoped needle 照合 + transcription yield + kernel 境界5区分 + lake build）,
  D（BY-DESIGN / CONFIRMED — mechanical only）,
  C（当該条文の他の数値・算定式・他項他条項は非介入）,
  U（人間の法的レビューなし、当該期間の法的評価・他条項は未判定）。

- law `325AC0000000226` (地方税法), revision `325AC0000000226_20261101_508AC0000000002`,
  raw snapshot `data/raw/325AC0000000226_20261101_508AC0000000002.law.json`, SHA-256 pin `3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53`,
  article Num 295, paragraph 1 (本則),
  `LawBody[2]/MainProvision/MainProvision[2]/Article:295/Article#295/Paragraph#1/Item#2/ItemSentence/Sentence#1`.

- Normative unit `NORM|ba6b2e54c921f968a1f4185e66be13a4c54700ea812bffad1e999908deddf797` (kind EXCEPTION); dependency-free and `NOT_STARTED`.

- Needle 「額が百三十五万円を超える場合を除く。）」；
  ONLY the 百三十五万円を超える STRICT total-income threshold (1_350_000 yen, excluding the specified persons) in 地方税法 art. 295(1). The other literals, the 構成要件 and 他項他条項 are NOT MODELLED. The needle is verbatim inside the pinned article + paragraph
  of the raw snapshot (verbatim scoped hit). Scope verification was scoped to the
  article + paragraph of the source path, not to the whole law text.

- RAW CONTEXT (mandatory decimal-fragment guard): 「る生活扶助を受けている者二障害者、未成年者、寡婦又はひとり親（これらの者の前年の合計所得金」【額が百三十五万円を超える場合を除く。）】「」.
  Full paragraph: 「市町村は、次の各号のいずれかに該当する者に対しては市町村民税（第二号に該当する者にあつては、第三百二十八条の規定により課する所得割（以下「分離課税に係る所得割」という。）を除く。）を課することができない。ただし、この法律の施行地に住所を有しない者については、この限りでない。一生活保護法の規定による生活扶助を受けている者二障害者、未成年者、寡婦又はひとり親（これらの者の前年の合計所得金額が百三十五万円を超える場合を除く。）」.
  There is NO 「・」 in this paragraph; the chosen kanji numeral 百三十五万円を超える is a
  standalone integer (`standalone_occurrence=True`), never a fractional digit.
  Other statutory numbers/phrases in the paragraph are unmodelled context — the
  only spec literal is 1_350_000, so no statutory literal 1 is modelled.

- Boundaries: inScopeBool 0 = false (zero), inScopeBool 1 = false (small_input), inScopeBool 1_349_999 = false (threshold_below), inScopeBool 1_350_000 = false (threshold_at (exclusive)), inScopeBool 1_350_001 = true (threshold_above) — kernel-decided.

- Independent spec states the boundary from statutory literals only
  (single literal 1_350_000, no impl identifier); universal axiom-free bridge
  (`agree_scope`) by `rfl`. Statutory literals live only in `def specInScope` before
  the first `theorem ` marker. 「百三十五万円を超える」 is STRICT (threshold itself does NOT qualify).

