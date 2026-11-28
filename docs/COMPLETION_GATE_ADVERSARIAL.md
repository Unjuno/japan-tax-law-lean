# Adversarial audit of the completion gate

<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
repo: `D:\CodexData\Temp\opencode\jtl-main-boron`
=======
repo: `D:\CodexData\Temp\opencode\jtl-next6`
>>>>>>> d16ea7695 (Verify customs tariff art.17 reexport-goods delegation (DELEGATION NORM|7683650c))
=======
repo: `D:\CodexData\Temp\opencode\jtl-next6`
>>>>>>> 14e57e31d (Verify inheritance tax art.32 equivalent-cause delegation (DELEGATION NORM|82d24538))
=======
repo: `D:\CodexData\Temp\opencode\jtl-next6`
>>>>>>> 09e628d20 (Verify customs tariff art.15 exhibition-goods scope exception (EXCEPTION NORM|b8c68108))

verdict: **PASS** (0 MUST failures)

- tools present: 4/4
<<<<<<< HEAD
<<<<<<< HEAD
<<<<<<< HEAD
- evidence file: D:\CodexData\Temp\opencode\jtl-main-boron\data\verification_evidence.json
- durable state counts: {"BLOCKED": 2, "FULLY_VERIFIED": 1281}
=======
- evidence file: D:\CodexData\Temp\opencode\jtl-next6\data\verification_evidence.json
- durable state counts: {"BLOCKED": 2, "FULLY_VERIFIED": 1256}
>>>>>>> d16ea7695 (Verify customs tariff art.17 reexport-goods delegation (DELEGATION NORM|7683650c))
=======
- evidence file: D:\CodexData\Temp\opencode\jtl-next6\data\verification_evidence.json
- durable state counts: {"BLOCKED": 2, "FULLY_VERIFIED": 1256}
>>>>>>> 14e57e31d (Verify inheritance tax art.32 equivalent-cause delegation (DELEGATION NORM|82d24538))
=======
- evidence file: D:\CodexData\Temp\opencode\jtl-next6\data\verification_evidence.json
- durable state counts: {"BLOCKED": 2, "FULLY_VERIFIED": 1282}
>>>>>>> 09e628d20 (Verify customs tariff art.15 exhibition-goods scope exception (EXCEPTION NORM|b8c68108))

| rule | must | H | T | D | C | U |
|---|---|---|---|---|---|---|
| distinct_completion_states | yes | Tools collapse verification into a single boolean/COMPLETE flag. | searched stripped code of 4 tools | PASS | A tool may mention FULLY_VERIFIED only in a docstring. | Emitted status column checked by ledger rules. |
| no_presence_or_string_completion | yes | A needle/file/name match alone sets a completion status. | two-step assignment scan over 4 tools | PASS | Only presence variables used in status assignments are flagged. | Cross-checks ARTICLE_OBLIGATIONS.md: presence must cap at PARTIAL. |
| collision_free_id_components | yes | IDs omit law/revision/history/main-supplementary/appendix-cell/unit fields. | searched stripped code for law_id, revision, history, suppl, appdx, cell, unit, sha256 | PASS | ID construction may be in a helper module. | Digest construction covered by dedicated unit tests. |
| dependency_not_15digit_only | yes | Dependencies resolved by 15-digit number search only. | searched law-name/article/revision plus 15-digit handling | PASS | Parsing may be delegated to a helper. | Queue tests exercise helper behaviour. |
| durable_ownership_and_blockers | yes | Regeneration loses owner/blocker/artifacts. | searched stripped code for owner, blocker, artifact, task_state.json, merge | PASS | State file name may differ in case. | Fields existing does not prove conflict-free assignment. |
| skip_is_not_pass | yes | Absent required gate counted as pass. | inspected run_python_gates.py for REQUIRED_GATES and distinct required-gate handling | PASS | Optional phase gates may SKIP legitimately. | CI enforcement outside this audit. |
<<<<<<< HEAD
| ledger_no_bare_complete | yes | Ledger reports bare COMPLETE. | scanned 313 article rows | PASS | FULLY_VERIFIED requires evidence (next rule). | Stale ledger may pass. |
=======
| ledger_no_bare_complete | yes | Ledger reports bare COMPLETE. | scanned 307 article rows | PASS | FULLY_VERIFIED requires evidence (next rule). | Stale ledger may pass. |
>>>>>>> 14e57e31d (Verify inheritance tax art.32 equivalent-cause delegation (DELEGATION NORM|82d24538))
| fully_verified_has_evidence | yes | FULLY_VERIFIED asserted without machine-produced evidence. | 0 FULLY_VERIFIED rows; evidence verification_evidence.json (3 keys) | PASS | Evidence file may be stale. | Run proof/attestation gates before trusting FULLY_VERIFIED. |
| scope_mispin_reported | no | Needles match a different article than stated. | counted scope-candidate states | PASS | Cross-article reuse may be legitimate. | Each candidate needs confirmation. |