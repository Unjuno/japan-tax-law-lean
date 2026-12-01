# Adversarial review — batch 431

Mechanical (script-generated), independent re-extraction of five dependency-free, single-statutory-literal normative units from the pinned e-Gov snapshot of 地方税法 `325AC0000000226` (revision `325AC0000000226_20261101_508AC0000000002`, raw `data/raw/325AC0000000226_20261101_508AC0000000002.law.json`, SHA-256 `3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53`). 相続税法 `325AC0000000073` was not used; 相続税法 is exhausted; focus on 地方税法. No human legal review is recorded; every unit remains `LEGAL_REVIEW_PENDING`.

**This document was produced mechanically by a script, not by a human reviewer. It is a transcription/structure check only and is NOT legal approval.** BY-DESIGN / CONFIRMED.

## Mining discipline

The ~880 MB queue `build/task_queue.json` (880,258,861 bytes) was read with ONE targeted mmap pass by `build/b431_mine_cache.py`, cached under gitignored `build/b431_candidates.json` (CAP=300 deterministic windows per (law, article) group; `CAP = 300`; ~10 minutes candidate-mining budget; no second queue read; pre-validation reads cache + pinned raw JSON + `tq.build_tasks`). Candidate mining preferred genuinely different amounts; avoided re-mining the already-drained single-literal `五十万円以下`/`三十万円以下` penalty class (batch 427); no fresh `五十万/三十万` penalty. Duplicates in JapanTaxLaw/*.lean + transcription checks (`checks_by_module()`, `data/TRANSCRIPTION_PINS`, `data/TRANSCRIPTION_CHECK_REGISTRY.json`) rejected.

## Near-duplicate sweep

Shared exact helper `from scripts.ci.near_duplicate import max_ratio` (`scripts/ci/near_duplicate.py`); 0.85 never lowered; no bespoke sweep; no sampling. Gate is against ALREADY MODELLED needles (modelled pool excluding batch-431 picks), not against the five picks. Scores (needle, modelled pool): 二月以内 0.3077; 三十日以内 0.5455; 千二百円を超える 0.7778; 七万円を超える 0.7059; 乗車定員が八十人を超えるもの 0.6667. **Maximum near-duplicate score = 0.7778 (< 0.85)**. No identical trimmed needle. No high pairwise repetition here; even if two articles repeat identical statutory text, distinct articles/ids would be BY-DESIGN/CONFIRMED as in batch 427, but these five needles are distinct amounts. No literal 1; no `一年以下`.

## Decimal-fragment guard

FULL surrounding raw clause context printed per needle. Chosen kanji numeral is a STANDALONE integer: `generate_verification_evidence.standalone_occurrence` True; `_in_decimal_run` False at occurrence; `「・」` absent from every needle; no sub-one decimal (`〇・〇五`,`一・五`,`二・五`,`三・五`,`四・五`,`八・四`); no fractional digit; no numeral inside kanji decimal run. Adjacent decimals in unrelated rows are NOT modelled. **No decimal truncation.**

## Semantic rule

The single kanji numeral >=2 is a GENUINE STANDALONE QUANTITY (numeric amount/limit), NOT an ordinal inside `第N項`/`第N号`/`第N条`, NOT `以下この項及び第N`, NOT `第N` cross-reference, NOT inside `「・」`. `（ｖｉｉ）`,`（７）`,`イ`/`ロ`/`ハ`,`第二項`,`第五項`,`第七項`,`第七十二条の四十一...`,`第七十四条`,`第百四十一条`,`二千人`,`八百円`,`一人一日`,`四万`,`五万六千`,`七万`(capped second occurrence),`二万九千`,`三万二千` are NOT the modelled literal. NOTE: a blanket mechanical rejection of `第N<suffix>` was tested and found UNSOUND; selection + recorded raw-context proof used, not a blanket filter. 以上/以下/以内 INCLUSIVE; 超え STRICT. No single-literal 百分のN ceiling (no rate-ratio literal in any needle); statutory literal 1 avoided.

## Pre-validation

Imported `scripts/ci/generate_verification_evidence.py` as a MODULE ONLY (`main()` NOT run); `checks_by_module()`; `tq.build_tasks` for 地方税法. Per id confirmed: kind in {CONDITION,EXCEPTION,EFFECT,DEEMING,PRESUMPTION,DELEGATION,READING,REFERENCE}; empty `unhandled_conditions`; `clause_correspondence` True basis `spec numerals / rate ratio in clause`; unit text in `scoped_article_text(law, article, needles)`; `coverage.exact` + `coverage.unique_ids`; `source_path` present; `dependencies` empty; NOT_STARTED; not already modelled; `source_sha256`+`revision`; verbatim law/revision/needle in scoped article+paragraph of pinned raw JSON; non-empty exact pinned `ArticleTitle` + ascii article label; `spec_literals`=={literal}; `independent_spec_ok`; `standalone_occurrence`; decimal guard. `MANDATORY_PREVALIDATION_ALL_OK True`.

## Spec rules

`def specInScope` keeps statutory literals only, no impl identifier, before first `theorem ` marker; `specInScope` independent; universal axiom-free bridge `agree_scope : inScope a ↔ specInScope a` (`rfl`/`unfold`, no `Classical.choice`, no `omega`, no `by_cases`); `inScope : Prop` + `inScopeBool` Decidable mirror + `inScopeBool_iff`; kernel-decided boundary examples; `implementation + inScope`; no `sorry`/`admit`/`axiom`. Single-literal 百分のN rule not applicable.

### LocalTax72_48_2TwoMonthsWithin.lean

独立再抽出（一次資料）による照合・判定。BY-DESIGN / CONFIRMED。Mechanical (script-generated), not human; transcription/structure check only, NOT legal approval.

- H/T/D/C/U: H（ONLY the 二月 以内 INCLUSIVE <=; two months on standalone kanji numeral 二=2 in 地方税法 art. 72_48_2, needle 「二月以内」. Other numerals, 構成要件, rates, 他項他条項 NOT MODELLED.）, T（scoped needle 照合 + transcription yield + registry + kernel 境界5区分 + lake build + transcription_audit 0 FAIL）, D（BY-DESIGN / CONFIRMED — mechanical only）, C（当該条文の他の数値・算定式・他項他条項は非介入）, U（人間の法的レビューなし、LEGAL_REVIEW_PENDING、法的評価・他条項は未判定）。

- pin: law `325AC0000000226` (地方税法), revision `325AC0000000226_20261101_508AC0000000002`, raw `data/raw/325AC0000000226_20261101_508AC0000000002.law.json`, SHA-256 `3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53`, article Num `72_48_2`, exact pinned `ArticleTitle` `第七十二条の四十八の二` (non-empty verbatim), ascii article label `72_48_2`, source path `LawBody[2]/MainProvision/MainProvision[1]/Article:72_48_2/Article#72_48_2/Paragraph#2/ParagraphSentence/Sentence#2`, kind `CONDITION`.

- id `NORM|b58b55aa5dc20e745dc7e63ba584f441d8a7645016ebf037ec56d8c9294bd216`; NOT_STARTED; dependency-free; coverage exact+unique_ids; `clause_correspondence` True `spec numerals / rate ratio in clause`; `MANDATORY_PREVALIDATION_ALL_OK True`; max near-duplicate 0.3077 < 0.85 vs modelled (shared `max_ratio`); no identical trimmed needle.

- needle 「二月以内」 verbatim in scoped article + paragraph + raw pinned JSON; `scoped_article_text` contains it; `source_path` present.

- RAW CONTEXT (mandatory decimal-fragment guard; full surrounding raw clause; no decimal truncation): 「…この場合において、当該更正又は決定の請求が次の各号のいずれかに該当するときは、当該更正又は決定の請求は、それぞれ当該各号に掲げる日から二月以内にしなければならない。…」.
  unit text: 「この場合において、当該更正又は決定の請求が次の各号のいずれかに該当するときは、当該更正又は決定の請求は、それぞれ当該各号に掲げる日から二月以内にしなければならない。」. `standalone_occurrence` True for `二`; `_in_decimal_run` False; `_in_decimal_run` not preceded by 「・」; `「・」` absent from needle; `_in_decimal_run` rejects fractional digits in kanji decimal runs; numeral `二`=2 is a GENUINE STANDALONE QUANTITY, NOT an ordinal inside `第N項/号/条`, NOT `以下この項及び第N`, NOT `第N` cross-reference. Adjacent `第...` references and other numerals are unmodelled. `一年以下`/literal 1 rejected; no `一`.

- boundaries (kernel `by decide`, `example`, universal `agree_scope`): inScopeBool 0,1; L-1,L,L+1; `inScope` L,¬L+1; `inScopeBool_iff`; `inScope a ↔ specInScope a`. INCLUSIVE <=; two months.

- statutory literal inside `def specInScope` before first `theorem `; `spec_literals`={2}; `independent_spec_ok`; no impl identifier in spec; no `Classical.choice`.

### LocalTax59AppealWithin30Days.lean

独立再抽出（一次資料）による照合・判定。BY-DESIGN / CONFIRMED。Mechanical (script-generated), not human; transcription/structure check only, NOT legal approval.

- H/T/D/C/U: H（ONLY the 三十日 以内 INCLUSIVE <=; thirty days on standalone kanji numeral 三十=30 in 地方税法 art. 59, needle 「三十日以内」. Other numerals, 構成要件, rates, 他項他条項 NOT MODELLED.）, T（scoped needle 照合 + transcription yield + registry + kernel 境界5区分 + lake build + transcription_audit 0 FAIL）, D（BY-DESIGN / CONFIRMED — mechanical only）, C（当該条文の他の数値・算定式・他項他条項は非介入）, U（人間の法的レビューなし、LEGAL_REVIEW_PENDING、法的評価・他条項は未判定）。

- pin: law `325AC0000000226` (地方税法), revision `325AC0000000226_20261101_508AC0000000002`, raw `data/raw/325AC0000000226_20261101_508AC0000000002.law.json`, SHA-256 `3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53`, article Num `59`, exact pinned `ArticleTitle` `第五十九条` (non-empty verbatim), ascii article label `59`, source path `LawBody[2]/MainProvision/MainProvision[1]/Article:59/Article#59/Paragraph#6/ParagraphSentence/Sentence#1`, kind `REFERENCE`.

- id `NORM|7387acc61b2d235130658d9a10c7f829386ce1844989ff97b9faf099c2f3e00c`; NOT_STARTED; dependency-free; coverage exact+unique_ids; `clause_correspondence` True `spec numerals / rate ratio in clause`; `MANDATORY_PREVALIDATION_ALL_OK True`; max near-duplicate 0.5455 < 0.85 vs modelled (shared `max_ratio`); no identical trimmed needle.

- needle 「三十日以内」 verbatim in scoped article + paragraph + raw pinned JSON; `scoped_article_text` contains it; `source_path` present.

- RAW CONTEXT (mandatory decimal-fragment guard; full surrounding raw clause; no decimal truncation): 「…第二項の規定による総務大臣の決定について違法があると認める道府県知事は、その決定の通知を受けた日から三十日以内に裁判所に出訴することができる。…」.
  unit text: 「第二項の規定による総務大臣の決定について違法があると認める道府県知事は、その決定の通知を受けた日から三十日以内に裁判所に出訴することができる。」. `standalone_occurrence` True for `三十`; `_in_decimal_run` False; `_in_decimal_run` not preceded by 「・」; `「・」` absent from needle; `_in_decimal_run` rejects fractional digits in kanji decimal runs; numeral `三十`=30 is a GENUINE STANDALONE QUANTITY, NOT an ordinal inside `第N項/号/条`, NOT `以下この項及び第N`, NOT `第N` cross-reference. Adjacent `第...` references and other numerals are unmodelled. `一年以下`/literal 1 rejected; no `一`.

- boundaries (kernel `by decide`, `example`, universal `agree_scope`): inScopeBool 0,1; L-1,L,L+1; `inScope` L,¬L+1; `inScopeBool_iff`; `inScope a ↔ specInScope a`. INCLUSIVE <=; thirty days.

- statutory literal inside `def specInScope` before first `theorem `; `spec_literals`={30}; `independent_spec_ok`; no impl identifier in spec; no `Classical.choice`.

### LocalTax76GolfRateAbove1200Strict.lean

独立再抽出（一次資料）による照合・判定。BY-DESIGN / CONFIRMED。Mechanical (script-generated), not human; transcription/structure check only, NOT legal approval.

- H/T/D/C/U: H（ONLY the 千二百円 を超える STRICT >; 1200 yen on standalone kanji numeral 千二百=1200 in 地方税法 art. 76, needle 「千二百円を超える」. Other numerals, 構成要件, rates, 他項他条項 NOT MODELLED.）, T（scoped needle 照合 + transcription yield + registry + kernel 境界5区分 + lake build + transcription_audit 0 FAIL）, D（BY-DESIGN / CONFIRMED — mechanical only）, C（当該条文の他の数値・算定式・他項他条項は非介入）, U（人間の法的レビューなし、LEGAL_REVIEW_PENDING、法的評価・他条項は未判定）。

- pin: law `325AC0000000226` (地方税法), revision `325AC0000000226_20261101_508AC0000000002`, raw `data/raw/325AC0000000226_20261101_508AC0000000002.law.json`, SHA-256 `3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53`, article Num `76`, exact pinned `ArticleTitle` `第七十六条` (non-empty verbatim), ascii article label `76`, source path `LawBody[2]/MainProvision/MainProvision[1]/Article:76/Article#76/Paragraph#2/ParagraphSentence/Sentence#1`, kind `CONDITION`.

- id `NORM|d034f705141ccc06c5a27bc6c3b79af9d17d53c3cc7ee23919bdf65528e05a66`; NOT_STARTED; dependency-free; coverage exact+unique_ids; `clause_correspondence` True `spec numerals / rate ratio in clause`; `MANDATORY_PREVALIDATION_ALL_OK True`; max near-duplicate 0.7778 < 0.85 vs modelled (shared `max_ratio`); no identical trimmed needle.

- needle 「千二百円を超える」 verbatim in scoped article + paragraph + raw pinned JSON; `scoped_article_text` contains it; `source_path` present.

- RAW CONTEXT (mandatory decimal-fragment guard; full surrounding raw clause; no decimal truncation): 「…道府県は、前項に定める標準税率を超える税率でゴルフ場利用税を課する場合には、千二百円を超える税率で課することができない。…」.
  unit text: 「道府県は、前項に定める標準税率を超える税率でゴルフ場利用税を課する場合には、千二百円を超える税率で課することができない。」. `standalone_occurrence` True for `千二百`; `_in_decimal_run` False; `_in_decimal_run` not preceded by 「・」; `「・」` absent from needle; `_in_decimal_run` rejects fractional digits in kanji decimal runs; numeral `千二百`=1200 is a GENUINE STANDALONE QUANTITY, NOT an ordinal inside `第N項/号/条`, NOT `以下この項及び第N`, NOT `第N` cross-reference. Adjacent `第...` references and other numerals are unmodelled. `一年以下`/literal 1 rejected; no `一`.

- boundaries (kernel `by decide`, `example`, universal `agree_scope`): inScopeBool 0,1; L-1,L,L+1; `inScope` L,¬L+1; `inScopeBool_iff`; `inScope a ↔ specInScope a`. STRICT >; 1200 yen.

- statutory literal inside `def specInScope` before first `theorem `; `spec_literals`={1200}; `independent_spec_ok`; no impl identifier in spec; no `Classical.choice`.

### LocalTax34LifeInsuranceAbove70000Strict.lean

独立再抽出（一次資料）による照合・判定。BY-DESIGN / CONFIRMED。Mechanical (script-generated), not human; transcription/structure check only, NOT legal approval.

- H/T/D/C/U: H（ONLY the 七万円 を超える STRICT >; 70000 yen on standalone kanji numeral 七万=70000 in 地方税法 art. 34, needle 「七万円を超える」. Other numerals, 構成要件, rates, 他項他条項 NOT MODELLED.）, T（scoped needle 照合 + transcription yield + registry + kernel 境界5区分 + lake build + transcription_audit 0 FAIL）, D（BY-DESIGN / CONFIRMED — mechanical only）, C（当該条文の他の数値・算定式・他項他条項は非介入）, U（人間の法的レビューなし、LEGAL_REVIEW_PENDING、法的評価・他条項は未判定）。

- pin: law `325AC0000000226` (地方税法), revision `325AC0000000226_20261101_508AC0000000002`, raw `data/raw/325AC0000000226_20261101_508AC0000000002.law.json`, SHA-256 `3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53`, article Num `34`, exact pinned `ArticleTitle` `第三十四条` (non-empty verbatim), ascii article label `34`, source path `LawBody[2]/MainProvision/MainProvision[1]/Article:34/Article#34/Paragraph#1/Item#5/ItemSentence/Column#2/Sentence#1`, kind `CONDITION`.

- id `NORM|2a73e6bb00d0e2b23fab5f5ee6030ab920ce010289b3f68888b4508775328970`; NOT_STARTED; dependency-free; coverage exact+unique_ids; `clause_correspondence` True `spec numerals / rate ratio in clause`; `MANDATORY_PREVALIDATION_ALL_OK True`; max near-duplicate 0.7059 < 0.85 vs modelled (shared `max_ratio`); no identical trimmed needle.

- needle 「七万円を超える」 verbatim in scoped article + paragraph + raw pinned JSON; `scoped_article_text` contains it; `source_path` present.

- RAW CONTEXT (mandatory decimal-fragment guard; full surrounding raw clause; no decimal truncation): 「…次のイからハまでに掲げる場合の区分に応じ、それぞれイからハまでに定める金額の合計額（当該合計額が七万円を超える場合には、七万円）…」.
  unit text: 「次のイからハまでに掲げる場合の区分に応じ、それぞれイからハまでに定める金額の合計額（当該合計額が七万円を超える場合には、七万円）」. `standalone_occurrence` True for `七万`; `_in_decimal_run` False; `_in_decimal_run` not preceded by 「・」; `「・」` absent from needle; `_in_decimal_run` rejects fractional digits in kanji decimal runs; numeral `七万`=70000 is a GENUINE STANDALONE QUANTITY, NOT an ordinal inside `第N項/号/条`, NOT `以下この項及び第N`, NOT `第N` cross-reference. Adjacent `第...` references and other numerals are unmodelled. `一年以下`/literal 1 rejected; no `一`.

- boundaries (kernel `by decide`, `example`, universal `agree_scope`): inScopeBool 0,1; L-1,L,L+1; `inScope` L,¬L+1; `inScopeBool_iff`; `inScope a ↔ specInScope a`. STRICT >; 70000 yen.

- statutory literal inside `def specInScope` before first `theorem `; `spec_literals`={70000}; `independent_spec_ok`; no impl identifier in spec; no `Classical.choice`.

### LocalTax154SeatingAbove80Strict.lean

独立再抽出（一次資料）による照合・判定。BY-DESIGN / CONFIRMED。Mechanical (script-generated), not human; transcription/structure check only, NOT legal approval.

- H/T/D/C/U: H（ONLY the 八十人 を超える STRICT >; 80 persons on standalone kanji numeral 八十=80 in 地方税法 art. 154, needle 「乗車定員が八十人を超えるもの」. Other numerals, 構成要件, rates, 他項他条項 NOT MODELLED.）, T（scoped needle 照合 + transcription yield + registry + kernel 境界5区分 + lake build + transcription_audit 0 FAIL）, D（BY-DESIGN / CONFIRMED — mechanical only）, C（当該条文の他の数値・算定式・他項他条項は非介入）, U（人間の法的レビューなし、LEGAL_REVIEW_PENDING、法的評価・他条項は未判定）。

- pin: law `325AC0000000226` (地方税法), revision `325AC0000000226_20261101_508AC0000000002`, raw `data/raw/325AC0000000226_20261101_508AC0000000002.law.json`, SHA-256 `3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53`, article Num `154`, exact pinned `ArticleTitle` `第百五十四条` (non-empty verbatim), ascii article label `154`, source path `LawBody[2]/MainProvision/MainProvision[1]/Article:154/Article#154/Paragraph#1/TableStruct/Table/TableRow/TableColumn/Sentence#1`, kind `CONDITION`.

- id `NORM|be5ebc7a4db16833e545fe2361ea0ea9af63e3067849e69820bc3adfce603b0b`; NOT_STARTED; dependency-free; coverage exact+unique_ids; `clause_correspondence` True `spec numerals / rate ratio in clause`; `MANDATORY_PREVALIDATION_ALL_OK True`; max near-duplicate 0.6667 < 0.85 vs modelled (shared `max_ratio`); no identical trimmed needle.

- needle 「乗車定員が八十人を超えるもの」 verbatim in scoped article + paragraph + raw pinned JSON; `scoped_article_text` contains it; `source_path` present.

- RAW CONTEXT (mandatory decimal-fragment guard; full surrounding raw clause; no decimal truncation): 「…（ｖｉｉ）乗車定員が八十人を超えるもの…」.
  unit text: 「（ｖｉｉ）乗車定員が八十人を超えるもの」. `standalone_occurrence` True for `八十`; `_in_decimal_run` False; `_in_decimal_run` not preceded by 「・」; `「・」` absent from needle; `_in_decimal_run` rejects fractional digits in kanji decimal runs; numeral `八十`=80 is a GENUINE STANDALONE QUANTITY, NOT an ordinal inside `第N項/号/条`, NOT `以下この項及び第N`, NOT `第N` cross-reference. Adjacent `第...` references and other numerals are unmodelled. `一年以下`/literal 1 rejected; no `一`.

- boundaries (kernel `by decide`, `example`, universal `agree_scope`): inScopeBool 0,1; L-1,L,L+1; `inScope` L,¬L+1; `inScopeBool_iff`; `inScope a ↔ specInScope a`. STRICT >; 80 persons.

- statutory literal inside `def specInScope` before first `theorem `; `spec_literals`={80}; `independent_spec_ok`; no impl identifier in spec; no `Classical.choice`.

