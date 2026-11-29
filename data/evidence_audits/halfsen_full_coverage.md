# FULL-COVERAGE adversarial review — 五十銭 rounding (5 units)

Auditor: independent general subagent (session ses_dd7578300ffebxM7ssX8rzhGuj).
Read-only, non-sampled audit of all 5 units in `halfsen_units.json`.
Script: `fullcov_halfsen_source_fidelity.py`. Not legal advice; not a
completeness claim.

## Verdict: FAIL for 1/5; PASS for the remaining 4

| Check | Result |
|---|---|
| SHA pin (INVENTORY = unit = task = on-disk), source_file | 5/5 |
| 五十銭 verbatim in fragment and normalized full text | 5/5 |
| Fragment contiguous via `make_full_text_reader(task)` | 5/5 |
| No 読替え marker in fragment | 5/5 |
| Lean family intact; zero forbidden tokens | PASS |
| **Rounding direction** | **4/5** |

The single exception is `f3900183f4c5...` (law `424CO0000000016`, 第4条):
its pinned text uses 「五十銭以下は切り捨て、五十銭超は一円」, so at exactly
五十銭 it rounds **down**, while the kernel model `roundSen 50 = 100`
(五十銭以上) rounds **up**. This is a genuine boundary-threshold defect, not a
tooling artifact. It is BLOCKED with `ADVERSARIAL_ROUNDING_FLAG` and receives
no adversarial axis. The other four units match 五十銭未満切り捨て /
五十銭以上切り上げ and are promoted.

## H/T/D/C/U
- H = 「五十銭」 is the half-up boundary for rounding to whole yen.
- T = full-coverage SHA, verbatim phrase, parsed-text contiguity, boundary
  direction inspection using fragment plus pinned full provision, Lean scan.
- D = PASS 4/5; 1 unit has a different boundary convention.
- C = the underlying amount (in 銭) is caller-established; no legal review.
- U = none for accepted units within the pinned clause.
