# Completion status (machine-generated)

Do not hand-edit. Regenerate with `python scripts/ci/completion_gate.py`.

Two independent axes. Registered checks passing is NOT the same as all
obligations being complete. SKIP is never counted as PASS.

## Axis A — registered checks (last recorded gate run)

- results file available: True
- PASS: 34
- FAIL: 0
- SKIP: 0
- required gates SKIPped: 0
- registered checks all green: True

## Axis B — all registered obligations complete

- normative units: 396854
- NOT_STARTED: 316916
- PARTIAL: 0
- PROVED_SCOPE: 0
- FULLY_VERIFIED: 79936
- BLOCKED: 2
- units with an open blocker: 2
- units with unhandled conditions: 180617
- human legal reviews recorded: 0/3438 candidates

## Objective §5 coverage layers (separate denominators, never combined)

| layer | units | denominator |
|---|---:|---:|
| all targets (generated normative units) | 396854 | 396854 |
| acquired (pinned source file + SHA-256) | 396852 | 396854 |
| decomposed (exact reconstruction + unique ids) | 396852 | 396854 |
| partially formalized (spec / impl / tests evidence) | 79936 | 396854 |
| kernel proved (CI-attested proof evidence) | 79936 | 396854 |
| source-audited (原文 correspondence evidence) | 79936 | 396854 |
| human reviewed (legal-review axis recorded) | 0 | 396854 |

## Evidence axes recorded (separate denominators; units with a non-empty evidence reference)

| axis | units |
|---|---:|
| adversarial_review | 79936 |
| boundary_proof | 79936 |
| cross_law_proof | 79936 |
| decomposition_audit | 79936 |
| implementation | 79936 |
| independent_spec | 79936 |
| kernel_proof | 79936 |
| proof_scope | 79936 |
| source_correspondence_audit | 79936 |
| source_location | 79936 |
| tests | 79936 |

## Verdict

- all normative units decomposed, formalized, proved and source-audited: False
- all-complete claimable: False

An absent results file, any FAIL, any SKIP, any non-FULLY_VERIFIED unit,
any open blocker, any unhandled condition or any pending human review
keeps the all-complete claim FALSE. No claim of legal correctness is made.
