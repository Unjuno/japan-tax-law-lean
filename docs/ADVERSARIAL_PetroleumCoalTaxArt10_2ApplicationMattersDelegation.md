# Independent adversarial review - 石油石炭税法 art.10の2(6) DELEGATION

Unit: `NORM|3fbceb7f17a0a84ee4f7266d32d523b8b573e0a6e94b732eb188db2ef8efe130`

## VERDICT

**NO FINDINGS for this assigned unit.** All mandated checks 1-15 independently re-verified against authoritative raw source; model is transcription-faithful and kernel-checked; proofs axiom-free. No invented content. NOT MODELLED + LEGAL_REVIEW_PENDING; **no completion claim**. Concrete findings below are OUTSIDE this assigned unit.

## Verbatim source text (copied programmatically from build/task_queue.json by normative_id; not hand-typed; no near-miss)

「前各項に定めるもののほか、第一項又は第二項の規定の適用に関し必要な事項は、政令で定める。」

- needle length (Unicode scalar values): 44
- needle codepoints (U+XXXX, order preserved): `U+524D U+5404 U+9805 U+306B U+5B9A U+3081 U+308B U+3082 U+306E U+306E U+307B U+304B U+3001 U+7B2C U+4E00 U+9805 U+53C8 U+306F U+7B2C U+4E8C U+9805 U+306E U+898F U+5B9A U+306E U+9069 U+7528 U+306B U+95A2 U+3057 U+5FC5 U+8981 U+306A U+4E8B U+9805 U+306F U+3001 U+653F U+4EE4 U+3067 U+5B9A U+3081 U+308B U+3002`
- needle ends with U+3002; no leading/trailing whitespace; no half-width katakana; no variation selector; no CJK-compatibility variant; no normalization applied.
- prescribing authority: ends with 政令で定める (政令 = cabinet order; NOT 省令, NOT 命令).
- occurrences in pinned raw law: exactly 1 (raw UTF-8 file text; raw UTF-8 bytes; flattened text; whitespace-normalized text; whole-law scan).

## Source identity / pin (independently re-checked)

- law id `353AC0000000025`; official title 石油石炭税法; law type `Act`; INVENTORY `data/INVENTORY.json` (327 laws); identity = 石油石炭税法 / 353AC0000000025 / Act.
- raw snapshot `data/raw/353AC0000000025_20260525_506AC0000000052.law.json` (206133 bytes); SHA-256 recomputed independently `b72f9fc1fde5b54cdb4862074330e7f2be99858780717f589e4932d1d115b625` (matches pin; INVENTORY stores uppercase).
- revision `353AC0000000025_20260525_506AC0000000052`; enforcement 2026-05-25; law number raw `law_info.law_num`.
- exact source_path (byte-exact; present in impl + unit doc + this doc): `LawBody[2]/MainProvision/MainProvision[2]/Article:10_2/Article#10_2/Paragraph#6/ParagraphSentence/Sentence#1`
- independent tag walk reaches exactly one node at that path; tag `Sentence`; parent `ParagraphSentence`; `Paragraph#6`; `Article#10_2`; `MainProvision`; `LawBody`; text == needle; standalone leaf.

## Queue facts (build/task_queue.json read-only)

- kind `DELEGATION`; norm_type `DELEGATION`; kinds `["DELEGATION"]`; provision `MAIN`; scope `FULL_ARTICLE`; ordinal 0
- unhandled_conditions `[]`; dependencies `[]`; blockers `[]`
- normative id occurs exactly once; all 396854 ids globally unique; coverage exact=true, length match, unique_ids=true, status=COVERED; article-level `coverage.unresolved` counts OTHER units in article, not this unit.
- legal_review `LEGAL_REVIEW_PENDING`; completion_claim `false`; machine-derived `status` is not a legal-completion claim.

## Lean model review (axiom-free; independently re-verified)

- `JapanTaxLaw/PetroleumCoalTaxArt10_2ApplicationMattersDelegation.lean`: `inScope (cabinetDesignated : Bool) : Bool := cabinetDesignated`; trivial Bool gate; no number/unit; import `JapanTaxLaw.TaxFinance` once; no `JapanTaxLaw.TaxFinance.*` constant referenced; no `JapanTaxLaw.X` cross-law constant; no other law constant; queue dependency `deps=[]`.
- boundary theorems (2): `JapanTaxLaw.PetroleumCoalTaxArt10_2ApplicationMattersDelegation.designated_in_scope : inScope true = true := rfl`; `JapanTaxLaw.PetroleumCoalTaxArt10_2ApplicationMattersDelegation.undesignated_out_of_scope : inScope false = false := rfl`.
- independent spec `PetroleumCoalTaxArt10_2ApplicationMattersDelegationSpec.lean`: `SpecInScope (b : Bool) : Prop := b = true`; representationally distinct `Bool -> Prop`; NOT alias of `inScope`; NOT defined from `inScope`; `spec_agreement (b : Bool) : inScope b = true <-> SpecInScope b := by cases b <;> rfl`.
- `spec_agreement` reduces to `b = true <-> b = true`, reflexivity after case split; holds for `true`/`false`; independent spec distinct, proved by cases. 3 axiom-free theorems.
- `PetroleumCoalTaxArt10_2ApplicationMattersDelegationTests.lean`: 4 kernel-checked `example`s; needle verbatim in `「」` comment; no proof content.
- needle verbatim (exact match, count=1) in impl + impl `「」` + Tests `「」` + unit doc `「」` + this doc `「」`; no near-miss; exact codepoints preserved.
- no `sorry`/`admit`/`axiom`/`Classical.choice`/`sorryAx`/`native_decide`/`omega`/`aesop`; no `simp` in proof bodies; bodies only `rfl` / `cases b <;> rfl`; `check_no_sorry.py` passes; independent strip scan passes.
- imports once each; umbrella `JapanTaxLaw.lean` imports each of 6 modules once (new modules untracked in shared tree; `git ls-files`-based gates need `git add`, not done).

## Transcription audit (read-only run)

- `transcription audit: 876/876 checks passed`; total==876; whole-law `file` locator; my unit literal==needle; `\uXXXX` source decodes to exact CJK; my check name unique; PASS.
- `check_no_sorry.py` -> no forbidden placeholder proofs found in tracked Lean sources.
- full `lake build` (`set PATH=C:\Users\user\.elan\bin;%PATH% && lake build`) -> Build completed successfully; unrelated pre-existing warnings elsewhere; none for this unit.
- `#print axioms` (ALL SIX): `set PATH=C:\Users\user\.elan\bin;%PATH% && lake env lean <probe>.lean`; probe in PARENT `D:\CodexData\Temp\opencode`; `import JapanTaxLaw`; `lake env` from repo root; every theorem `does not depend on any axioms`.

## Fidelity / scope / legal status

- No invented content; only `inScope` identity + `true/false`; English comments descriptive; no numbers/amounts/rates/dates in formal model; quote byte-verbatim.
- NOT MODELLED: 政令 content; what 政令 prescribes; the necessary-matters set; substantive application of paragraphs 1-2 / `前各項`; legal consequences; whether any concrete matter is actually `cabinetDesignated` (caller input); content & legal correctness NOT MODELLED.
- No cross-law constant; no legal dependency (queue `deps=[]`); only `import JapanTaxLaw.TaxFinance` (module, once; no constant referenced); no hidden axiom; no numeric content.
- LEGAL_REVIEW_PENDING. No completion claim. Kernel proof + source correspondence != legal correctness; independent human legal review required.

## Referenced artifacts (exact case)

- `JapanTaxLaw/PetroleumCoalTaxArt10_2ApplicationMattersDelegation.lean`, `JapanTaxLaw/PetroleumCoalTaxArt10_2ApplicationMattersDelegationSpec.lean`, `JapanTaxLaw/PetroleumCoalTaxArt10_2ApplicationMattersDelegationTests.lean`, `JapanTaxLaw.lean`, `docs/UNIT_PetroleumCoalTaxArt10_2ApplicationMattersDelegation.md`, `docs/ADVERSARIAL_PetroleumCoalTaxArt10_2ApplicationMattersDelegation.md`.
- unit doc `docs/UNIT_PetroleumCoalTaxArt10_2ApplicationMattersDelegation.md` references `docs/ADVERSARIAL_PetroleumCoalTaxArt10_2ApplicationMattersDelegation.md` (exact mixed-case filename).

## Concrete findings (adversarial; independently verified)

My assigned unit has NO defect. The following are concrete defects OUTSIDE my assigned unit; nothing was modified (read-only shared tree); reporting only.

1. `scripts/ci/transcription_audit.py` `checks()` returns total==876 and runs 876/876 PASS, but check NAMES are NOT unique: 32 names occur twice and 1 occurs 3x (33 extra occurrences); examples `SpecialMeasuresOrderRate75...`, `SpouseIncomeCeiling950k...`, `LocalTaxReducedRate2or1...`, `GiftTaxTenYearResidenceLookback...`, `LocalInhabitantReducedRate3or4...`, `GasolineTransferPayable...`. No uniqueness assertion; contradicts mandated check-8 "names unique". My assigned unit check name is unique. (Read-only finding.)

2. `data/verification_evidence.json` for BOTH my units sets `adversarial_review` to `docs/ADVERSARIAL_...md - ADVERSARIAL_VERDICT_PLACEHOLDER`. `normative_core._has_evidence` rejects only `__NAME__`-form placeholders, NOT `ADVERSARIAL_VERDICT_PLACEHOLDER`, so it counts as evidence toward `status=FULLY_VERIFIED`. `completion_claim=false`, `LEGAL_REVIEW_PENDING` remain; my review is the real verdict but evidence JSON is read-only; check-15 holds. (Read-only finding.)

3. `scripts/ci/check_no_sorry.py` scans `git ls-files` TRACKED `.lean` only. My 6 unit modules are UNTRACKED in this shared tree, so the gate skips them; my independent strip scan finds no `sorry`/`admit`/`axiom`/`Classical.choice`/`simp`, and `#print axioms` proves all six axiom-free. `generate_axiom_probe.py` likewise scans tracked+reachable; my independent probe confirms. (Read-only finding; `git add` not performed.)

4. queue `scope=FULL_ARTICLE` for my unit while article-level `coverage.unresolved` is nonzero (6 for art.10_2, 9 for art.15). MY unit `unhandled_conditions=[]` (check-5 satisfied); `FULL_ARTICLE` keys off article `coverage.status=COVERED` + empty unit `unhandled_conditions`, not article-wide `unresolved`. Concrete but not a defect for my unit. (Read-only finding.)
