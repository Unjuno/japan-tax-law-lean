# Resume status — formal verification of Japanese tax-law norms

Generated 2026-11-30 from durable ledgers. This is a STATUS record, not a
completion claim. Branch `fix/normative-queue-v2`, PR #208 (unmerged).

## Measured ledger (exact)

| measure | count |
|---|---:|
| target-version norm units | 268,107 |
| `NOT_STARTED` | 153,302 |
| `PARTIAL` (source position only) | 89,390 |
| `FULLY_VERIFIED` | 23,722 (~8.85%) |
| `BLOCKED` | 1,693 |
| units with unresolved conditions | 139,841 |
| unresolved-condition instances | 162,447 |
| independent adversarial axes (mechanical only) | 20,895 |
| H/T/D/C/U source records | 120,550 |
| ordinances acquired (mechanically reviewed) | 1,310 / 1,794 snapshots (1,292 municipalities + 18 prefectures) |
| official ordinance URLs discovered (discovery axis) | 1,449 (1,301 acquired, 7 unfetched, 137 fetch failed, 4 unusable) |
| 附則 references with revision mapping | 0 / 87 |
| human legal reviews | 0 |

The machine-generated `docs/OBJECTIVE5_SUMMARY.md` reports the same values and
keeps each coverage category separate. CI gates PASS=33 / SKIP=0 / FAIL=0
confirm registered checks only; they never imply obligation completion.

## What is done

- Queue/completion infrastructure; collision-free IDs, decomposition,
  durable ownership/blocker/artifact state, shard-based evidence ledger.
- Kernel-proved, independently source-audited families: thresholds, caps,
  differences, residuals, period division, proportional allocation, rounding
  (half-up/floor/ceil/decimal/half-sen/zero-floor), brackets, rate application,
  aggregation, temporal application, exceptions, priority order, min/max
  selection, integer/percent rates, counterexamples for preconditions.
- 100,000-unit SOURCE H/T/D/C/U cycle; 1,310 ordinance snapshots SHA+phrase
  reviewed; independent full-coverage audits passed on the 325, 623 and 1,310
  sets (`ordinance_provenance_full_coverage_*.md`).
  §2 discovery: with the user's authorization, Doshisha 条例WebアーカイブDB is
  used as a NON-authoritative index supplying each ordinance's official
  `original_url`; `scripts/law_audit/inventory/discover_local_ordinances.py`
  and `acquire_discovered_ordinances.py --limit N` reproduce the discovery and
  SHA-pinned acquisition. Doshisha-retained text is never used as statute.

## What remains, and why it is blocked

1. ~154k NOT_STARTED + ~91k PARTIAL units need per-unit legal analysis. The
   mechanically identifiable non-tautological families in this queue have been
   exhausted; remaining phrase tallies are procedural (申告, 納付, 確定),
   opaque cross-references (準用), or day-count interest requiring an unstated
   365-day convention. Forcing a generic model onto them would over-claim.
2. §2 remaining external inputs:
   - 502 ordinances not yet acquired; of these 335 lack a discovered official
     URL or candidate (294 + 41) and need another index (e.g. MIC/e-Stat);
     7 have an official URL still unfetched, 137 fetch-failed, 4 unusable;
   - authoritative amendment-law full text (0/87 mappings; the sole
     pin-feasible reference has three candidate amendment laws) — user chose
     to keep these BLOCKED/HISTORICAL;
   - human legal reviewers for the separate legal-validity axis (0) — pending
     by user decision; technical work continues regardless.
3. No completion claim is possible while these remain. Resume by selecting
   clean units with the persistent selector, or by supplying the §2 inputs.
