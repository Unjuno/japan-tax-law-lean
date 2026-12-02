# Independent adversarial review — 地方税法 art.72の80の2(6) DELEGATION

**Reviewer mode:** independent adversarial re-derivation. Author prose, prior
review stubs, and self-reported checks in the Lean comments were **not** trusted;
every claim below was re-measured against the pinned authoritative source and
the actual Lean kernel. CJK strings were copied **programmatically** from
`build/task_queue.json` by `normative_id`, not hand-typed.

## Unit identity (re-measured)

- Normative unit id (`normative_id` == `id` == `unit_id`): `NORM|1cc884a2e4a5e53de610fbe654442bcc0d09039b399d2c3aa5417cb7053c417e`
- Law id: `325AC0000000226`; official title: `地方税法`; law type: `Act`; law number: `昭和二十五年法律第二百二十六号`
- Law (authoritative `data/INVENTORY.json`, `scripts/ci/normative_core.py` identity): `地方税法 / 325AC0000000226 / Act`
- Revision / history id: `325AC0000000226_20261101_508AC0000000002`; enforcement_date `2026-11-01`
- Article `72_80_2` = 第七十二条の八十の二; paragraph `6`; provision `MAIN`; `ordinal` `0`
- Article caption (raw, independent read): `（法人課税信託等の受託者に関するこの節の規定の適用）`; article title `第七十二条の八十の二`
- Source file: `data/raw/325AC0000000226_20261101_508AC0000000002.law.json`; source SHA-256: `3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53` (recomputed; matches queue + impl + doc; byte size 12181725)
- Exact source_path (string-identical in impl + unit doc + queue):
  `LawBody[2]/MainProvision/MainProvision[1]/Article:72_80_2/Article#72_80_2/Paragraph#6/ParagraphSentence/Sentence#1`
- Structural check (independent tag walk reproducing `normative_core.iter_articles`/`iter_text_units`, NOT trusting repo output):
  Paragraph#6 → `ParagraphSentence` → `Sentence Num="1"`; full-width `６` lives in sibling `<ParagraphNum>`, NOT inside needle.

## Verbatim needle (copied programmatically from `build/task_queue.json` by `normative_id`; byte-exact, no near-miss)

「前各項に定めるもののほか、法人課税信託等の受託者についてのこの節の規定の適用に関し必要な事項は、政令で定める。」

- needle length = 55 Unicode code points; UTF-8 byte length = 165
- raw whole-law flattened occurrences = **1**; reconstructed-leaf occurrences = **1**; hit at exact `source_path` = **1**
- byte-identical inside `「」` in: `JapanTaxLaw/LocalTaxArt72_80_2CorporateTrustApplicationDelegation.lean`, `JapanTaxLaw/LocalTaxArt72_80_2CorporateTrustApplicationDelegationTests.lean`, `docs/UNIT_LocalTaxArt72_80_2CorporateTrustApplicationDelegation.md`, this doc
- count inside `transcription_audit.py` check = `前各項...。` decoded via `ast.literal_eval` == queue needle (PASS); **no** half-width `,`/`.`, **no** `条例`, **no** `省令`, **no** `国税庁長官`, **no** `財務大臣`, **no** added/dropped characters

### CJK codepoint audit (needle, index : U+XXXX : char)

| i | codepoint | char |
|---|---|---|
| 0 | `U+524D` | 前 |
| 1 | `U+5404` | 各 |
| 2 | `U+9805` | 項 |
| 3 | `U+306B` | に |
| 4 | `U+5B9A` | 定 |
| 5 | `U+3081` | め |
| 6 | `U+308B` | る |
| 7 | `U+3082` | も |
| 8 | `U+306E` | の |
| 9 | `U+306E` | の |
| 10 | `U+307B` | ほ |
| 11 | `U+304B` | か |
| 12 | `U+3001` | 、 |
| 13 | `U+6CD5` | 法 |
| 14 | `U+4EBA` | 人 |
| 15 | `U+8AB2` | 課 |
| 16 | `U+7A0E` | 税 |
| 17 | `U+4FE1` | 信 |
| 18 | `U+8A17` | 託 |
| 19 | `U+7B49` | 等 |
| 20 | `U+306E` | の |
| 21 | `U+53D7` | 受 |
| 22 | `U+8A17` | 託 |
| 23 | `U+8005` | 者 |
| 24 | `U+306B` | に |
| 25 | `U+3064` | つ |
| 26 | `U+3044` | い |
| 27 | `U+3066` | て |
| 28 | `U+306E` | の |
| 29 | `U+3053` | こ |
| 30 | `U+306E` | の |
| 31 | `U+7BC0` | 節 |
| 32 | `U+306E` | の |
| 33 | `U+898F` | 規 |
| 34 | `U+5B9A` | 定 |
| 35 | `U+306E` | の |
| 36 | `U+9069` | 適 |
| 37 | `U+7528` | 用 |
| 38 | `U+306B` | に |
| 39 | `U+95A2` | 関 |
| 40 | `U+3057` | し |
| 41 | `U+5FC5` | 必 |
| 42 | `U+8981` | 要 |
| 43 | `U+306A` | な |
| 44 | `U+4E8B` | 事 |
| 45 | `U+9805` | 項 |
| 46 | `U+306F` | は |
| 47 | `U+3001` | 、 |
| 48 | `U+653F` | 政 |
| 49 | `U+4EE4` | 令 |
| 50 | `U+3067` | で |
| 51 | `U+5B9A` | 定 |
| 52 | `U+3081` | め |
| 53 | `U+308B` | る |
| 54 | `U+3002` | 。 |

## Cabinet-order prescription (independently re-read)

Final clause = `政令で定める。` — necessary matters beyond `前各項` (前各項に定めるもののほか) concerning `法人課税信託等の受託者についてのこの節の規定の適用` (application of **this section** to trustees of **corporate-tax trusts, etc.**) are **`政令で定める`** = prescribed by **Cabinet Order (政令)**. Not `条例`, not `省令`, not `国税庁長官`, not `財務大臣`. Law = **地方税法 (Local Tax Law)**, `325AC0000000226`, `Act`. **No claim that this unit is or references national Corporate Tax Law** — `法人課税信託` (corporate-tax trust) is not national Corporate Tax Law; `等` = "etc."

Key statutory terms re-read verbatim from raw:
- `法人課税信託等` = 法人課税信託 (corporate-tax trust) 又は 公益信託 (public-benefit trust), i.e. 法人課税信託等; `等` = "and the like" (art.72の80の2(1) defines `法人課税信託等` = 法人課税信託又は公益信託).
- `受託者` = trustee; `この節` = this section (地方税法 第七十二条の七十八–前条 etc., minus excluded articles per (1)); `規定の適用に関し必要な事項` = matters necessary for applying the provisions.

## Norm kind / queue fields (re-measured, NOT inferred from prose)

- `kind` = `DELEGATION`; `kinds` = `["DELEGATION"]`; `norm_type` = `DELEGATION`
- `unhandled_conditions` (unhandled) = `[]`
- `dependencies` (deps) = `[]`
- `decomposed` = `true`; `scope` = `FULL_ARTICLE`; `provision` = `MAIN`; `provision_no` = ``
- `legal_review` = `LEGAL_REVIEW_PENDING`; `completion_claim` = `false`
- `status` field present (`FULLY_VERIFIED` in queue) is orthogonal to this review; **this adversarial review makes no completion claim** and does not set any `adversarial_review` flag.
- normative-id uniqueness: `normative_id` occurs exactly once in `build/task_queue.json`; queue invariant `normative ids unique` 17/17 PASS.

## Model slice (checked against `JapanTaxLaw/LocalTaxArt72_80_2CorporateTrustApplicationDelegation.lean`)

- `def inScope (cabinetDesignated : Bool) : Bool := cabinetDesignated` — **inScope Bool designation gate**; no numeric amount; no content; no cross-law constant.
- **boundary theorem 1**: `designated_in_scope : inScope true = true := rfl`
- **boundary theorem 2**: `undesignated_out_of_scope : inScope false = false := rfl`
- independent spec (`JapanTaxLaw/LocalTaxArt72_80_2CorporateTrustApplicationDelegationSpec.lean`, separate module, `Prop`, not `Bool`, NOT defined via `inScope`):
  `def SpecInScope (b : Bool) : Prop := b = true`
- **spec_agreement**: `spec_agreement (b : Bool) : inScope b = true ↔ SpecInScope b := by cases b <;> rfl` — proved **by cases** (`Bool` has 2 constructors; closed by `rfl` in each branch).
- `inScope` total on `Bool`; `true→true`, `false→false`. **3 axiom-free theorems** for this unit (no `sorryAx`, no `Classical.choice`, no other axioms).
- only `import JapanTaxLaw.TaxFinance`; **imports once each**; umbrella `JapanTaxLaw.lean` imports `...LocalTaxArt72_80_2CorporateTrustApplicationDelegation` / `...LocalTaxArt72_80_2CorporateTrustApplicationDelegationSpec` / `...LocalTaxArt72_80_2CorporateTrustApplicationDelegationTests` exactly once (3049 imports total, 0 duplicates, canonical).

## Proof hygiene (checked, NOT trusting comments)

- `scripts/ci/check_no_sorry.py` → no forbidden placeholder proofs (whole repo).
- Comment-stripped code scan: no `sorry`, `admit`, `axiom`, `native_decide`, `Classical.choice`, `sorryAx`, `propext`, `simp`, `simp_all`, `decide`, `aesop`, `omega`, `linarith`, `nlinarith`, `positivity`, `norm_num`, `ring`, `set_option`, `unsafe`, `partial`, `implemented_by`, `Quot.sound`, `Lean.ofReduceBool`.
- Proof bodies contain ONLY `rfl`, `cases b <;> rfl`, and references to already-proved theorems. The tokens `sorry`/`admit`/`axiom`/`Classical.choice`/`simp`/`propext`/`decide` appear only inside `/-! … -/` doc comments that NEGATE their use.
- `spec` says no `decide`/`simp`/`propext`; confirmed none used. No `Classical` import; `TaxFinance` imports only `Std`.

## Mandated checks 1–16 — independent verification results

| # | check | result |
|---|---|---|
| 1 | raw SHA256 | PASS — recomputed `3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53` over `data/raw/325AC0000000226_20261101_508AC0000000002.law.json`; == queue `source_sha256` == impl == `data/INVENTORY.json` (uppercase) |
| 2 | needle exactly once at exact `source_path` (tag walk) + cabinet-order prescription | PASS — independent walk; count==1; `政令で定める`; no 条例/省令/etc. |
| 3 | `source_path` exact in impl/doc | PASS — string-identical `LawBody[2]/MainProvision/MainProvision[1]/Article:72_80_2/Article#72_80_2/Paragraph#6/ParagraphSentence/Sentence#1` |
| 4 | INVENTORY identity `地方税法 / 325AC0000000226 / Act` | PASS — `data/INVENTORY.json` `official_title`=地方税法 `law_id`=325AC0000000226 `law_type`=Act |
| 5 | kind `DELEGATION`, `unhandled=[]`, `deps=[]` | PASS — `kind`/`kinds`/`norm_type`=DELEGATION; `unhandled_conditions=[]`; `dependencies=[]` |
| 6 | fidelity, no invented content, NOT MODELLED, codepoints | PASS — byte-verbatim needle; nothing added; NOT MODELLED; codepoint table above |
| 7 | needle verbatim in impl/tests/unit doc/this doc; no near-misses | PASS — count==1 in each; byte-exact inside `「」` |
| 8 | audit literal decodes; names unique; whole-law file locator; total 868; run 868/868 | PASS — `ast.literal_eval` literal == queue needle; this check name occurs once; locator kind `file`, `find=None`, law `325AC0000000226` (whole-law); total yields 868; `transcription audit: 868/868 checks passed`. NOTE(observation, not unit defect): repo-wide check-name uniqueness is not globally met (868 total / 835 unique; 32 duplicate names elsewhere); this unit's name is unique. |
| 9 | imports once each | PASS — impl↔spec↔tests single imports; umbrella once; 3049 unique; `verify_queue_invariants` 17/17 |
| 10 | no forbidden placeholders / `simp` in proof bodies | PASS — `check_no_sorry.py`; comment-stripped scan clean; `sorry`/`admit`/`axiom`/`simp` only in comments |
| 11 | `#print axioms` ALL SIX, probe in PARENT dir, `set PATH=C:\Users\user\.elan\bin;%PATH% && lake env lean <probe>.lean` | PASS — all six report `does not depend on any axioms` (see transcript) |
| 12 | independent spec distinct, by cases | PASS — separate `SpecInScope` `Prop`; `spec_agreement` by `cases b <;> rfl`. NOTE(observation): `inScope` is identity, so `inScope b = true ↔ SpecInScope b` reduces to `b = true ↔ b = true`; distinctness is structural (separate def/module, Prop vs Bool, not derived from `inScope`), exactly the mandated slice; not a unit defect. |
| 13 | full `lake build` | PASS — `lake build` → `Build completed successfully (3052 jobs)`; pre-existing linter warnings in OTHER modules only; nothing in this unit |
| 14 | no cross-law constant; content & legal correctness NOT MODELLED | PASS — only `JapanTaxLaw.TaxFinance` shared base; `inScope` references no other law; `dependencies=[]`; queue: no cross-law constant; NOT MODELLED |
| 15 | `LEGAL_REVIEW_PENDING`; no completion claim | PASS — queue `legal_review=LEGAL_REVIEW_PENDING`; doc `U`; `completion_claim=false`; no `adversarial_review` flag set; review claims no legal correctness |
| 16 | no national Corporate Tax Law claim; UNIT docs use exact mixed-case adversarial filename | PASS — no national Corporate Tax Law claim in impl/spec/tests/unit doc/this doc; `法人課税信託等` is the statutory term here, not national Corporate Tax Law; unit doc references exact `docs/ADVERSARIAL_LocalTaxArt72_80_2CorporateTrustApplicationDelegation.md`; this file is `docs/ADVERSARIAL_LocalTaxArt72_80_2CorporateTrustApplicationDelegation.md` |

## `#print axioms` transcript (probe `D:\CodexData\Temp\opencode\_probe_art72.lean`, PARENT dir)

```
set PATH=C:\Users\user\.elan\bin;%PATH% && lake env lean ..\_probe_art72.lean
'JapanTaxLaw.LocalTaxArt72_80_2CorporateTrustApplicationDelegation.designated_in_scope' does not depend on any axioms
'JapanTaxLaw.LocalTaxArt72_80_2CorporateTrustApplicationDelegation.undesignated_out_of_scope' does not depend on any axioms
'JapanTaxLaw.LocalTaxArt72_80_2CorporateTrustApplicationDelegation.spec_agreement' does not depend on any axioms
```

(Unit-1 trio printed in the same run; see its doc.)

## Fidelity / legal-correctness boundary

- This unit models **only** the `政令` designation gate. The statutory sentence is reproduced byte-verbatim; nothing is added.
- **Content & legal correctness are NOT MODELLED.** Whether any particular matter is in fact `政令`-prescribed (i.e., that `cabinetDesignated` holds for any concrete matter) is caller-established and **NOT MODELLED**; which necessary matters a Cabinet Order actually prescribes is outside scope.
- No national Corporate Tax Law claim; no cross-law constant; no cross-law dependency. (本法令は 地方税法; not national Corporate Tax Law.)

## Verdict

**NO FINDINGS** for `NORM|1cc884a2e4a5e53de610fbe654442bcc0d09039b399d2c3aa5417cb7053c417e`. All 16 mandated checks independently re-measured PASS **for this unit**; one non-blocking repo-wide observation under check 8 is noted below (not a defect in this unit).
`LEGAL_REVIEW_PENDING`. Human legal review is NOT performed here. **No completion claim.**
Cabinet-order content, whether any concrete matter is 政令-prescribed, and legal correctness remain **NOT MODELLED**.

### Non-blocking adversarial observations (NOT defects in this unit)

1. Check-8 repo-wide: `transcription_audit.py` has 868 checks but 835 unique names (32 duplicate names; not incl. this unit); 868/868 still passes. This unit's check name is unique.
2. Check-12: `spec_agreement` is `iff_self` after reduction because `inScope` is the identity gate; independence is structural, not strengthening. Mandated slice is satisfied.
3. `sorry`/`admit`/`axiom`/`simp`/`propext`/`decide` occur in comments only; no proof-body usage.
4. Full `lake build` emits pre-existing linter warnings in unrelated modules; none in this unit.
5. `法人課税信託等` (corporate-tax trust / public-benefit trust) is the statutory object; it is NOT a claim about national Corporate Tax Law.
