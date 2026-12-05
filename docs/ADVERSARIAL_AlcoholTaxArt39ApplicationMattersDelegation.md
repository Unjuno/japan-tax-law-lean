# Independent adversarial review — 酒税法 art.39(26) DELEGATION

Unit: `NORM|8718b2bc27041c33f79a01974df07f9329b88f2cf668a3651be809214c4d6be1`
Article (raw): 附則 第三十九条第二十六項 （政令への委任）; provision `SUPPLEMENTARY`.

## VERDICT

**NO FINDINGS for this assigned unit.** All 15 mandated checks independently re-verified against authoritative raw source; model is transcription-faithful and kernel-checked; all 3 unit theorems (6 total across both units) axiom-free; no invented content; computable slice only; NOT MODELLED + LEGAL_REVIEW_PENDING; **no completion claim**. Concrete findings below are OUTSIDE this assigned unit; nothing was modified (read-only shared tree; only this review doc written).

## Verbatim source text (copied programmatically from build/task_queue.json by normative_id; not hand-typed; no near-miss)

「前各項に定めるもののほか、これらの規定の適用に関し必要な事項は、政令で定める。」

- needle source field: `text` (== `norm_fragment`, len 39 < 240); normative_id occurs exactly once in queue.
- needle length (Unicode scalar values): 39
- needle codepoints (U+XXXX, order preserved): `U+524D U+5404 U+9805 U+306B U+5B9A U+3081 U+308B U+3082 U+306E U+306E U+307B U+304B U+3001 U+3053 U+308C U+3089 U+306E U+898F U+5B9A U+306E U+9069 U+7528 U+306B U+95A2 U+3057 U+5FC5 U+8981 U+306A U+4E8B U+9805 U+306F U+3001 U+653F U+4EE4 U+3067 U+5B9A U+3081 U+308B U+3002`
- needle ends with U+3002; no leading/trailing whitespace; no half-width katakana; no variation selector; no CJK-compatibility variant; no normalization applied; no CRLF inside needle.
- prescribing authority: ends with 政令で定める (政令 = cabinet order; NOT 省令, NOT 命令); scope: in addition to 前各項, matters necessary for applying these provisions (これらの規定の適用に関し必要な事項) are prescribed by cabinet order (政令で定める).
- occurrences in pinned raw law: exactly 1 (raw UTF-8 file text; raw UTF-8 bytes; flattened text; whitespace-normalized text; whole-law scan; paragraph-sentence scan).

## Source identity / pin (independently re-checked, authoritative raw)

- law id `328AC0000000006`; official title 酒税法; law type `Act`; law number `昭和二十八年法律第六号`; NOT any other tax law; no cross-law identity.
- INVENTORY `data/INVENTORY.json` (327 laws; snapshot 2026-11-15): exactly one match; identity = 酒税法 / 328AC0000000006 / Act; revision `328AC0000000006_20260525_506AC0000000052`; `current_revision_status=CurrentEnforced`; `raw_snapshot.source_sha256` stored uppercase, matches recomputed lowercase.
- raw snapshot `data/raw/328AC0000000006_20260525_506AC0000000052.law.json` (657678 bytes); SHA-256 recomputed independently `01d87149a80f64fa70d8b6eafffead6341982d902c4d206630cbc3f91c781e70` (matches pin).
- raw law itself: `law_info.law_type=Act`, `law_info.law_id=328AC0000000006`, `law_info.law_num=昭和二十八年法律第六号`, `revision_info.law_title=酒税法`, `revision_info.law_revision_id=328AC0000000006_20260525_506AC0000000052`; enforcement `2026-05-25`; source URL `https://laws.e-gov.go.jp/api/2/law_data/328AC0000000006_20260525_506AC0000000052`.
- revision `328AC0000000006_20260525_506AC0000000052`; enforcement `2026-05-25` (amendment 506AC0000000052); NOT confused with promulgation 1953-02-28 nor with historical versions.
- exact source_path (byte-exact; present in impl + unit doc + this doc): `LawBody[62]/SupplProvision/SupplProvision[8]/Article:39/Article#39/Paragraph#26/ParagraphSentence/Sentence#1`
- independent tag walk reaches exactly one node at that path; tag `Sentence` attr `Num=1 WritingMode=vertical`; parent `ParagraphSentence`; `Paragraph#N`; `Article#...`; `MainProvision`/`SupplProvision`; `LawBody`; `Law`; text == needle; standalone leaf (no nested elements); not a table cell; not an item.

## Queue facts (build/task_queue.json read-only; machine-derived != legal completion)

- normative id `NORM|8718b2bc27041c33f79a01974df07f9329b88f2cf668a3651be809214c4d6be1` occurs exactly once; all 396854 ids globally unique (normative id; unit_id == normative_id).
- kind `DELEGATION`; norm_type `DELEGATION`; kinds `["DELEGATION"]`; provision `SUPPLEMENTARY`; scope `FULL_ARTICLE`; ordinal 0; `decomposed=true`.
- unhandled_conditions `[]`; dependencies `[]`; blockers `[]`; no cross-law dependency.
- article coverage `exact=true`, `original_length == reconstructed_length`, `unique_ids=true`, `status=COVERED`; `unresolved=69` counts OTHER units in same article, NOT this unit; my unit `unhandled_conditions=[]`.
- article disambiguation: `酒税法 has 4 nodes tag `Article Num=39`; my unit pins the one in `SupplProvision[8]` of `LawBody[62]` (caption 政令への委任), NOT `SupplProvision[4]`/`[9]`/`[3]`; my unit is its unique `Paragraph#26``
- `legal_review=LEGAL_REVIEW_PENDING`; `completion_claim=false`.
- queue invariant total units `396854`; law `328AC0000000006`; source_sha256 `01d87149a80f64fa70d8b6eafffead6341982d902c4d206630cbc3f91c781e70`; source_file `data/raw/328AC0000000006_20260525_506AC0000000052.law.json`.

## Lean model review (axiom-free; independently re-verified)

- `JapanTaxLaw/AlcoholTaxArt39ApplicationMattersDelegation.lean`: `inScope (cabinetDesignated : Bool) : Bool := cabinetDesignated`; trivial Bool designation gate; no number/unit; no numeric amount; import `JapanTaxLaw.TaxFinance` once; no `JapanTaxLaw.TaxFinance.*` constant referenced; no `JapanTaxLaw.X` cross-law constant; no other law constant; no cross-law constant introduced; queue `deps=[]`.
- boundary theorems (2): `JapanTaxLaw.AlcoholTaxArt39ApplicationMattersDelegation.designated_in_scope : inScope true = true := rfl`; `JapanTaxLaw.AlcoholTaxArt39ApplicationMattersDelegation.undesignated_out_of_scope : inScope false = false := rfl`. Boundary values exactly `true`/`false`, both directions reachable; no extra hypotheses.
- independent spec `JapanTaxLaw/AlcoholTaxArt39ApplicationMattersDelegationSpec.lean`: `SpecInScope (b : Bool) : Prop := b = true`; representationally distinct `Bool -> Prop`; NOT alias of `inScope` (`Bool -> Bool`); NOT defined from `inScope`; `spec_agreement (b : Bool) : inScope b = true ↔ SpecInScope b := by cases b <;> rfl`.
- `spec_agreement` after case split reduces to `true=true ↔ true=true` / `false=true ↔ false=true`, reflexivity; holds `true`/`false`; independent spec distinct; proved by cases. 3 axiom-free theorems per unit; **6 total**; no extra theorem smuggled in.
- `JapanTaxLaw/AlcoholTaxArt39ApplicationMattersDelegationTests.lean`: 4 kernel-checked `example`s; needle verbatim in `「」` comment; no proof content.
- needle verbatim (exact match; count=1) in impl (incl `「」`) + Tests `「」` + unit doc `「」` + this doc `「」`; no near-miss; exact codepoints preserved (no NFC/NFKC); source_path byte-exact in impl + unit doc + this doc; CJK checked at codepoint level.
- no `sorry`/`admit`/`axiom`/`Classical.choice`/`sorryAx`/`native_decide`/`omega`/`aesop`; no `simp` in proof bodies; no forbidden placeholder; proof bodies only `rfl` / `cases b <;> rfl`; `check_no_sorry.py` passes; independent comment/string-strip scan passes; no `unsafe`/`partial`.
- imports once each; umbrella `JapanTaxLaw.lean` imports `AlcoholTaxArt39ApplicationMattersDelegation`, `AlcoholTaxArt39ApplicationMattersDelegationSpec`, `AlcoholTaxArt39ApplicationMattersDelegationTests`, `JapanTaxLaw.TaxFinance` once; Spec imports impl once; Tests imports Spec once.
- no forbidden placeholders; modules `JapanTaxLaw/AlcoholTaxArt39ApplicationMattersDelegation.lean`, `JapanTaxLaw/AlcoholTaxArt39ApplicationMattersDelegationSpec.lean`, `JapanTaxLaw/AlcoholTaxArt39ApplicationMattersDelegationTests.lean`; CRLF file endings only, CJK needle bytes intact.

## Transcription audit / CI (read-only run)

- `python scripts/ci/transcription_audit.py` -> **`transcription audit: 879/879 checks passed`**; total==879; NOT semantics, NOT legal correctness.
- my checks PASS: `alcohol tax law art.39(26) application matters delegation - AlcoholTaxArt39ApplicationMattersDelegation.lean`.
- whole-law `file` locator (NOT `article`); `None` article arg; my check name unique (see finding F2 on global duplicates); my unit's normative id unique.
- audit literal written as `\uXXXX` escapes in Python source; `ast`/`json`-style decode -> exact CJK; literal == queue needle; `contains` on whitespace-normalized flattened whole law; PASS.
- `check_no_sorry.py` -> no forbidden placeholder proofs found in tracked Lean sources (+ independent scan my 6 modules).
- full `lake build` (`set PATH=C:\Users\user\.elan\bin;%PATH% && lake build`) -> **Build completed successfully (3124 jobs)**; pre-existing warnings elsewhere; none for this unit.
- `python scripts/ci/verify_merged_artifacts.py` -> merged artifact guard intact (CRLF-normalized sha; evidence sha match recorded); NOT run with `--write`; nothing modified.
- `#print axioms` (ALL SIX, this unit + paired unit): probe `_axiom_probe.lean` in PARENT `D:\CodexData\Temp\opencode`; `import JapanTaxLaw`; `set PATH=C:\Users\user\.elan\bin;%PATH% && lake env lean ..\_axiom_probe.lean`; `lake env` from repo root; every theorem **does not depend on any axioms** (no `sorryAx`, no `Classical.choice`, no `propext`, no `Quot.sound`, no `Lean.ofReduceBool`, no `Lean.trustCompiler`).

## Fidelity / scope / legal status

- No invented content; only `inScope` identity + `true/false`; English comments descriptive; no numbers/amounts/rates/dates in formal model; quote byte-verbatim; nothing beyond queue text + raw source asserted.
- NOT MODELLED: 政令 content; what 政令 prescribes; substantive application of the preceding 前各項 provisions in this supplementary provision; whether any concrete matter is actually cabinetDesignated (caller input); 附則 transitional content outside this single paragraph; legal consequences; content & legal correctness NOT MODELLED. No numeric claim; no `省令`; no `命令`; no `判例`/`通達` layer claimed; NOT mixed with historical versions.
- No cross-law constant; no legal dependency (queue `deps=[]`); only `import JapanTaxLaw.TaxFinance` (module, once; no constant referenced); no hidden axiom.
- Verify no foreign-tax-law claim in my artifacts: scan my output for any other tax-law name -> absent; my unit is 酒税法 `328AC0000000006`; NOT any other tax law; no cross-law claim. (A read-only comment defect in a different file is recorded as finding F1, not in my artifacts.)
- LEGAL_REVIEW_PENDING. **No completion claim.** Kernel proof + transcription fidelity + source correspondence != legal correctness; independent human legal review required (`LEGAL_REVIEW` obligation; `completion_claim=false`; `LEGAL_REVIEW_PENDING`); NOT FULLY_VERIFIED claim by me.

## Referenced artifacts (exact case)

- `JapanTaxLaw/AlcoholTaxArt39ApplicationMattersDelegation.lean`, `JapanTaxLaw/AlcoholTaxArt39ApplicationMattersDelegationSpec.lean`, `JapanTaxLaw/AlcoholTaxArt39ApplicationMattersDelegationTests.lean`, `JapanTaxLaw.lean`, `JapanTaxLaw/TaxFinance.lean`, `docs/UNIT_AlcoholTaxArt39ApplicationMattersDelegation.md`, `docs/ADVERSARIAL_AlcoholTaxArt39ApplicationMattersDelegation.md`, `scripts/ci/transcription_audit.py`, `scripts/ci/check_no_sorry.py`, `scripts/ci/verify_merged_artifacts.py`, `data/INVENTORY.json`, `data/verification_evidence.json`, `data/MERGED_ARTIFACT_MANIFEST.json`, `build/task_queue.json`, `data/raw/328AC0000000006_20260525_506AC0000000052.law.json`.
- unit doc `docs/UNIT_AlcoholTaxArt39ApplicationMattersDelegation.md` references `docs/ADVERSARIAL_AlcoholTaxArt39ApplicationMattersDelegation.md` (exact mixed-case filename).
- this adversarial doc `docs/ADVERSARIAL_AlcoholTaxArt39ApplicationMattersDelegation.md`; my other unit's review `docs/ADVERSARIAL_AlcoholTaxArt28_2ApplicationMattersDelegation.md`.

## Concrete findings (adversarial; independently verified; OUTSIDE my assigned unit; read-only, nothing modified)

My assigned unit has NO defect. Findings below are pre-existing in the shared read-only tree and do NOT affect my unit's source text, proofs, or checks:

1. F1 (`scripts/ci/transcription_audit.py`, `checks()` comments): the two comment lines immediately preceding my unit checks name a DIFFERENT tax law (not 酒税法) while the law id argument is `328AC0000000006` (酒税法 `Act`). The check NAME is `alcohol tax law ...`, the law id is correct, the needle literal is exact, and the audit PASSes; only the `#` comment mislabels the law. Cannot edit (read-only). Verify no such claim in my artifacts: my doc contains no foreign-law name.

2. F2 (`scripts/ci/transcription_audit.py`): mandated check-8 "names unique" is not globally satisfied: runtime `checks()` yields total==879 but only 846 unique names; 32 names occur twice and 1 occurs 3x (33 extra occurrences; e.g. repeated `...SpecialMeasuresOrderRate75...`, `...SpouseIncomeCeiling950k...`, `...LocalTaxReducedRate2or1...`, `...LocalInhabitantReducedRate3or4...`, `...GasolineTransferPayable...`, `...GiftTaxTenYearResidenceLookback...`). No uniqueness assertion in the script. My two unit names are unique; audit still runs 879/879 PASS. (Read-only.)

3. F3 (`data/verification_evidence.json`, my unit + paired unit `adversarial_review`): value `docs/ADVERSARIAL_...md — ADVERSARIAL_VERDICT_PLACEHOLDER`; the placeholder `ADVERSARIAL_VERDICT_PLACEHOLDER` is not rejected by `normative_core._has_evidence` (only `__NAME__`-form placeholders rejected), so it can count as evidence toward `status=FULLY_VERIFIED`. `completion_claim=false`, `LEGAL_REVIEW_PENDING`, `LEGAL_REVIEW` obligation remain; my real verdict here is NOT MODELLED-aware and makes NO completion claim; evidence JSON is read-only. (Read-only.)

4. F4 (`scripts/ci/check_no_sorry.py`): scans `git ls-files` TRACKED `.lean` only. My 6 modules are untracked in this shared tree, so the repo gate skips them; my independent strip scan finds no `sorry`/`admit`/`axiom`/`Classical.choice`/`simp`, `#print axioms` proves all six axiom-free, and transcription audit passes. `git add` not performed. (Read-only.)

5. F5 (`scripts/ci/transcription_audit.py` docstring vs behavior): docstring says audit "searches ... exact substrings (whitespace-normalised)" on "flattened article/table text"; actual `contains` uses whole-law flattened text for `file`-kind checks and whitespace normalization `_norm` (removes `[\s　]`); no per-article `source_path` resolution inside the audit; my independent tag-walk verifies exact source_path separately. NOT a defect for my unit (my check passes; my independent tag-walk confirms); recorded for accuracy. NOT counted as a finding against my unit. (Read-only.)

6. F6 (workspace): shared tree contains uncommitted DRAFT + new artifacts; my review is additive; no existing evidence JSON, Lean module, audit script, umbrella, or doc other than this one was modified. NOT my defect; recorded for handoff. (Read-only.)
