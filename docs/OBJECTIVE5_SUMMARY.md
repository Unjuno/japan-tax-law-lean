# Objective §5 — separate coverage counts

Machine-generated: `python scripts/ci/objective5_summary.py`.
Derived from `build/task_queue.json`, the sharded evidence ledger and
`data/task_state.json` only. These are separate coverage measures;
regenerating this file is NOT a completion claim.

| measure | count |
|---|---:|
| all_target_version_units | 268107 |
| decomposed_classified_units | 203744 |
| source_acquired_units | 114955 |
| partial_units | 89248 |
| fully_verified_units | 23989 |
| proved_scope_units | 0 |
| blocked_units | 1718 |
| source_fidelity_audited_units | 26037 |
| independent_adversarial_units | 23989 |
| human_legal_reviewed_units | 0 |
| units_with_unresolved_conditions | 137727 |
| unresolved_condition_instances | 159621 |
| units_with_owner | 22850 |

Completion requires all target-version norms decomposed, formalized,
kernel-proved and source-audited; the counts above are reported separately
and no completion verdict is derived from them.
