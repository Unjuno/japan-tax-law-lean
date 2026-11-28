# Independent decomposition-coverage audit (machine-generated)

Do not hand-edit. Regenerate with `python scripts/ci/independent_decomposition_audit.py --write`.

The original article text is re-derived from the pinned raw JSON with an independent iterative traversal; queue unit texts are reconstructed separately. This is a mechanical exact-coverage decision only — not a Lean proof, not a semantic or legal-correctness claim.

Method note: an initial run produced 5427 false mismatches because unit ordering used `ordinal` (law-wide) instead of the generator's document order in the queue file. The cause was confirmed on pinned article 4 (file order exact, ordinal order not) and the reconstruction was corrected. Groups whose article number is ambiguous within one provision class are skipped and counted as UNRESOLVED_SCOPE, never as PASS.

| metric | value |
|---|---:|
| groups examined | 15725 |
| exact reconstruction | 14362 |
| reconstruction mismatch | 0 |
| ambiguous scope skipped (NOT PASS) | 1363 |
| missing source skipped (NOT PASS) | 0 |
| units in compared groups | 258694 |
| unresolved units in compared groups | 117036 |
| original characters compared | 13661924 |

## Verdict

- all compared groups exact: True
- groups actually compared: 14362
- skipped groups are never counted as PASS
