# FULL-COVERAGE adversarial review — 旧法/改正前/改正後 contrast (405 units)

Auditor: independent general subagent (session ses_dd7ea31b2ffewcOeA000SXKOht).
Read-only, non-sampled audit of all 405 units in `temporal3_final.json`.
Script: `fullcov_temporal3_source_fidelity.py`. Not legal advice; not a
completeness claim.

## Verdict: FAIL for 1/405; PASS for the remaining 404

| Check | Result |
|---|---|
| SHA-256 pin (unit = task = on-disk = INVENTORY) | 405/405 |
| Fragment contiguous via `make_full_text_reader(task)` | 405/405 |
| No 読替え marker in fragment | 405/405 |
| Lean family intact; forbidden tokens 0; independent spec | PASS |
| Temporal with in-span contrast | 299 |
| Boundary outside span (informational) | 105 |
| READ_REPLACEMENT flag | **1** |

The single flag is `8a2517c0317b...`: the pinned full provision is a pure
読替え text substitution where 旧法/新法 appear only as cross-references to the
provisions being rewritten; no substantive old-vs-new application exists.
The fragment itself has no RW marker, so the mechanical marker check passed —
this is why full-provision direction inspection is required.

## H/T/D/C/U
- H = an old-law/new-law contrast enacts the old-before/new-from selection.
- T = full-coverage SHA, parsed-text contiguity, fragment markers, direction
  classification from fragment plus pinned full provision, Lean scan.
- D = PASS for 404 units; 1 flagged as read-replacement.
- C = flagged unit is a textual rewrite, not a temporal rule. Event/effective
  days and rule identities remain caller-established; no legal review.
- U = none for accepted units within the pinned clause.

The flagged unit is BLOCKED with `ADVERSARIAL_TEMPORAL_FLAG` and receives no
adversarial axis. The other 404 receive `ADVERSARIAL_REVIEW` and
`FULLY_VERIFIED` by reuse of the kernel-proved `TemporalApplication` model.
