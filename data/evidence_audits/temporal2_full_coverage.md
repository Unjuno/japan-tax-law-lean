# FULL-COVERAGE adversarial review — 経過措置 boundary cues (6,094 units)

Auditor: independent general subagent (session ses_dd8011e97ffelxn6XolXwCF6ZW).
Read-only, non-sampled audit of all 6,094 units in `temporal2_final.json`.
Scripts: `fullcov_temporal2_source_fidelity.py`, `temporal2_all_flags.json`.
Not legal advice; not a completeness claim.

## Verdict: FAIL for 47/6,094; PASS for the remaining 6,047

| Check | Result |
|---|---|
| Unique IDs / SHA pin (unit = task = on-disk = INVENTORY) | 6,094/6,094 |
| Fragment contiguous via `make_full_text_reader(task)` | 6,094/6,094 |
| No 読替え marker in fragment | 6,094/6,094 |
| Lean family intact; forbidden tokens 0 | PASS |
| Temporal with in-span selection | 5,237 |
| Boundary outside span (informational) | 810 |
| **Non-temporal flags** | **47** |

Cue counts: 施行日前 2,667; 施行日以後 2,483; なおその効力 819;
この法律の施行前 125. Flag categories: NO_SELECTION 28, DEFINITION 8,
CROSS_REFERENCE 7, DEEMING 4. Full 47-ID list in `temporal2_all_flags.json`.

Note: 「書換え」 was not treated as a 読替え marker because here it denotes
certificate renewal, not textual substitution.

## H/T/D/C/U
- H = an explicit 施行日前/施行日以後/なおその効力 cue enacts the old/new
  boundary selection modelled by `ruleFor`.
- T = full-coverage SHA, parsed-text contiguity, fragment markers, independent
  direction classification using fragment plus pinned full provision, Lean scan.
- D = PASS for 6,047 units; 47 are cue-present but non-selecting.
- C = the flagged units are definitions, cross-references, deeming fictions or
  provisions without any selection; they are not temporal rules. Event/effective
  days and the identities of old/new rules remain caller-established.
- U = none for accepted units within the pinned clause; no legal review.

The 47 flagged units are BLOCKED with `ADVERSARIAL_TEMPORAL_FLAG` and receive
no adversarial axis. The other 6,047 receive `ADVERSARIAL_REVIEW` and
`FULLY_VERIFIED` by reuse of the kernel-proved `TemporalApplication` model.
