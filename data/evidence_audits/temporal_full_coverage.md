# FULL-COVERAGE adversarial review — 経過措置（従前の例による）(4,662 units)

Auditor: independent general subagent (session ses_dd8232e4fffeS35EaDkqabN0B7).
Read-only, non-sampled audit of all 4,662 units in `temporal_units.json`.
Script: `fullcov_temporal_source_fidelity.py`. Not legal advice; not a
completeness claim.

## Verdict: FAIL for 31/4,662; PASS for the remaining 4,631

| Check | Result |
|---|---|
| SHA pin (unit = task = on-disk = INVENTORY), unique IDs | 4,662/4,662 |
| 「従前の例による」 verbatim in fragment and normalized full text | 4,662/4,662 |
| Fragment contiguous via `make_full_text_reader(task)` | 4,662/4,662 |
| No 読替え marker in fragment | 4,662/4,662 |
| Forbidden proof tokens in Lean files | 0 |
| Independent complementary-boundary spec + all five theorems | confirmed |
| Temporal direction with full boundary cues | 3,268 |
| Temporal, boundary cue outside pinned span (informational) | 1,363 |
| **Non-temporal flags** | **31** |

The 31 flags are 17 cross-reference definitions, 6 deeming fictions, 4 scope
definitions, 2 table substitutions, 1 read-replacement and 1 exception clause.
They mention 従前の例による parenthetically but do not enact the old-before /
new-from selection that `ruleFor` models. Their IDs are in
`D:\CodexData\Temp\opencode\goal208\temporal_excluded.json` (also recorded in
`finalize_temporal.py`). Zero failures in SHA/verbatim/contiguity/markers.

## H/T/D/C/U
- H = 「従前の例による」 enacts temporal selection at an effective-date boundary.
- T = full-coverage SHA, verbatim phrase, parsed-text contiguity, temporal
  direction classification, read-replace scan, Lean token/spec scan.
- D = PASS for 4,631 units; 31 are non-temporal and excluded.
- C = event/effective days and rule identities are caller-established; no legal
  review has occurred; 1,363 units lack an in-span boundary cue but the pinned
  phrase is still the statutory transition marker.
- U = none for the 4,631 accepted units within the pinned clause.

The 31 flagged units are BLOCKED with `ADVERSARIAL_TEMPORAL_FLAG` and receive
no adversarial axis. The 4,631 accepted units receive `ADVERSARIAL_REVIEW`
and `FULLY_VERIFIED`.
