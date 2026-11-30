# Independent decomposition-coverage audit (machine-generated)

Do not hand-edit. Regenerate with `python scripts/ci/independent_decomposition_audit.py --write`.

The original article text is re-derived from the pinned raw JSON with an independent iterative traversal; queue unit texts are reconstructed separately. This is a mechanical exact-coverage decision only — not a Lean proof, not a semantic or legal-correctness claim.

Method note: an initial run produced 5427 false mismatches because unit ordering used `ordinal` (law-wide) instead of the generator's document order in the queue file. The cause was confirmed on pinned article 4 (file order exact, ordinal order not) and the reconstruction was corrected. Groups are keyed by the queue's structural path prefix up to `Article:` so repeated article numbers under different LawBody/SupplProvision siblings are not collapsed. When several same-number article nodes remain, only a UNIQUE exact text match is accepted (recorded as disambiguated_by_text); multiple matches stay UNRESOLVED_SCOPE, never PASS.

| metric | value |
|---|---:|
| groups examined | 33652 |
| exact reconstruction | 33652 |
| reconstruction mismatch | 0 |
| ambiguous scope skipped (NOT PASS) | 0 |
| disambiguated by unique text match | 17268 |
| skipped: multiple text matches | 0 |
| skipped: no article node | 0 |
| disambiguated by structural path | 2022 |
| missing source skipped (NOT PASS) | 0 |
| units in compared groups | 396852 |
| unresolved units in compared groups | 180617 |
| original characters compared | 21802513 |

## Verdict

- all compared groups exact: True
- groups actually compared: 33652
- skipped groups are never counted as PASS
