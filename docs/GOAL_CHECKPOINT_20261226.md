# Goal checkpoint — 2026-12-26

## Scope and current status

The standing goal is a systematic audit, model, and repair of Japanese tax-law coverage across the repository. Completion requires exact authoritative source-unit verification, technical checks, and required human legal review for every in-scope unit. The goal is **not complete**.

This execution resumed in a fresh workspace from upstream `main` at `e13a89c3b9a076ac0582cfb770f38ab001f565b8` and created local branch `codex/goal-resume-20261224`. No push, PR, merge, or force-push was performed.

Latest task-queue counts after regeneration and invariant check:

| Status | Units |
| --- | ---: |
| Total | 396,854 |
| FULLY_VERIFIED | 1,432 |
| PROVED_SCOPE | 1 |
| PARTIAL | 0 |
| NOT_STARTED | 395,419 |
| BLOCKED | 2 |

The repository's current evidence generator separately reports 1,337 attested units out of a 1,433-unit evidence ledger total (the task queue independently reports 1,432 FULLY_VERIFIED units). Do not conflate the task-queue statuses, attestation count, or human review with nationwide legal validation.

## Bounded unit handled

Unit: Automotive Gasoline Tax Enforcement Order art. 11(4)(3), `NORM|90a3e01acffef939617d08dce0f21a29d5c57eefb03f4ad37b275d17e3b3c42e`.

- Law ID: `332CO0000000057`; pinned revision: `332CO0000000057_20250401_507CO0000000006`.
- Raw source SHA-256: `ff4e72f733da35adde7e9000c9adbe50f1b6cd269cda90c407e7663f92d4802e`.
- Exact source path: `LawBody[2]/MainProvision/MainProvision[21]/Article:11/Article#11/Paragraph#4/Item#3/ItemSentence/Sentence#1`.
- Exact text: `第一号の数量から前号の数量を控除した数量`.
- Model covers only item 1 quantity minus item 2 quantity as Nat, with the bound that the result does not exceed the original quantity. It does not model the 1.35% calculation, event evidence, approval, refund eligibility, or tax amount clauses.
- Added `JapanTaxLaw/GasolineReturnNetQuantity.lean`, its spec and tests, exact-source audit, audit unittest, and `docs/UNIT_GASOLINE_RETURN_NET_QUANTITY.md`. Registered the source literal and both Python gates.
- Exact-unit source audit: 10/10 checks passed. Source-audit unittest: 1/1 passed.
- It was initially NOT_STARTED because there was no source evidence record. A local build attestation and exact evidence record were added on 2026-12-26; after queue regeneration, the unit is PROVED_SCOPE. The decomposition still retains the source sentence as an unresolved condition, and independent adversarial/human legal review is pending. Do not claim it fully verified.

## Technical verification

- Full `python scripts/ci/run_python_gates.py`: all 61 present gates passed; 0 skipped.
- `python scripts/ci/task_queue.py --check-invariants`: passed; 396,854 units and the updated counts above.
- `python scripts/ci/claims.py check`: passed; 5 claims, 0 errors, 0 expired active claims.
- `git diff --check`: passed.
- Python compilation of changed audit scripts: passed.
- Installed elan locally and installed Lean `v4.35.0` from the official release after the earlier installer endpoint failure.
- Targeted Lake build of the three gasoline modules plus the related National Tax General Act art. 66 modules succeeded (11 jobs).
- Full `lake build` succeeded (3,397 jobs), including the new gasoline modules and all current `JapanTaxLaw` imports. Existing linter warnings were emitted; no build errors.
- The full gate run regenerated numerous derived ledgers and artifacts. Preserve and inspect these changes before committing; they include broad generated diffs, not just the bounded unit. No commit was made.

## Resume procedure

1. Preserve the current local branch and inspect all generated diffs; do not discard user work.
2. Obtain an available Lean `v4.35.0` toolchain and compile/test the new module and umbrella import.
3. Establish the required pinned-source evidence record and independent legal review for the bounded unit before changing its queue status.
4. Continue the queue in bounded exact-source units, with durable checkpoints and no full-completion claim until all 396,854 units meet the stated criteria.
5. Recompute task-queue totals and report verified and remaining counts at each checkpoint.

## Continuation update

The Lean toolchain blocker is resolved and the full current Lean target builds. A local build record is in `docs/LOCAL_BUILD_ATTESTATION_20261226.md`. The gasoline unit's source record and verification references were added to `data/verification_evidence.json`. Queue regeneration moved exactly one unit from NOT_STARTED to PROVED_SCOPE: NOT_STARTED=395,420, PROVED_SCOPE=1, FULLY_VERIFIED=1,431, PARTIAL=0, BLOCKED=2. The sentence remains flagged unresolved by decomposition, and adversarial/human legal review remain pending. The earlier full Python-gate result was 61 passed, 0 skipped; after the evidence addition, the exact source audit, its unittest, and evidence-reference audit passed.

The existing 納税貯蓄組合法 art.14 unit was also traced. Two Lean modules represented the same normative ID. The evidence ledger already pointed to `TaxSavingsPenaltyCap`, whose separate `100_000` spec literal and module-specific review satisfy the evidence checks; `normative_core.derive_status` returns FULLY_VERIFIED for this unit. The `TaxSavingsPenaltyCeilingSpec` duplicate had reused the implementation's threshold constant, so its claimed independence was inaccurate. That duplicate spec now has its own `specPenaltyCeilingYen := 100_000`. `data/MODEL_DISAMBIGUATION.json` names `TaxSavingsPenaltyCap` as the single canonical evidence source, with a regression test.

Verification for that correction: targeted build of the ceiling module/spec/tests succeeded (5 jobs); the new canonical-selection unittest passed; `generate_verification_evidence.py` completed and confirmed the evidence still names `TaxSavingsPenaltyCap`; `git diff --check` passed. The claim for the duplicate ceiling representation was released after the correction. Human legal review for the normative unit remains pending.


## Latest continuation and verification result

- Added a safe parser for direct numeric-product spec literals in `generate_verification_evidence.py`, so kanji place-value expressions in National Tax General Act art. 66(3) contribute their exact 500,000 and 3,000,000 thresholds to boundary evidence. Regression coverage passed. The evidence generator now records 1,337 attested units, and the task queue reports 1,432 FULLY_VERIFIED, 1 PROVED_SCOPE, 395,419 NOT_STARTED, 2 BLOCKED (396,854 total). Art. 66(3) is technically FULLY_VERIFIED under the repository's evidence rules; human legal review remains separate and pending.
- The full Python gate run completed: 61 ran, 0 skipped, 55 passed, 6 failed. Failures were the directive-axis ledger regeneration, coordinator state, merged-artifact guard, merged-artifact tests, source-layer tests, and source-layer registry. The merged spec file was restored while this run was in progress, so its guard observed an intermediate hash. After restoration, `verify_merged_artifacts.py` and its 3 tests pass. The directive-axis and source-layer regeneration checks and source-layer tests pass in the current state. Coordinator state still reports a stage-only drift after the queue changed; keep this as an open technical check. Do not report the full Python gate suite as passing.
- The transcription audit completed 964/964 registered checks, with 22 candidate findings and 0 verified anomalies. The audit explicitly lists uncovered model areas; this is not proof of complete law coverage or legal correctness.
- `scripts/ci/claims.py check` passes (7 claims; 0 errors; 0 expired active claims). The previous checkpoint's claim count of 5 is stale.
- Full task completion remains unachieved: 395,419 units are NOT_STARTED, 1 is PROVED_SCOPE, and legal review remains pending for technically verified units. Continue bounded exact-source units and preserve the generated ledger changes.

## Final verification rerun after gate repairs

- The second complete `python scripts/ci/run_python_gates.py` run finished with exit code 0: **61 passed, 0 failed, 0 skipped**. Its machine result is `build/gate_results.json`.
- The coordinator gate initially drifted because its committed snapshot included the active-claim count while deterministic `--check` deliberately had no claim input. `scripts/ci/coordinator.py` now excludes only this runtime count during comparison. Unit tests and the full coordinator gate passed.
- The merged-artifact guard observed an intermediate protected-file hash during the previous run. The file matches its protected hash now; the merged-artifact guard and tests pass in the full rerun.
- The task queue remains **396,854 units**: FULLY_VERIFIED 1,432; PROVED_SCOPE 1; NOT_STARTED 395,419; PARTIAL 0; BLOCKED 2. Evidence generation reports 1,337 attested units in its audit and 1,433 total evidence-ledger units. These denominators are distinct.
- Claims validation passes: 7 claims, 0 errors, 0 expired active claims. `git diff --check` passes.
- This verifies that the registered repository gates pass. It does not verify every Japanese tax-law provision: 395,419 units are not started, and required human legal review remains pending for technically verified units. Continue the goal in bounded source-backed units; do not call national coverage complete.

## Source numeral false-positive correction

A further adversarial check found that excluding only numerals embedded in larger numeral strings was insufficient: standalone figures inside statutory citations and era dates could still be mistaken for a clause's substantive value. The source matcher now removes citation tokens (for example, `第十条`) and era-date tokens before matching whole numeral values. Regression tests cover citation-only rejection, an actual remaining monetary amount, and the half-ton clause whose `六` had previously been borrowed from a cited Road Vehicle Act article.

After regenerating from the stricter matcher, 431 prior auto-generated evidence entries without an exact substantive source numeral were removed. This corrects evidence provenance and reduces the current ledger from 1,433 to 1,002 units; it must not be described as lost legal coverage because those earlier records did not have valid source matches. The generator now reports 906 attested units. Evidence references resolve 4,912/4,912; the merged-artifact guard passes (3,288 protected artifacts); claims check passes (8 claims, 0 errors, 0 expired).

Current full queue after `python scripts/ci/task_queue.py --check-invariants`: 396,854 total; FULLY_VERIFIED=1,001; PROVED_SCOPE=1; NOT_STARTED=395,850; PARTIAL=0; BLOCKED=2. The count differs from the evidence ledger and generator attestation by design; none certifies human legal review. The registered focused regression suite passed (15 tests, 0 failures). A fresh full Python gate run is pending.

## Fresh full-gate run and next unit

The fresh full Python-gate run after the stricter source matcher completed 61 gates with 0 skips and 4 initial failures. The failures were only deterministic snapshot timing/drift: directive-axis generation, coordinator state, and source-layer test/registry state were based on the queue before the stricter evidence regeneration. Regenerated directive axes, source layers, and coordinator state against the current 396,854-unit queue; the directive-axis check, coordinator check, source-layer registry check, and all 8 source-layer tests now pass. The complete 61-gate suite was not rerun after these synchronized snapshots, so do not report the full suite as green.

BoronContentInterval's targeted Lean build passed (`lake build JapanTaxLaw.BoronContentIntervalTests`, 5 jobs). Its verification claim was released after the pin, tests, evidence regeneration, audits, and build. Its human legal review remains pending.

The next selector unit is `NORM|fe2d863b549f87eb767896cdecbc67afc5002c4320b6ec8838c6c9b94b25c16b`, 石油ガス税法施行令 art.12(3)(2), current revision `341CO0000000005_20250401_507CO0000000006`, source path `LawBody[2]/MainProvision/MainProvision[12]/Article:12/Article#12/Paragraph#3/Item#2/ItemSentence/Column#2/Sentence#1`. It represents the uncollected-sales share multiplied by uncollected taxable-gas weight, then the applicable rate. This is distinct from existing `PetroleumGasRefundAmount` art.12(3)(1); do not attribute the item 1 module to item 2. An active FORMALIZE claim is held by codex-root. Exact source snapshot SHA-256 is `54954b7dba3ddb778c336665b32b92ae59384386cc9ce22b6e3c756290b33fc3`. No implementation is claimed yet.

## PetroleumGasPartialRefund art.12(3)(2) bounded unit

The next selector task was completed as a computable slice: `NORM|fe2d863b549f87eb767896cdecbc67afc5002c4320b6ec8838c6c9b94b25c16b`, 石油ガス税法施行令 art.12(3)(2), revision `341CO0000000005_20250401_507CO0000000006`. The raw JSON was opened directly, and the exact `Column#2/Sentence#1` was confirmed. Its raw SHA-256 is `54954b7dba3ddb778c336665b32b92ae59384386cc9ce22b6e3c756290b33fc3`. A hash typo in the initial pin was caught by the exact-source audit and corrected before evidence was accepted.

Added `PetroleumGasPartialRefund` implementation/spec/tests, a durable source pin, a 9-check exact-unit source audit and its Python test, a unit document, an adversarial H/T/D/C/U record, transcription-audit registration, and full-gate registration. The implementation stores the exact rational yen amount as numerator/denominator, so no rounding rule is invented. It keeps the total sale price, relevant gas weight, applicable rate, and legal eligibility facts caller-established. The unit is distinct from art.12(3)(1)'s existing `PetroleumGasRefundAmount`.

Verification: targeted Lean build passed (5 Lake jobs); source audit 9/9 and its unittest 1/1 passed; transcription audit passed 965/965; evidence references resolved 4,916/4,916; claim check passed (9 claims, 0 errors, 0 expired); umbrella queue invariants passed 17/17. The durable evidence record advances this unit to PROVED_SCOPE. One source condition remains unresolved, so it is not FULLY_VERIFIED; human legal review remains pending.

Current task queue after invariant regeneration: 396,854 total; FULLY_VERIFIED=1,001; PROVED_SCOPE=2; NOT_STARTED=395,849; PARTIAL=0; BLOCKED=2. Evidence generator attestation remains 906 units; the shared evidence ledger has 1,003 units, including this custom unit record. The complete 61-gate suite has not been rerun since adding this unit, so only the targeted checks above are asserted as passing. The FORMALIZE claim was released with the unit artifacts attached.

## Evidence-generation performance and full gate follow-up

The first post-unit full Python gate run took about 20 minutes and reported 60/63 PASS, 0 SKIP, with three deterministic stale-ledger failures: per-law status, coverage, and L7. Regenerated the status and coverage ledgers and wrote the current L7 ledger; each of the three corresponding checks now passes individually. The full suite has not been rerun after this repair, so the recorded full-suite result remains 60/63, not a green full run.

A measured bottleneck was repeated parsing of the same raw law JSON and rebuilding the same scoped article text once per module. `generate_verification_evidence.py` now caches the inventory source map, parsed raw law snapshots, normalized law text, and scoped article text. The count-only regression test now reads the generated audit payload; the dedicated generator gate still runs the full builder. `scripts.tests.test_evidence_scope_fixes` now passes 17 tests in 0.388 seconds (0.265 seconds inside the full run), versus about 8.5 minutes before. A direct evidence-generator run fell to about 2 minutes 24 seconds from roughly 6–7 minutes, producing 906 generated attestations while preserving the 1,003-entry shared evidence ledger.

`lake build JapanTaxLaw` passed all 3,400 jobs after adding the new import. New exact-unit source audit and its test passed; transcription remained 965/965; task queue invariants remained 17/17. The current queue remains 396,854 total: FULLY_VERIFIED=1,001; PROVED_SCOPE=2; NOT_STARTED=395,849; PARTIAL=0; BLOCKED=2. The art.12(3)(2) unit remains PROVED_SCOPE because one condition is unresolved, and legal review remains pending. The nationwide goal remains active and far from complete.

## EarthquakeSpecialGrantFY8NetAmount art.2 residual clause

Added a distinct FY8 special grant clause for the final residual calculation: schedule item products are summed, previously included FY2011–FY2025 amounts are subtracted, and a negative residual becomes zero. The implementation intentionally takes the two totals as caller-established inputs; it does not model each table row or establish eligibility/history. Added the source pin, exact-unit source audit and unittest, Lean implementation/spec/eight boundary examples, transcription registration, Python gate registration, unit scope doc, adversarial H/T/D/C/U record, and local build record.

Verification: exact-unit audit 8/8; source-audit unittest 1/1; transcription audit passed; targeted Lean build passed (5 jobs); Python files compile. Evidence generator completed with 906 attested units / 1,003 ledger entries, but this new local build is not promoted to CI kernel attestation. Full Python gate suite was not rerun for this unit. Human legal review remains pending; this bounded unit does not satisfy the overall goal completion gate.

## 2026-12-28 verification-gate recovery

The full Python gate rerun completed with 65 ran / 60 passed / 5 failed / 0 skipped. Failure analysis found generated-state drift: task queue regeneration changed committed queue counts, after which the directive-axis ledger and coordinator state were stale; the canonical umbrella import list also needed regeneration; source-layer registry had not been regenerated against the refreshed queue. Rebuilt `JapanTaxLaw.lean` with `generate_umbrella.py`, ran the coordinator once to persist current stage data, regenerated directive axes and source layers, then reran the five affected gates individually. Results: directive-axis ledger deterministic PASS; coordinator state check PASS; queue invariants 17/17 PASS including canonical 3,400 imports; source-layer tests 8/8 PASS; source-layer registry deterministic PASS. The full 65-gate suite has not yet been rerun after this recovery.

Current queue snapshot: 396,854 units; NOT_STARTED=395,848; PARTIAL=1; PROVED_SCOPE=2; FULLY_VERIFIED=1,001; BLOCKED=2. Human legal reviews remain 0. Overall objective remains open.

## 2026-12-28 DiscountBondRefundResidual bounded unit

Selected the coordinator's next NOT_STARTED unit: `NORM|2da7e4fb2bc943689c28e2f220e798466cdf59910d2731aab504db45eaf69a68`, 外国居住者等所得相互免除法施行令 art.17(1)(1). Pinned the exact current enforced source unit and modeled `(withholdingTax * ownershipNumerator * 10 - redemptionGain * ownershipNumerator)/(ownershipDenominator * 10)` as a signed exact rational numerator/denominator. Article 17(6)'s separately incorporated rounding/adjustment rules are not guessed or included; the source norm remains UNRESOLVED and human legal review is pending.

Verification: exact source audit 9/9; source-audit unittest 1/1; transcription audit 967/967; targeted Lean build 5/5 jobs; evidence references 4,924/4,924 resolved; queue invariants 17/17; coordinator and source-layer deterministic gates pass. Queue after regeneration: 396,854 units; NOT_STARTED=395,847; PARTIAL=2; PROVED_SCOPE=2; FULLY_VERIFIED=1,001; BLOCKED=2. This unit's claim was released with the artifacts. The 65-gate suite passed before this new unit was added; it has not been rerun after this unit's changes. Overall goal remains open.

## 2026-12-28 TouristTaxTaxablePassengers exact-unit evidence mapping

Selected `NORM|34bd66166b34b6d6ba97e710713076e6b7243403e825e0b225aea557350ea37d`, 国際観光旅客税法施行規則 art.3(2)ホ. The repository already had the corresponding arithmetic module/spec/tests, so this work added a dedicated exact queue-unit pin, source audit + unittest, transcription registration, and a canonical-module mapping rather than duplicating the computation. The mapping audit confirmed the current enforced revision, exact span/path, existing model/spec/tests, and the legal-review boundary.

Verification: source audit 8/8; source-audit unittest 1/1; transcription audit 968/968; existing TouristTaxTaxablePassengers Lean test module rebuilt successfully (5 jobs); evidence references 4,928/4,928; queue invariants 17/17; coordinator deterministic PASS; source-layer registry PASS. Queue: 396,854 units; NOT_STARTED=395,846; PARTIAL=3; PROVED_SCOPE=2; FULLY_VERIFIED=1,001; BLOCKED=2. This unit's claim was released. The full Python gate suite has not been rerun after this addition; the last full run (65/65) predates it. Overall goal remains open.

## 2026-12-28 WeldedJointDocumentSubmission

Added exact source pin and a logical compliance slice for antidumping duty order art.3(3), `NORM|11e022c2618e1d4b13096ce2868694db3056fd99b0dfdfda59ba45f9a561d9d0`. The model requires, for caller-established covered imports, the producer-created production certificate, all other rate-application documents, and submission to the customs chief. Product/origin/processing eligibility and which supplemental documents are required remain caller-established. Human legal review remains pending.

Verification: targeted Lean build 5/5 jobs; exact source audit 8/8; unittest 1/1; transcription audit 969/969; queue invariants 17/17; coordinator/source-layer deterministic checks pass; evidence references 4,932/4,932 resolved. Claim released. Queue after this unit: 396,854; NOT_STARTED=395,845; PARTIAL=4; PROVED_SCOPE=2; FULLY_VERIFIED=1,001; BLOCKED=2.

The post-change full Python run executed 71 gates: 67 passed, 4 generation-drift gates failed (law status, directive axes, coverage, L7). Regenerating in dependency order made all four individual gates pass. The full 71-gate suite was not rerun after this correction. Overall goal remains open.

## 2026-12-29 full-gate and claim reconciliation

After the exact-unit additions through WeldedJointDocumentSubmission, the full Python gate suite completed 71/71 PASS, 0 FAIL, 0 SKIP. The deterministic ledger drift seen in the preceding run was corrected by regenerating law status, directive axes, coverage, and L7 in dependency order; the subsequent full run was green. Coordinator state matches; queue invariants are 17/17; evidence references are 4,932/4,932; all 1,001 FULLY_VERIFIED units re-derive from 11 evidence axes with zero unbacked units.

The expired UnfiledReturnSurtaxArt66Para3 claim had all six declared artifacts present and its targeted Lean test module built successfully; the codex-root claim was released. Claim ledger now has 0 expired active claims and 0 schema errors. Current overall queue remains 396,854 units: NOT_STARTED=395,845; PARTIAL=4; PROVED_SCOPE=2; FULLY_VERIFIED=1,001; BLOCKED=2. Human legal review remains an independent pending axis; overall objective remains open.

## 2026-12-29 FifthWheelGrossWeight exact queue unit

Selected `NORM|e793442266061792ae29f7d03fc7f6faf2411db2a225e54af596fd94ca5d2c95` from 自動車重量税法施行令 art.5(1). Its exact queued span is 「引自動車にあつてはその自動車検査証に記録される車両総重量から第五輪荷重を控除し」 at `LawBody[2]/MainProvision/MainProvision[4]/Article:5/Article#5/Paragraph#1/ParagraphSentence/Sentence#1`, revision `346CO0000000275_20230101_504CO0000000195`, raw SHA-256 `6524c51f4b415cae58173ba03786579f38754245b8abcaa38c754c7b395e1c26`.

Corrected the existing FifthWheelGrossWeight and HeaviestRecordedWeight module/unit labels from 登録免許税法施行規則 to 自動車重量税法施行令. Added the exact subunit transcription pin, 8-check source audit and unittest, transcription-audit registration, required-gate registrations, and a durable exact-unit evidence record. The existing arithmetic model covers the queued deduction phrase plus the immediately following towing-weight addition; it does not claim the paragraph's vehicle eligibility conditions or definitions.

Verification: targeted Lean build for `FifthWheelGrossWeightTests` and `HeaviestRecordedWeightTests` passed (8 jobs); exact-unit source audit 8/8 and unittest 1/1 passed; full repository transcription audit exited 0; law-status and coverage ledger checks passed; queue invariants 17/17; evidence references resolve 4,936/4,936; claims check has 0 errors and 0 expired active claims. Durable queue now records this unit as PROVED_SCOPE. Current queue: 396,854 units; NOT_STARTED=395,844; PARTIAL=4; PROVED_SCOPE=3; FULLY_VERIFIED=1,001; BLOCKED=2. Human legal review remains pending. The latest full 73-gate run had 2 deterministic generated-ledger failures (law status and coverage); both corresponding regeneration checks now pass individually, but the full suite has not been rerun after this unit and its evidence-ledger update. Do not report the whole repository as complete.

## 2026-12-29 full gate confirmation after FifthWheel evidence

Reran the full Python gate runner after the FifthWheel exact-unit evidence and generated ledgers were synchronized. Result: **73 ran, 73 PASS, 0 FAIL, 0 SKIP**, including both required FifthWheel source-audit gates. `build/gate_results.json` confirms no required failures. Evidence references resolve 4,936/4,936; claims check reports 13 claims, 0 schema errors, and 0 expired active claims. Targeted `git diff --check` on this unit's changed implementation, tests, source audit registrations, and evidence record passes.

The queue remains 396,854 units: NOT_STARTED=395,844; PARTIAL=4; PROVED_SCOPE=3; FULLY_VERIFIED=1,001; BLOCKED=2. FifthWheel remains PROVED_SCOPE with LEGAL_REVIEW_PENDING. This full registered-gate pass does not close the nationwide tax-law objective; the remaining backlog and human legal review are still open.

## 2026-12-29 DiscountBondRefundResidual evidence completion

For coordinator unit `NORM|2da7e4fb2bc943689c28e2f220e798466cdf59910d2731aab504db45eaf69a68` (外国居住者等所得相互免除法施行令 art.17(1)(1)), rechecked the local Lean build, exact-unit source audit, and audit unittest: 5 build jobs, 9/9 audit assertions, and 1/1 unittest passed. Added explicit cross-law scope evidence (no external-law dependency claimed for the modeled arithmetic; art.17(6) rounding stays outside scope) and local kernel-build evidence to the durable ledger. Regenerated task queue: status advanced PARTIAL → PROVED_SCOPE. No human legal review is claimed.

After regenerating coordinator and directive/source-layer/coverage/L7 ledgers, deterministic checks passed; queue invariants passed 17/17; coordinator state matched; evidence references 4,936/4,936 resolved; claims had 0 errors and 0 expired active claims. Current queue: 396,854 units; NOT_STARTED=395,844; PARTIAL=3; PROVED_SCOPE=4; FULLY_VERIFIED=1,001; BLOCKED=2. The 73/73 full Python gate run recorded above preceded this final evidence-only status change; targeted gates and regenerated-ledger checks after the change passed, but a further full-suite rerun has not been done. The national objective remains active and incomplete.

## 2026-12-29 post-DiscountBond full gate rerun

After adding the missing cross-law scope and local kernel-build evidence for DiscountBondRefundResidual, reran the complete registered Python gate suite. Final `build/gate_results.json`: **73 PASS, 0 FAIL, 0 SKIP**, with 0 required-gate failures. The FifthWheel and DiscountBond exact-unit source audits/tests both passed in this run. Queue remained 396,854 units: NOT_STARTED=395,844; PARTIAL=3; PROVED_SCOPE=4; FULLY_VERIFIED=1,001; BLOCKED=2. Both bounded units remain `LEGAL_REVIEW_PENDING`; the nationwide Japanese tax-law coverage goal remains open.

## 2026-12-29 HouseholdCorrectionFloor07 exact-unit verification

Selected `NORM|c78b1ab22b7946ae4fcb0b9f3575d0381b3db92a10218bc0d2116d4ca73fc8ce`, 航空機燃料譲与税法施行規則 art.4(8), exact current-enforced sentence. Added a full-sentence raw-source pin, 9-check audit and unittest, transcription-audit registration, required Python gate registrations, exact scope text in the unit doc, and a durable evidence record. Existing implementation/spec handle the two strict conditions and 0.7 replacement in exact 0.1-household integer scaling. Rate tables and input derivation remain outside scope.

Verification: exact audit 9/9; source-audit unittest 1/1; targeted Lean build 5 jobs; repository transcription audit passed. Evidence generation and task queue re-derived the unit as technically FULLY_VERIFIED. Human legal review is still LEGAL_REVIEW_PENDING and is never auto-satisfied.

The first full 75-gate run exposed six stale generated ledgers after this status change. Regenerated Coordinator, Directive axes, source layers, law status, coverage, and L7 in dependency order; each related check/test passed. The repaired full suite then passed **75/75, 0 failures, 0 skips**, including both new required Household gates. Final queue: 396,854 units; NOT_STARTED=395,843; PARTIAL=3; PROVED_SCOPE=4; FULLY_VERIFIED=1,002; BLOCKED=2. Evidence references resolve 4,940/4,940; claims check has 0 errors and 0 expired active claims. Nationwide coverage and human legal review remain open.

## 2026-12-29 TreatyMemberNoticeApplication exact-unit verification

Selected `NORM|0c5bbb344cb4d605c413e96fc5521b0532958d99ae7cc3a70be1e4c45844fb23`, the exact current-enforced sentence at 租税条約認定省令 art.2(4). Added a 444-character source pin, exact queue/source audit (9 checks), unittest, transcription registration, required Python gates, Lean implementation/spec/tests, and H/T/D/C/U scope review. The permission slice requires caller-established covered-member status and receipt of notice from every other member; it preserves applicant matters and notified matters separately. Classification, notice contents, treaty eligibility, and filing duty remain out of scope.

Verification: source audit 9/9; unittest 1/1; targeted Lean build succeeded (5 jobs); full transcription audit passed (971/971); queue invariants 17/17; exact unit derived as `FULLY_VERIFIED`, decomposed `REFERENCE`, no unhandled conditions. The initial 77-gate run had 76 PASS / 1 FAIL because Coverage ledger was stale at its position in the run; standalone regeneration check passed. A full rerun completed **77 PASS / 0 FAIL / 0 SKIP**. Evidence references resolve 4,944/4,944; claims check 13 total, 0 errors, 0 expired active claims. Queue remains 396,854 units: NOT_STARTED=395,842; PARTIAL=3; PROVED_SCOPE=4; FULLY_VERIFIED=1,003; BLOCKED=2. Human legal review remains pending for this and all other units; overall Japan tax-law coverage is not complete.


## 2026-12-28 continuation — 消費税転嫁対策の exact unit

- Normative unit: `NORM|aede3e35dc7ff67cbf5e8a9d57e84f68f7023b360f7edf6265c0f2c08b36cd78` — 消費税法改正法 Art. 7(1)(一)ホ, exact sentence at `LawBody[1]/MainProvision/MainProvision[1]/Article:7/Article#7/Paragraph#1/Item#1/Subitem1#5/Subitem1Sentence/Sentence#1`, enforced revision `424AC0000000068_20250401_506AC0000000046`.
- Added/maintained a bounded structural model for the staged rate increase, non-hindrance objective, business-reality assessment, and six enumerated measures. The model states recorded framework completeness only; it does not assert compliance or legal sufficiency.
- Evidence: exact-unit source audit 10/10; unittest 1/1; Lean target build successful (5 jobs); full Python gate suite 79/79 pass, 0 fail, 0 skip after updating the merged artifact manifest; queue invariants 17/17; transcription audit 971/971; evidence refs 4,948/4,948.
- Nationwide queue after regeneration: 396,854 units — NOT_STARTED 395,841; PARTIAL 3; PROVED_SCOPE 4; FULLY_VERIFIED 1,004; BLOCKED 2. All 1,004 FULLY_VERIFIED entries re-derive from evidence; 0 unbacked.
- The exact unit is technically FULLY_VERIFIED. Required human legal review is still pending, so this is not full legal completion. Remaining nationwide work is 395,850 units outside FULLY_VERIFIED (including 2 BLOCKED); complete coverage and human legal review remain open.


## 2026-12-28 continuation — 外国居住者等・租税条約免除条件の条文片

- Exact unit: `NORM|2c362fdc76cfac6ece5677bdc7ac897e0c1ac58cf8785cd0a3ab21c7cce183bf`, law `428M60000048005`, revision `428M60000048005_20260101_506M60000048004`, Article 3(1) table cell 5.
- Added a source-pinned structural model of the three alternatives in the exact table-cell fragment (no domestic permanent/fixed establishment; not attributable to an establishment; or within a treaty amount limit). Caller-established facts remain inputs. This does not assert treaty interpretation or exemption eligibility.
- Target Lean build passed (5 jobs); exact source audit 9/9; its unittest 1/1; registered transcription audit and article-scope diagnostic both 972/972; raw source SHA-256 verified.
- Full gate run after integration: 81 gates, 78 PASS, 3 FAIL, 0 SKIP. The remaining failures were per-law status ledger, coverage ledger, and L7 ledger regeneration. Regenerated L7 and confirmed all three ledger checks pass afterward; merged artifact guard passes 3319/3319. A clean full-suite rerun remains outstanding.
- Evidence ledger has not yet been advanced for this unit, so queue status is not claimed as FULLY_VERIFIED. Human legal review is pending. Nationwide queue remains 396,854 units; latest pre-evidence regeneration was NOT_STARTED 395,841; PARTIAL 3; PROVED_SCOPE 4; FULLY_VERIFIED 1,004; BLOCKED 2.


### Follow-up validation on 2026-12-29

- Regenerated the stale L7 ledger, then checked law-status, coverage, and L7 ledgers individually: all deterministic checks passed.
- Re-ran the full Python suite after ledger regeneration: **81/81 PASS, 0 FAIL, 0 SKIP**. The exact-unit source audit and source-audit test for ForeignResidentReciprocityTreatyExemptionCondition passed within the suite.
- Claims integrity: 15 claims, 0 errors, 0 expired active claims. Merged artifact guard: 3319 protected artifacts intact.
- This exact unit remains outside FULLY_VERIFIED because no qualifying CI proof attestation is present. Local kernel build passed, but the repository evidence generator requires a matching attested build. Queue remains 396,854 units with FULLY_VERIFIED 1,004 and human legal review pending for this unit.


### 2026-12-29 — ニッケル輸入書類提出義務 exact unit

- `NORM|0dd88ecea6b4e19dd85dd8b605964940759b99003e3f1d6947889914d13d9987`, 508CO0000000224 Article 3(2), current enforced revision `508CO0000000224_20261031_508CO0000000340`.
- Pinned the exact source sentence and modeled the import-intent/covered-goods trigger separately from the producer evidence and other rate-application document categories. Country origin, export, bonded processing, and rate eligibility remain caller-established / outside legal conclusions.
- Lean target build passed (5 jobs); dedicated exact-unit source audit 9/9; dedicated test 1/1; transcription audit registered and article-scope diagnostic 973/973.
- Full Python gates: **83/83 PASS, 0 FAIL, 0 SKIP**. Queue invariants 17/17; source refs 4,948/4,948; claims ledger clean; merged-artifact guard 3,319/3,319.
- Queue remains 396,854 units: NOT_STARTED 395,841; PARTIAL 3; PROVED_SCOPE 4; FULLY_VERIFIED 1,004; BLOCKED 2. This unit is not included in FULLY_VERIFIED because no qualifying CI kernel-proof attestation was present. Human legal review remains pending.


### 2026-12-29 — COVID特例増改築の補助金控除後費用 threshold

- Exact unit `NORM|b1fcb66c364f1c254becd34724574c57df6639895e68f044335021589552d4b0`, 502AC0000000025 art.6-2(9), enforced revision `502AC0000000025_20260401_508AC0000000012`.
- Modeled net cost after subsidy subtraction and strict `> ¥1,000,000`; qualifying work and delegated requirements remain outside the model.
- Lean target build successful (5 jobs); exact-unit source audit 9/9; source-audit test 1/1. Registered transcription audit and article-scope diagnostics 974/974.
- Full Python suite: **85/85 PASS, 0 FAIL, 0 SKIP**. Queue invariants and ledgers passed; merged artifact guard 3319/3319.
- Queue remains 396,854 units: NOT_STARTED 395,841; PARTIAL 3; PROVED_SCOPE 4; FULLY_VERIFIED 1,004; BLOCKED 2. This unit and NickelImportDocumentSubmission are not counted FULLY_VERIFIED because qualifying CI kernel-proof attestations are absent. Human legal review remains pending for both.


### 2026-12-29 — FY5震災復興特別交付税の表セル

- Exact unit `NORM|2290b2cbd01b84f844fb49373c3d12f99f54a714e9332e2cb132f733d7861429`, law `505M60000008043` art.2 table item 49/cell 1, revision `505M60000008043_20240426_506M60000008046`.
- Modeled the residual after subtracting prior included amounts, with negative residual flooring at zero. Survey inputs, row membership, and fiscal amounts remain caller-established.
- Lean build passed (5 jobs), source audit 9/9, test 1/1, registered transcription/art-scope diagnostics 975/975.
- Full run had 87 gates: 84 passed, 3 failed at law-status, coverage, and L7 ledger gates due generated-ledger drift. Those three ledgers were regenerated; queue invariants now pass 17/17; claims and merged-artifact checks pass. A clean full-gate rerun after the ledger repair remains outstanding.
- Queue 396,854: NOT_STARTED 395,841; PARTIAL 3; PROVED_SCOPE 4; FULLY_VERIFIED 1,004; BLOCKED 2. This unit is not included in FULLY_VERIFIED (no qualifying CI proof attestation); legal review is pending.


### 2026-12-29 follow-up — FY5 earthquake grant row 49

- Full suite rerun after canonical umbrella and ledger regeneration: **87/87 PASS, 0 FAIL, 0 SKIP**.
- FY5 row 49 residual unit: Lean build passed (5 jobs), exact source audit 9/9, test 1/1, transcription/article-scope diagnostic 975/975.
- Queue invariants 17/17; claims clean; artifact manifest 3319/3319. Queue remains 396,854 (NOT_STARTED 395,841; PARTIAL 3; PROVED_SCOPE 4; FULLY_VERIFIED 1,004; BLOCKED 2). This unit is not FULLY_VERIFIED without qualifying CI proof attestation; legal review is pending.


### 2026-12-29 follow-up — ニッケル非冷間圧延証明書の交付

- Exact unit `NORM|bb0c259ec1884d94561f27b2d0cc51d623dbc848101908947e115710586377ae`, law `508M60000400060`, article 2(1), revision `508M60000400060_20261031_508M60000400078`.
- Added a scoped certificate-issuance predicate for the application, non-cold-rolling condition, and ministerial recognition. Applicant facts and ministerial assessment remain caller-established; this is not an eligibility determination.
- Target Lean build passed (5 jobs); exact-unit source audit 9/9; source-audit test 1/1; transcription audit registered. Queue invariants passed 17/17.
- Full Python gate suite: **89/89 PASS, 0 FAIL, 0 SKIP**. Full inventory sweep audited 325 of 327 laws; 2 source snapshots remain unresolved. Reference discovery reports 7,053 unresolved names, 4 exact-title unverified candidates, and 91 historical unverified entries.
- Queue remains 396,854 units: NOT_STARTED 395,841; PARTIAL 3; PROVED_SCOPE 4; FULLY_VERIFIED 1,004; BLOCKED 2. This new unit has no qualifying CI proof attestation and no human legal review, so it is not counted FULLY_VERIFIED. Claims integrity passed (19 claims, 0 errors, 0 expired active); merged-artifact guard passed 3,319/3,319.
- Coordinator `--once` completed and generated 12 assignments; next queue prioritization still includes prior units lacking qualifying build evidence. Full Japanese tax-law verification is not complete.


### 2026-12-29 follow-up — 溶融亜鉛めっき鋼帯等の品目定義句

- Exact unit `NORM|1be7d7e200882d1e5b33e396e9177c98d086cf3a5552f4abcb2515d32670cda5`, law `508CO0000000254`, Article 1(1)(1)(ロ), revision `508CO0000000254_20260808_000000000000000`; raw SHA-256 `aed868d547988eef85a4fe851b8e46bb92ea4b237502c20e76a702a1232e72b0`.
- Compared the exact source path against the current inventory revision and normative queue. Confirmed this parent product branch is distinct from the existing `NickelContentThreshold` model, which covers sibling subitem ロ(2).
- Added an independent specification and bounded structural model for the heading alternatives, hot-dip/base-material gates, three-element threshold OR, remaining-elements condition and listed-exception exclusion. Tariff Schedule note 1(f) thresholds, classification facts and exception determinations remain caller-established; no tariff liability or rate conclusion is made.
- Lean target build passed (5 jobs); exact-unit source audit 10/10; source-audit test 1/1; full transcription audit **977/977**.
- Full Python gate suite after regenerating derived ledgers and coordinator state: **91/91 PASS, 0 FAIL, 0 SKIP**. Queue invariants 17/17; claims integrity clean (20 claims, 0 errors, 0 expired active); coordinator check passed; merged artifact guard 3319/3319.
- Queue remains 396,854 units: NOT_STARTED 395,841; PARTIAL 3; PROVED_SCOPE 4; FULLY_VERIFIED 1,004; BLOCKED 2. This unit remains `NOT_STARTED` in the evidence-derived queue because local build/source-audit results are not a qualifying CI kernel-proof attestation. Human legal review is pending. Full Japanese tax-law verification is not complete.


### 2026-12-29 follow-up — 関税定率法9条8項1号の追加関税上限

- Exact unit `NORM|c3f5d22aad5ef36addde222444b779649034e7378ed223b90f1f1ce23e523e8a`, law `143AC0000000054`, article 9(8)(一), current enforced revision `143AC0000000054_20260601_508AC0000000005`; raw SHA-256 `924a01d3014fd93ea50c6588d5a7ed414becef2ca806918081a18a6ef986ae9c`.
- Confirmed it is distinct from existing Article 9(4)(一) `CustomsTariffArt9AdditionalDutyCap`: this unit caps extra duty by taxable value minus estimated domestic wholesale price minus ordinary table duty.
- Added a signed-integer residual cap, an independently stated summed-price inequality, and boundary tests for a ¥30 positive cap, cap+1, zero cap, and negative residual. Shipment/period/quantity triggers, comparable-goods valuation, adjustments, wholesale-price estimates and ordinary tariff amounts remain caller-established; no import eligibility or duty amount is determined.
- Lean target build passed (5 jobs); exact-unit source audit 9/9; source-audit test 1/1; full transcription audit **978/978**.
- Full Python gate suite: **93/93 PASS, 0 FAIL, 0 SKIP**. Queue invariants 17/17; coordinator state check passed; claims integrity clean (21 claims, 0 errors, 0 expired active); merged-artifact guard 3319/3319. Article obligations ledger reports NOT_STARTED=347.
- Queue remains 396,854 units: NOT_STARTED 395,841; PARTIAL 3; PROVED_SCOPE 4; FULLY_VERIFIED 1,004; BLOCKED 2. This new unit remains `NOT_STARTED` because a local Lean build is not a qualifying CI kernel-proof attestation. Human legal review is pending. Full Japanese tax-law verification is not complete.


### 2026-12-29 follow-up — 酒類業組合の残余財産額開示

- Exact unit `NORM|ab14b30d5118739e78715eaf67f3e0efc869fbae7ef42ecbfccb14370e013833`, law `328M50000040011`, revision `328M50000040011_20260901_506M60000040032`, Article 10-3(1)(3), sentence path `LawBody[2]/MainProvision/MainProvision[23]/Article:10_3/Article#10_3/Paragraph#1/Item#3/ItemSentence/Sentence#1`; raw SHA-256 `d93f1c0211998c35e8acbc78620fe736df6b53d3b289ac1ee903a9b8b4543e3b`.
- Added a narrowly scoped disclosure model for an optional paid-tax amount and post-tax residual property. Signed subtraction preserves a negative post-tax value; no floor is invented. Both amounts are caller-supplied, and no legal determination of the underlying amounts is made.
- Lean target build passed (5 jobs); dedicated source audit 9/9; source-audit unittest 1/1; full transcription audit **979/979**.
- Full Python gate suite: **95/95 PASS, 0 FAIL, 0 SKIP**. Queue invariants, coordinator, claims, coverage and L7 checks all passed. Merged artifact guard retained 3,319 protected artifacts. Article obligations ledger now reports NOT_STARTED=348.
- Queue remains 396,854 exact units: NOT_STARTED 395,841; PARTIAL 3; PROVED_SCOPE 4; FULLY_VERIFIED 1,004; BLOCKED 2. This unit remains `NOT_STARTED` because no qualifying CI kernel-proof attestation is present; human legal review remains pending. Nationwide Japanese tax-law verification is not complete.


### 2026-12-29 continuation — 割引債還付残額の独立異議レビュー

- Coordinator selected `NORM|2da7e4fb2bc943689c28e2f220e798466cdf59910d2731aab504db45eaf69a68` for CHALLENGE. Independently re-extracted the pinned law `337CO0000000227`, revision `337CO0000000227_20260401_508CO0000000083`, Article 17(1)(1), column 2. Raw SHA-256 `3c3d7bf35b36affbdf14afd8060063dd4499fb2dceb6507e6a20d99beb1c6c7f` matches the pin and inventory.
- Added H/T/D/C/U challenge record at `docs/adversarial/reviews-discount-bond-refund-residual.md`. Review verdict: no findings for the scoped amount expression. Confirmed `(10*W*n - G*n)/(10*d)` corresponds to prorated withholding minus 10% of prorated redemption gain; signed residual is retained without an invented floor. Column 1's refund trigger and Article 17(6)'s rounding/adjustments remain outside scope; ratio validity remains caller-established. Human legal review remains pending.
- Existing exact-unit source audit passed 9/9 and its unittest 1/1; target Lean build `JapanTaxLaw.DiscountBondRefundResidualTests` passed (5 jobs).
- Full Python gate suite: **95/95 PASS, 0 FAIL, 0 SKIP**. Transcription audit **979/979**; coordinator, claims (22 claims, 0 errors, 0 expired active), coverage and L7 checks passed. Merged artifact guard reported 3,319 protected artifacts intact. Article obligations remain NOT_STARTED=348.
- Nationwide exact-unit queue remains 396,854: NOT_STARTED 395,841; PARTIAL 3; PROVED_SCOPE 4; FULLY_VERIFIED 1,004; BLOCKED 2. Full Japanese tax-law verification remains incomplete.


### 2026-12-29 continuation — 石油ガス税の部分未収還付・分母条件レビュー

- Coordinator selected `NORM|fe2d863b549f87eb767896cdecbc67afc5002c4320b6ec8838c6c9b94b25c16b` for CHALLENGE. Independently re-extracted Article 12(3)(2), columns 1 and 2, from current enforced revision `341CO0000000005_20250401_507CO0000000006`; raw SHA-256 `54954b7dba3ddb778c336665b32b92ae59384386cc9ce22b6e3c756290b33fc3` matches the pin and inventory.
- H/T/D/C/U review at `docs/adversarial/reviews-petroleum-gas-partial-refund.md` found that positivity of total sale price was documented but not connected to the fraction's denominator by a Lean theorem. Added `denominator_positive` under explicit `0 < totalSalePrice`, a boundary example, and clarified the unit document. No positivity claim is made when total sale price is zero. Trigger facts, price/weight/rate, exemptions, dates and rounding remain outside this arithmetic slice / caller-established.
- Target Lean build passed (5 jobs); dedicated exact-source audit 10/10; dedicated unittest 1/1; transcription audit **979/979**.
- Full Python gate suite: **95/95 PASS, 0 FAIL, 0 SKIP**. Coordinator and coverage/L7 gates passed; claims integrity 22 claims, 0 errors, 0 expired active; merged artifact guard retained 3,319 protected artifacts. Article obligations remain NOT_STARTED=348.
- Queue remains 396,854 exact units: NOT_STARTED 395,841; PARTIAL 3; PROVED_SCOPE 4; FULLY_VERIFIED 1,004; BLOCKED 2. This unit remains `PROVED_SCOPE`; no qualifying CI kernel-proof attestation or human legal review was added. Full Japanese tax-law verification remains incomplete.


### 2026-12-29 continuation — 第五輪荷重控除の符号付き算術レビュー

- Coordinator selected `NORM|e793442266061792ae29f7d03fc7f6faf2411db2a225e54af596fd94ca5d2c95` for CHALLENGE. Independently checked law `346CO0000000275`, current enforced revision `346CO0000000275_20230101_504CO0000000195`, Article 5(1), ParagraphSentence/Sentence#1; raw SHA-256 `6524c51f4b415cae58173ba03786579f38754245b8abcaa38c754c7b395e1c26`.
- H/T/D/C/U review at `docs/adversarial/reviews-fifth-wheel-gross-weight.md` found that the prior Nat subtraction silently floored `recorded - fifthWheel` at zero for inconsistent inputs. Replaced the model with signed arithmetic `recorded - fifthWheel + towing`; a counterexample with recorded 10,000, fifth-wheel load 12,000, and towing 1,000 now evaluates to −1,000. Added proof of nonnegativity when the caller establishes `fifthWheel ≤ recorded`. Raw-source spelling and transcription anchor were corrected to match the pinned JSON exactly.
- Lean target build passed (5 jobs); exact-source audit 8/8; source-audit unittest 1/1; full transcription audit **979/979**.
- Full Python gate suite: **95/95 PASS, 0 FAIL, 0 SKIP**. Coordinator and claims passed (22 claims, 0 errors, 0 expired active); merged artifact guard retained 3,319 protected artifacts. Reference audit reports 4,943/4,948 resolved (5 unresolved). Article obligations remain NOT_STARTED=348.
- Queue remains 396,854 exact units: NOT_STARTED 395,841; PARTIAL 3; PROVED_SCOPE 4; FULLY_VERIFIED 1,004; BLOCKED 2. This unit remains `PROVED_SCOPE`; no qualifying CI kernel-proof attestation or human legal review was added. Full Japanese tax-law verification remains incomplete.


### 2026-12-29 follow-up — 更新済みモデル証拠の参照同期

- After the FifthWheelGrossWeight signed-arithmetic repair and the PetroleumGasPartialRefund denominator-precondition theorem, the reference audit exposed five stale implementation/spec/test SHA references across those two units. Updated each digest to the current file bytes and replaced the two legacy adversarial-review pointers with their module-specific H/T/D/C/U records. No CI attestation or legal approval was added.
- Rebuilt the derived task queue; it remains 396,854 units with NOT_STARTED 395,841, PARTIAL 3, PROVED_SCOPE 4, FULLY_VERIFIED 1,004, BLOCKED 2.
- Strict evidence-reference audit now resolves **4,948/4,948, 0 unresolved**. Full Python gates after the evidence sync: **95/95 PASS, 0 FAIL, 0 SKIP**. Coverage, L7, coordinator and claims checks all match (22 claims, 0 errors, 0 expired active).
- The two amended units remain `PROVED_SCOPE` with human legal review pending. Full nationwide verification remains incomplete.


### 2026-12-29 continuation — ゴール進行の停止原因を修正し、全体ゲートを再実行

- 停止原因は法令処理そのものではなく、タスク制御層の進行条件だった。`task_queue.py` が `verification_evidence.json` の軸別証拠をタスクへ運ばず、`coordinator.py --once` も段階判定に `role_for` を使わず状態から CHALLENGE を再発行していた。そのため、同じ3単位が異議レビュー済みでも CHALLENGE に戻り、作業が循環していた。
- 再発防止として、キューに実際の証拠軸マップを保持し、コーディネータが軸の欠落に応じて次の役割を選ぶよう修正。kernel proof は qualifying GitHub Actions run の証明だけで満たす制約を維持し、ローカル Lean 成功をCI証拠へ昇格しない。追加した coordinator 回帰テストは8/8 PASS。
- 日本居住者向け相互主義条約免税条件の正確な単位を証拠台帳へ登録。原文・モデル・仕様・テスト・レビューの参照を同期し、厳格参照監査は **4,952/4,952解決、未解決0**。同単位の出典監査9/9、テスト1/1、対象 Lean build 5 jobs PASS。CI証明と人手の法律レビューがないので完了扱いにはしていない。
- コーディネータは同じ異議レビュー済み単位を CHALLENGE に戻さず、CHALLENGE=0、PROVE=7、FORMALIZE=5、VERIFY=0 を割り当て。残るPROVEはCI kernel-proof軸を待つ。ローカル検証だけでは進めないため、これは意図した証拠条件の表示である。
- 修正後の全Pythonゲート **95/95 PASS、失敗0、skip 0**。strict evidence references、coordinator、claims、coverage、L7 ledger の再確認もすべてPASS。transcription audit は979/979、artifact guard は3319/3319。
- 全法令単位キューは **396,854**（NOT_STARTED 395,840; PARTIAL 4; PROVED_SCOPE 4; FULLY_VERIFIED 1,004; BLOCKED 2）。前回記録より PARTIAL が1増えたのは今回登録した条約免税条件単位。日本税制全体の検証は未完了で、全件の法令レビューと人手法律レビューを終えるまでゴールを継続する。


### 2026-12-30 continuation — COVID住宅改修の補助金控除後100万円判定

- Coordinator が選んだ `NORM|b1fcb66c364f1c254becd34724574c57df6639895e68f044335021589552d4b0` を既存モジュールと同一単位と確認し、重複実装せず既存作業を補強。法 `502AC0000000025`、現行版 `502AC0000000025_20260401_508AC0000000012`、第6条の2第9項、原文位置 `LawBody[1]/MainProvision/MainProvision[6]/Article:6_2/Article#6_2/Paragraph#9/ParagraphSentence/Sentence#1`、SHA-256 `410e0d9715f6ea70fe2a9ca6c986a70abec48a3cbabe625fb54aabaa18efaa23` を照合。
- 既存実装の自然数減算は補助金が費用を上回ると0に飽和する。これは閾値Booleanについては符号付き正味費用判定と同値だが、差額そのものを表すわけではないため、その境界を明記。独立仕様を `Int` の `費用−補助金 > 1,000,000` に変更し、全自然数入力で実装判定と同値の定理を追加。補助金超過の境界例を追加し、対象 Lean build は5 jobs PASS。
- exact-unit source audit **9/9**、その unittest **1/1**、transcription audit **979/979**。証拠参照監査 **4,955/4,955解決、未解決0**。全体Pythonゲート **95/95 PASS、失敗0、skip 0**。coverage、L7、coordinator、claims の確認もPASS。
- 証拠台帳へ位置・分解・原文対応・仕様・実装・範囲・境界・テスト・依存関係の9軸を記録。CI kernel attestation と独立 adversarial review は未取得のため、単位は **PARTIAL**（`no kernel proof`）に留まり、coordinator のPROVE枠に `kernel_proof` と `adversarial_review` が残る。法的レビューも `LEGAL_REVIEW_PENDING`。
- 全単位キューは **396,854**（NOT_STARTED 395,839; PARTIAL 5; PROVED_SCOPE 4; FULLY_VERIFIED 1,004; BLOCKED 2）。日本税制全体は未完了。次は保留中のCI証明を取得できる経路と独立レビュー可能な別単位を調べ、依存待ちの間も他の法令単位の原文監査・形式化を継続する。


### 2026-12-30 continuation — 既存の5候補単位の証拠同期とCI依存の明確化

- Coordinator の対象を原文・規範IDで調査し、次の5単位は新規モデルが不足しているのではなく、既存の厳密な単位別実装・仕様・テスト・監査が永続証拠台帳へ結び付いていないため `NOT_STARTED` に残っていたと確認した。既存作業を重複実装せず、出典・分解・原文対応・仕様・実装・範囲・境界・テスト証拠を記録した。
  - `NORM|b1fcb66c364f1c254becd34724574c57df6639895e68f044335021589552d4b0` — COVID住宅改修の補助金控除後100万円判定（第6条の2第9項）。
  - `NORM|2290b2cbd01b84f844fb49373c3d12f99f54a714e9332e2cb132f733d7861429` — 震災復興特別交付税のFY5表セル残額。
  - `NORM|0dd88ecea6b4e19dd85dd8b605964940759b99003e3f1d6947889914d13d9987` — ニッケル系冷延鋼帯の輸入書類提出条件。
  - `NORM|1be7d7e200882d1e5b33e396e9177c98d086cf3a5552f4abcb2515d32670cda5` — 溶融亜鉛めっき鋼帯の品目定義・例外枝。
  - `NORM|bb0c259ec1884d94561f27b2d0cc51d623dbc848101908947e115710586377ae` — ニッケル系冷延鋼帯の証明書交付条件。
- COVID単位の独立仕様は符号付き整数の正味費用条件へ変更済みで、補助金超過時を含む全入力で既存閾値Booleanとの一致を証明。上記5単位の出典監査は各々PASS（COVID/FY5/他3件は各9または10項目）、個別監査テストもPASS。統合Lake buildは11 jobs PASS。
- 証拠参照 **4,967/4,967解決、未解決0**。全Pythonゲート **95/95 PASS、失敗0、skip 0**。coordinator、claims（22件、エラー0）、coverage、L7 の再確認もPASS。
- 全単位キュー **396,854**（NOT_STARTED 395,835; PARTIAL 9; PROVED_SCOPE 4; FULLY_VERIFIED 1,004; BLOCKED 2）。今回の5単位は各 `PARTIAL`。全件に local build / source audit 等はあるが、GitHub Actions の正確なコミット証明はない。レビュー記録の一部は機械的レビューで、独立レビューとして扱っていない。Coordinator の現行選出は PROVE 12、FORMALIZE 0。これら5単位では kernel proof と独立 adversarial review（または依存する cross-law proof）が未充足であり、CI証明なしに完了へ進めない。
- 法的レビューは引き続き未実施。全日本税法のゴールを継続する。次回は、既存の部分単位をCI証明可能な形で整える方法を調べつつ、別の法源・条項の独立監査も進める。

### 2026-12-30 continuation — CIの依存公理修正と再検証

- 前回のPR CIで `Classical.choice` 依存が検出された2定理を調査。一般形の `omega` が不要な選言なし整数/Nat不等式にも choice を持ち込んでいた。COVID改修費判定の独立仕様を `subsidy + 1_000_000 < cost` にし、Nat減算補題で実装との全入力同値を証明。関税定率法9条8項1号の上限も非負額に対する同値な加算形 `additionalDuty + domesticWholesale + tableDuty ≤ taxableValue` で定義し、差額の負値を許容しない条件を保持。
- `lake build JapanTaxLaw.CovidRenovationNetCostThreshold1MTests JapanTaxLaw.CustomsTariffArt9Para8AdditionalDutyCapTests` 成功。対象2定理の `#print axioms` はどちらも `[propext]` のみで、`Classical.choice` を含まない。関税の出典監査は全9項目 PASS。COVIDの出典監査は9項目 PASS、専用 unittest 1/1 PASS。
- 全Pythonゲートを実行。95ゲート中93 PASS、2 FAIL、skip 0。失敗はCOVID専用出典監査とそのunittestのみで、監査が旧Int仕様を要求していたため。監査を新しい独立Nat不等式に合わせ、当該2ゲートは個別再実行でPASS。残り全ゲートは実行時PASS。フルスイートはこの修正後にまだ再実行しておらず、最新のGitHub Actions CIも未確認。したがって全体ゲートは未達。
- 実行中に再生成された参照監査では 4,966/4,967 解決、1件未解決。キューは396,854単位（NOT_STARTED 395,835; PARTIAL 9; PROVED_SCOPE 4; FULLY_VERIFIED 1,004; BLOCKED 2）。法的レビュー未完了。日本の税法全体の完了は主張しない。
- 次の具体的作業：変更を通常コミットでPR #1245に更新、CIを実行し、失敗があれば修正して再実行する。CI緑を確認してから対象単位のスコープ証跡を生成する。

### 2026-12-30 continuation — choice-free証明のPR CI成功

- PR #1245 commit `c4140a45dfbb5b9457fe7dd9e3600143d448de3a` のGitHub Actions run `52688329762` は **2 jobs success**。Lean build、sorry/admit検査、axiom probe、2回のclean rebuildすべてPASS。意味監査も全ゲートPASS。
- 修正後ローカル全Pythonゲートも **95 PASS / 0 FAIL / 0 SKIP**。COVIDと関税の対象出典監査、回帰テストを含む。証明の公理一覧は両方 `[propext]` のみ。
- 成功runと同一commitの3 Lean blob hashでCOVID改修閾値と関税定率法9条8項1号のscoped CI attestationを生成し、証拠生成監査に登録。関税のpinは拡張子なしmodule名・`article`・`source_text`形式だったため、証拠生成のpin読込がそのmoduleを拾わない欠陥を発見。現存Lean module名でのsuffixなしmapping、article/source_text読込を追加し、回帰テスト18/18 PASS。現行attestationは生成監査上で両moduleのkernel hash一致を確認。
- ただし両単位の独立異議レビューは未実施のため、証拠生成はそれらを追加完了としてカウントしていない。COVIDと関税は手動の部分証拠を維持し、法律レビューも未完了。最新キューは396,854単位（NOT_STARTED 395,835; PARTIAL 9; PROVED_SCOPE 4; FULLY_VERIFIED 1,004; BLOCKED 2）。全税法のゴールは継続。
- 次は証拠生成mapping修正・回帰テスト・scope attestationsをコミットしてPRへ更新し、その新コミットのCIも確認。続いて別のbounded unitの出典・境界・異議レビューを進める。

### 2026-12-30 continuation — 割引債還付差額単位のCI証明を接続

- Coordinatorの次のPROVE単位は `NORM|2da7e4fb2bc943689c28e2f220e798466cdf59910d2731aab504db45eaf69a68`（外国居住者等所得相互免除法施行令17条1項1号の期間対応残額）。pinのraw SHAと列2の座標、式、既存H/T/D/C/Uレビューを再確認した。
- green run `52688329762` と一致する実装・独立仕様・テストのblob hashesからscoped full-run attestationを作り、同単位の `kernel_proof` として保存。Leanの具体テスト9例、原文監査9/9は既存。`normative_core`ではこの単位の分類が `UNRESOLVED` のままなので、追加proof後も状態は `PROVED_SCOPE`。残額式の対象範囲と17条6項の丸め・還付要件を同一範囲に拡張せず、法律レビュー未了も維持する。
- `UNRESOLVED` は意図的に未解決として記録されている。状態を `EFFECT` に変えて既存normative IDを変化させる案は却下し、型の未解決を明示して証明だけを接続した。次の作業は同じ単位の分類・根拠を明示するか、別の bounded unit を処理する。ゴールは継続。

### 2026-12-30 continuation — CI run 52691919353 成功、VERIFYへ移行

- Commit `b4d6478a25fd50bbfd6d2178ee6d00abc61fdd52` のPR CI run `52691919353` は Lean build/axiom/reproducibility と Python意味監査の2ジョブとも success。pin名のsuffixなし・`article`・`source_text` を扱う回帰テストを含む。
- 割引債還付差額moduleの実装/spec/testsをこの成功runで再確認し、CI attestをrun `52691919353` に更新。再生成したqueueでも exact unit は `PROVED_SCOPE`、エラーは `unhandled conditions remain` のみ。coordinatorは同unitを VERIFY に選出。これは限定された式のkernel証明を示し、条項全体の意味が確定したとは示さない。
- 現在の未コミット差分は同unitのCI証拠とcoordinator/監査状態、チェックポイント。次はこれをPRへ通常pushし、その新コミットのCI結果を確認した後、別の法令単位へ進む。

### 2026-12-30 continuation — CI run 52694188813のCoordinator件数不一致を修復

- Run `52694188813` のLean build / axiom / clean rebuildはsuccess。意味監査は95ゲート中94 PASS・1 FAIL・0 SKIP。失敗したCoordinator状態ゲートは、ローカルで `--n 1` の状態を記録したのにCIの標準再生成は `--n 12` だったため、assignment 1件と12件が不一致になったこと。
- `python scripts/ci/coordinator.py --once --n 12` で標準12件（PROVE 11、VERIFY 1）へ再生成し、その直後の `python scripts/ci/coordinator.py --check` は deterministic PASS。コード上の失敗や税算術の失敗ではない。修正状態を通常pushして新runで再確認する。

### 2026-12-30 continuation — 10 modulesのCI kernel証明を追記

- Successful full CI run `52691919353` / commit `b4d6478a25fd50bbfd6d2178ee6d00abc61fdd52` は、PetroleumGasPartialRefund、FifthWheelGrossWeight、ForeignResidentReciprocityTreatyExemptionCondition、WeldedJointDocumentSubmission、TouristTaxTaxablePassengers、HotDipGalvanizedSteelScopeException、EarthquakeSpecialGrantFY8NetAmount、EarthquakeSpecialGrantFY5Row49NetAmount、NickelImportDocumentSubmission、NickelNonColdRollingCertificateIssuance の implementation/spec/tests を全てbuild。各3 blobのcommit-bound scoped attestationsを生成し、既存のunit evidenceにkernel証明を記録。
- キュー再生成結果は **396,854 units**: NOT_STARTED 395,835; PARTIAL 1; PROVED_SCOPE 11; FULLY_VERIFIED 1,005; BLOCKED 2。ForeignResidentReciprocityTreatyExemptionConditionが必要な技術軸を満たしてFULLY_VERIFIEDへ1件進行。残りの対象は未解決条件または独立範囲・cross-law軸不足で PROVED_SCOPE に留まる。法務レビューは全件で別軸のまま未完了。
- `coordinator.py --once --n 12` と `--check` の両方PASS。最新CI run `52696467826` はこのチェックポイント時点で実行中。これらのattestation/evidence/queue差分をcommitし、新runも待つ。

### 2026-12-30 continuation — run 526979の派生台帳不一致を修復

- 最新commit `38debe8` のCI run `52697937902` はLean build成功。Python 95ゲート中92 PASS・3 FAIL・0 SKIP。失敗3件は、追加attestations/evidenceに伴って `DIRECTIVE_AXES` と `SOURCE_LAYERS` の派生台帳を再生成していなかったために発生（8-axis regeneration、source-layer tests、source-layer registry）。FULLY_VERIFIED 1,005件の証拠被覆はCI上PASS、coordinator状態も件数修正後に合致。
- `scripts/ci/directive_axes.py` と `scripts/ci/source_layers.py` を実行してJSON/Markdownを更新。両レジストリは再実行でdeterministic PASS、関連テストも各8/8 PASS。Coordinator `--check` もPASS。派生台帳更新をcommitして次の全CIを実行する。

### 2026-12-30 continuation — run 52701209738で派生台帳修正までCI成功

- Commit `632008f` のGitHub Actions run `52701209738` は **2 jobs success**。Lean full build、no-sorry、axiom check、2 clean rebuilds PASS。Python意味監査 **95/95 PASS / 0 FAIL / 0 SKIP**。directive axis・source layerの更新後に実行した全検査。
- 現在の正規queue: **396,854**（NOT_STARTED 395,835; PARTIAL 1; PROVED_SCOPE 11; FULLY_VERIFIED 1,005; BLOCKED 2）。前進した1,005件は技術的証拠に基づく状態で、法律レビューは全体に別軸として必要。人手法律レビューと残り大多数の出典/技術確認が未完了のため、全国税法のゴールは継続。
- 現在のPRはdraft #1245、head `632008f`。変更は全て通常push。次のループは coordinator の標準12件から最優先 bounded unitを選び、出典照合・式/境界・レビュー・必要CIを繰り返す。

### 2026-12-30 continuation — 関税定率法9条8項1号の追加関税上限

- Coordinatorの標準12件から `NORM|c3f5d22aad5ef36addde222444b779649034e7378ed223b90f1f1ce23e523e8a` を継続。raw law JSONでピン原文210文字を独立再抽出し、一致は1箇所。source SHA-256、現行施行版、条項座標を専用監査で再確認（9/9 PASS）。
- 追加境界例 `capResidual 1 0 1 = 0` を入れ、証拠抽出器が `zero`, `small_input`, `saturation` の3カテゴリを認識。モジュール固有の独立レビュー節を追加し、一次資料照合とH/T/D/C/Uを記録。generatorはレビューを受理。これは自動技術レビューであり、人の法的承認ではない。`LEGAL_REVIEW_PENDING` を維持。
- 証拠生成器は成功（906 attested modules / 1,017 ledger entries）。現作業でLeanテストファイルが変わったため、旧CI attestationのhashは一致せず、この単位を新たにkernel-attestedとはまだ数えない。ローカル `lake`/`elan` は未導入。Lean全体buildは次のGitHub CI runに委ねる。
- `task_queue.py --check-invariants`: 396,854 units（NOT_STARTED 395,835; PARTIAL 1; PROVED_SCOPE 11; FULLY_VERIFIED 1,005; BLOCKED 2）。directive axis/source layerのdeterministic gate、coordinator `--check`、専用source audit 9/9、関連Python tests 19/19 PASS。変更をコミット・pushし、同一変更のLean buildと全CI結果を待つ。

### 2026-12-30 continuation — 関税上限単位の全CI attestation

- Commit `4e5723fe4f5fe8484b3923f10dd7c2eab6d0ab4a` のGitHub Actions run `52705510719` は **両ジョブ成功**。Lean全体build、no-sorry、axiom検査、2回のclean reproducibility buildがPASS。Python意味監査は **95 ran / 0 skipped / 0 failed**。
- 成功runとコミット上の3 Lean blob SHAが一致するCustomsTariffArt9Para8AdditionalDutyCap scoped attestationを作成。証拠生成後、境界例8件、module-specific adversarial review、原文位置、独立仕様、カーネル証明を一つの証拠行に接続。task queueは396,854件のまま、FULLY_VERIFIED 1,006（前回1,005から+1）、NOT_STARTED 395,834、PARTIAL 1、PROVED_SCOPE 11、BLOCKED 2。人の法律レビューは全体目標上まだ必要で、この件も `LEGAL_REVIEW_PENDING`。
- 証拠reference auditで既存のCOVID閾値仕様SHAが現ファイルとずれている1件を検出。現物blob SHAへ参照を更新し、references **4,983/4,983 resolved, 0 unresolved**。Claims 22件0 error、merged artifact guard 3,319件保護、coordinator/axes/source-layer再生成もPASS。
- このCI成功後のattestation・ledger再生成・参照修正は新しいデータコミットに含め、次のCIで全ゲートを再確認する。Coordinatorの次のFORMALIZEは `NORM|057c601cfdf33257bae52e2d98073671a7f6162d8e56c64fe34a1626029fc7c9`（酒税の保全及び酒類業組合等に関する法律の附則1条：施行日委任）へ移動。前段の候補名は誤記であるため訂正。全国税法ゴールは継続。

### 2027-01-01 continuation — 酒税の保全法附則1条の施行日委任

- Coordinatorの次のFORMALIZE単位は `NORM|057c601cfdf33257bae52e2d98073671a7f6162d8e56c64fe34a1626029fc7c9`、酒税の保全及び酒類業組合等に関する法律（law `328AC0000000007`）附則1条1項。sourceは2004年法律第154号改正附則として現行法スナップショットに残る一文。raw hash、source path、57文字の実データを直接照合した。
- 独立Lean仕様と実装を追加。政令指定フラグと、caller-supplied経過月数が6以下かを判定する。実際の指定日と暦日間の月数計算は外部入力のままで、特定の施行日を主張しない。境界例は0/1/5/6/7か月と未指定を含む。人手法律レビューは `LEGAL_REVIEW_PENDING`。
- 専用source audit 11/11、source-audit unittest 1/1、py_compile、全transcription audit（exit 0）、directive axis/source layer、coordinator deterministic check PASS。Evidence generatorはmodule detailを認識（independent spec/review=true、境界カテゴリ5、kernel_attested=false、まだCI前）。Umbrella importは3 moduleを追加して3,436 unique importsと確認。
- このCloud executorには `lake` がない。さらにGitHub Actions APIがHTTP 401 Bad credentialsを返し、push後のCI確認は回復待ち。成功扱いにはしない。キューは全396,854単位で変更なし（FULLY_VERIFIED 1,006、NOT_STARTED 395,834、PROVED_SCOPE 11、PARTIAL 1、BLOCKED 2）。ゴールは継続。

### 2027-01-01 continuation — Lean独立仕様のCIエラー修正

- GitHub連携経由の最初のfast-forward commit `0b104c3` は大きな3ファイルを出力上限で切っていた。差分確認で発見し、parentを進める修正commit `b0cfb532370b8f4161fcfcbab262f600d74acd7a` を作成。local commit `16084e4` と修正commitのtree SHAが一致することを確認し、ブランチはforceなしで更新した。
- 修正commitのCI run `53097128524` でLeanが失敗。独立Spec内に実装識別子を使うbridge theoremを置いたためで、Spec単体がその定義を知らないという明確な依存境界エラー。bridge theoremをimplementationとspecをimportするTestsへ移動。source audit 11/11、unittest 1/1は再PASS。CIのPythonジョブは別途実行中。
- 次のrun `53097398641` では同じ bridge proof がcase `true` で `decide (elapsedMonths ≤ 6) = decide (elapsedMonths ≤ 6)` を残すと報告。simp後に `rfl` を明示して閉じる修正を加え、引き続きCIを実行する。
- run `53097853204` はLean build、axiom、2回のclean rebuildを通過。Pythonゲートは97件実行・0 skipで、主に status/coverage/L7 の生成台帳がhead `40ddb71` に追いつかず3件失敗した。ローカルで `law_status_ledger.py`、`coverage_ledger.py`、`l7_ledger.py --write` を実行し、3つとも再チェックでPASS。生成された scope/progress/coverage台帳も新しい3モジュールに合わせて更新し、次runで全ゲートを再確認する。
- 次のfast-forward commitに修正を載せ、Lean全体buildと全Pythonゲートを再実行する。`0b104c3`/`b0cfb` の失敗・中間状態を成功として数えない。ゴールは継続。
- Commit `71997f4666bac7a208c005f22355f5d4279aa1a1` のGitHub Actions run `53100377815` は **success**。Leanは3,439 jobsの明示build・axiom・no-sorry検査と2回のclean rebuildを全てPASS。Python意味監査は **97 ran / 0 skipped / 0 failed**。
- 同runと3つのLiquorAct Lean blob SHAに紐づく `data/PROOF_ATTESTATION_SCOPED_LIQUOR_ACT.json` を作成。最初は attestation generator に不正な `full_run` conclusion を渡して受理されなかったため、`success` に修正して再生成。Evidence generatorは908 attested units / 1,019 ledger entries。酒税法の対象単位はSOURCE/STRUCTURE/DECOMPOSITION/SPEC/IMPLEMENTATION/KERNEL/BOUNDARY/CROSS-LAW/TESTS/ADVERSARIALの技術軸を満たし、キューは **396,854**（NOT_STARTED 395,833; PARTIAL 1; PROVED_SCOPE 11; FULLY_VERIFIED 1,007; BLOCKED 2）へ進んだ。法的レビューは引き続き全396,854単位 `LEGAL_REVIEW_PENDING`。
- `verify_queue_invariants.py` 17/17、対象source audit 11/11、directive axes、coordinator deterministic check、law-status/coverage/L7 ledgers、merged-artifact guard 3,319件、evidence references 4,988/4,988 resolved / 0 unresolved PASS。Coordinatorは次に地方税法389条1項に基づく固定資産価格配分規則（昭和28年総理府令91号）1条、normative id `NORM|5c7ea40faa55765cbbc22e9301a953022a3db1d13cb54ca84d0c5ba263a47506` をFORMALIZE対象として選んだ。全国税法ゴールは継続。
- Attestation/data commit `c52004dda5080822623a39e481ba25b7084371d3` のCI run `53104021408` はLean全buildと2回のclean buildが成功、Pythonは97件実行/0 skipだがSource Layers deterministic testで失敗。source-layerレジストリを現行状態から再生成し、8 tests pass / deterministic check pass。前回のsource-layer台帳が、新attestationによる更新後状態に追いついていなかった。
- Coordinatorの本文 unitは既存 `FixedAssetEvalEnforcementDate` modelと対応するが、merged artifact guardが当該既存3 Leanファイルを保護していた。guardを維持し、exact source pin/independent spec/testsを別module `FixedAssetEvalEnforcementDateExact` に分離。法規範分類器は本文の「から施行する」をEFFECT、ArticleCaptionをSTRUCTUREとして識別するよう修正し、normative-core regression tests 27件PASS。本文の新unit idは `NORM|326eed3a35ff272430758de7582b4c110b786b747f128ecd3a425dfaef5a67d9`。source audit 12/12、source-audit unittest 1/1、全transcription audit、35 targeted tests、merged artifact guard 3,319件PASS。Exact moduleは未CI-attestedのためまだ status advance なし。キューは396,854（NOT_STARTED 395,833; PARTIAL 1; PROVED_SCOPE 11; FULLY_VERIFIED 1,007; BLOCKED 2）。次のCIでLeanと全Python gatesを再実行する。
