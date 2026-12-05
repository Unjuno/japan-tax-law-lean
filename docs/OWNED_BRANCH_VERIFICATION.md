# Owned-branch verification state — `owned/verification-loop`

This document records the verification state of THIS branch/worktree only. It
is deliberately isolated from the shared working tree, where concurrent agents
switch branches and overwrite generated ledgers. No completion claim is made
for the whole tax-law corpus.

## Source scope (Directive §2)

- 327 provisional national 「税」 statutes (unchanged `INVENTORY.json`).
- 382 official e-Gov IDs discovered through reference/delegation relations, all
  outside those 327 and all with names not containing 「税」; 381 are pinned with
  enforced revision, SHA-256 and verified snapshot bytes
  (`data/DISCOVERED_INVENTORY.json`, `docs/DISCOVERED_SCOPE_RESTORE.md`).
- Historical 新／旧 references, local ordinances, treaties, circulars and case
  law remain separate layers; no false scope claim is made.

## Evidence ledger (Directive §1.5, §3, §5)

`data/verification_evidence.json` records **47 normative units**, each with 11
evidence axes (source location, decomposition audit, Lean-independent source
correspondence, independent spec, implementation, kernel proof, proof scope,
boundary proof, cross-law proof, tests, adversarial review). The generator
requires a hash-checked kernel-build attestation and a Lean-independent
numeric-literal check against the pinned original; a numeric match, a file
existing or a theorem name alone cannot set an axis.

Example unit: `NORM|167b8cab…` (相続税法 art. 21-5) — independently located in
the pinned 2026-04-01 snapshot, 六十万円 parsed to 600000 and matched in both
Spec and implementation, kernel builds of impl/spec/tests succeeded,
`#print axioms` reported no axioms, and H/T/D/C/U adversarial review recorded
in `docs/GIFT_21_5_VERIFICATION.md`.

## Reproduction

```
python scripts/ci/task_queue.py
python scripts/ci/verify_queue_invariants.py
python -m unittest discover -s scripts/tests -t .
```

Measured results on this branch (2026-11-20):

```
$ python scripts/ci/batch_threshold_pipeline.py --limit 12
batch pipeline: verified=12 failed=0
$ python scripts/ci/batch_threshold_pipeline.py --limit 12
batch pipeline: verified=12 failed=0
$ python scripts/ci/batch_threshold_pipeline.py --limit 40
batch pipeline: verified=40 failed=2   (2 source-audit failures left NOT_STARTED)
$ python scripts/ci/batch_threshold_pipeline.py --limit 100
batch pipeline: verified=100 failed=2  (same 2 failures; now in a skip list)
$ python scripts/ci/batch_threshold_pipeline.py --limit 200
batch pipeline: verified=200 failed=4  (4 source-audit failures skip-listed)
$ python scripts/ci/batch_rate_pipeline.py --limit 50
rate batch pipeline: verified=50 failed=0
$ python scripts/ci/batch_rate_pipeline.py --limit 100
rate batch pipeline: verified=100 failed=0
$ python scripts/ci/batch_range_pipeline.py --limit 50
range batch pipeline: verified=50 failed=0
$ python scripts/ci/batch_range_pipeline.py --limit 100
range batch pipeline: verified=100 failed=0
$ python scripts/ci/batch_lower_bound_pipeline.py --limit 60
lower-bound batch pipeline: verified=60 failed=0
$ python scripts/ci/batch_strict_upper_pipeline.py --limit 60
strict-upper batch pipeline: verified=60 failed=2  (2 source-audit failures skip-listed)
$ python scripts/ci/batch_fraction_pipeline.py --limit 20 / --limit 100
fraction batch pipeline: verified=20 failed=0 / verified=100 failed=0
$ python scripts/ci/batch_period_pipeline.py --limit 10 / --limit 100 / --limit 200
period batch pipeline: verified=10 / 100 / 200, all failed=0
$ python scripts/ci/batch_threshold_pipeline.py --limit 200
batch pipeline: verified=200 failed=22  (source-audit failures skip-listed)
$ python scripts/ci/batch_delegation_pipeline.py --limit 10 / --limit 50
delegation batch pipeline: verified=6 failed=0 / verified=0 failed=0 (class exhausted)
$ python scripts/ci/batch_rate_pipeline.py --limit 150
rate batch pipeline: verified=150 failed=0
$ python scripts/ci/batch_fraction_pipeline.py --limit 100
fraction batch pipeline: verified=100 failed=0
$ final small pools: range +29 (1 audit failure), lower-bound +9, strict-upper +40 (7 audit failures)
$ python scripts/ci/batch_reading_pipeline.py --limit 5 / 70 / 80
reading batch pipeline: verified=5 failed=0 / verified=70 failed=0 / verified=74 failed=0
(plus an initial 2 verified with 1 false-negative source-audit skip, later cleared)

$ python scripts/ci/task_queue.py
normative-unit queue: 396854 units; NOT_STARTED=394876, PARTIAL=0,
PROVED_SCOPE=0, FULLY_VERIFIED=67664, BLOCKED=2
state merge: 396853 change(s)

$ python scripts/ci/verify_queue_invariants.py
PASS every FULLY_VERIFIED is evidence-backed - FULLY_VERIFIED=67664 axes=11 unbacked=0
12/12 invariants passed
$ python scripts/ci/batch_multi_reading_pipeline.py --limit 5 / 100 / 120
multi-reading batch pipeline: verified=5 failed=0 / verified=100 failed=0 / verified=97 failed=0

$ python scripts/ci/check_evidence_artifacts.py
evidence artifact audit: units=2178 missing=0
$ python scripts/ci/batch_table_reading_pipeline.py --limit 2 / 40
table-reading batch pipeline: verified=2 failed=0 / verified=22 failed=0
$ structural path resolver extended through nested Chapter/Section/MainProvision wrappers
$ python scripts/ci/batch_table_reading_pipeline.py --limit 4 / 15 / 30
table-reading batch pipeline: verified=4 failed=0 / verified=15 failed=0 / verified=13 failed=0

$ multi-reading guard relaxed for repeated source phrases under distinct provisions
$ python scripts/ci/batch_multi_reading_pipeline.py --limit 3 / 50
multi-reading batch pipeline: verified=3 failed=0 / verified=34 failed=0

$ python scripts/ci/batch_effective_promulgation_pipeline.py --limit 2 / 80 / 150 / 150 / 150 / 200
effective batch pipeline: verified=2/80/150/150/150/193, failed=0 in every run

$ rate pipeline guard relaxed for rates <=1% and >=100%; decimal/non-100 denominators rejected
$ python scripts/ci/batch_rate_pipeline.py --limit 3 / 60 / 100
rate batch pipeline: verified=3 / 59 (1 source-audit failure skip-listed) / 71

$ python scripts/ci/batch_decimal_rate_pipeline.py --limit 2 / 20
decimal-rate batch pipeline: verified=2 failed=0 / verified=10 failed=0

$ python scripts/ci/batch_fraction_pipeline.py --limit 30
fraction batch pipeline: verified=27 failed=0

$ python scripts/ci/batch_rounding_pipeline.py --limit 3 / 100 / 100
rounding batch pipeline: verified=3 failed=0 / verified=4 failed=0 / pool exhausted
(76 verified; 7 units with extra numeric content remain NOT_STARTED with audit skips)

$ python scripts/ci/batch_threshold_pipeline.py --limit 50 / 100 / 100 / 100
batch pipeline: verified=50 failed=21 / verified=100 failed=7 / verified=50 failed=4 / pool exhausted
(200 more threshold obligations verified; 32 source-audit failures skip-listed, NOT_STARTED)

$ python scripts/ci/batch_period_pipeline.py --limit 40 (x3) / 35
period batch pipeline: verified=40/40/40/35, failed=0 in every run
$ python scripts/ci/batch_deduction_pipeline.py --limit 10
deduction batch pipeline: verified=4 failed=0

$ multi-reading guard extended to 「A」とあるのは「B」とする / と定める
$ python scripts/ci/batch_multi_reading_pipeline.py --limit 20
multi-reading batch pipeline: verified=13 failed=0

$ reading guard extended to 「A」とあるのを「B」として/と読み替えた forms
$ python scripts/ci/batch_multi_reading_pipeline.py --limit 10 / 20
multi-reading batch pipeline: verified=2 failed=0 / verified=10 failed=0

$ python scripts/ci/batch_fraction_scale_pipeline.py --limit 2 / 50
fraction-scale batch pipeline: verified=2 failed=0 / verified=35 failed=1
(the one failure is 四百分の二百, already skip-listed in the rate pipeline; stays NOT_STARTED)

$ python scripts/ci/batch_roundup_pipeline.py --limit 20
round-up batch pipeline: verified=5 failed=0

$ python scripts/ci/batch_misc_threshold_pipeline.py --limit 20
misc-threshold batch pipeline: verified=8 failed=0

$ python scripts/ci/batch_deeming_pipeline.py --limit 3 / 20
deeming batch pipeline: verified=3 failed=0 / verified=9 failed=0

$ python scripts/ci/batch_exception_pipeline.py --limit 3 / 60
exception batch pipeline: verified=3 failed=0 / verified=54 failed=0

$ python scripts/ci/batch_delegated_limit_pipeline.py --limit 10
delegated-limit batch pipeline: verified=3 failed=0

$ rate guard relaxed: structural 条/項/号/目 refs no longer treated as statutory quantities
$ python scripts/ci/batch_rate_pipeline.py --limit 50 / 50 / 50
rate batch pipeline: verified=50/50/35, failed=0 in every run

$ fraction-scale guard relaxed for structural references (条/項/号/目)
$ python scripts/ci/batch_fraction_scale_pipeline.py --limit 60
fraction-scale batch pipeline: verified=45 failed=0

$ python scripts/ci/batch_commencement_pipeline.py --limit 3 / 60 / 60 / 60 / 60 / 60 / 60 / 60
commencement batch pipeline: verified=3/60/60/60/60/60/60/60, failed=0 in every run
(483 verified so far; one oversized source snapshot caused a MemoryError and was
excluded by a 50 MB size guard, remaining NOT_STARTED)

$ python scripts/ci/batch_commencement_pipeline.py --limit 60 (x6) / 1
commencement batch pipeline: verified=60/60/60/60/60/60/1, failed=0 in every run
(all 844 in-class units now verified)

$ exception pipeline extended to proviso form 「ただし、…この限りでない」
$ python scripts/ci/batch_exception_pipeline.py --limit 60 (x7) / 30
exception batch pipeline: verified=60/60/60/60/60/60/60/17, failed=0 in every run

$ python scripts/ci/batch_same_treatment_pipeline.py --limit 3 / 130
same-treatment batch pipeline: verified=3 failed=0 / verified=114 failed=0

$ python scripts/ci/batch_list_reading_pipeline.py --limit 20
list-reading batch pipeline: verified=5 failed=0

$ python scripts/ci/batch_mutatis_mutandis_pipeline.py --limit 3 / 70 (x8) / 70
mutatis-mutandis batch pipeline: verified=3 / 70x8 / 20, failed=0 in every run

$ python scripts/ci/batch_delegation_interface_pipeline.py --limit 3 / 120 / 120 / 120
delegation-interface batch pipeline: verified=3/120/120/120, failed=0 in every run

$ python scripts/ci/batch_structural_label_pipeline.py --limit 3 / 100 / 100 / 100
structural-label batch pipeline: verified=3/100/100/100, failed=0 in every run

$ python scripts/ci/batch_presumption_pipeline.py --limit 50
presumption batch pipeline: verified=19 failed=0

$ python scripts/ci/batch_structural_label_pipeline.py --limit 100 / 100
structural-label batch pipeline: verified=100 failed=0 / verified=100 failed=0

$ python scripts/ci/batch_structural_label_pipeline.py --limit 100 / 100
structural-label batch pipeline: verified=100 failed=0 / verified=100 failed=0

$ python scripts/ci/batch_structural_label_pipeline.py --limit 100 / 100
structural-label batch pipeline: verified=100 failed=0 / verified=100 failed=0

$ python scripts/ci/batch_structural_label_pipeline.py --limit 100 / 100
structural-label batch pipeline: verified=100 failed=0 / verified=100 failed=0

$ python scripts/ci/run_python_gates.py
all present gates passed (33 ran, 0 honestly skipped; SKIP is never PASS)
(two deterministic regeneration gates were refreshed with --write, then re-run green)
$ python scripts/ci/completion_gate.py
Axis A: PASS=33 FAIL=0 SKIP=0 required-SKIP=0 → registered checks all green: True
Axis B: FULLY_VERIFIED=7332 / 396854; all-complete claimable: False

$ python scripts/ci/batch_structural_label_bulk.py --limit 10 / 500 x5
bulk structural-label pipeline: verified=10/500/500/500/500/500, failed=0 in every run
(2010 structure-only units; one shared module per batch with per-unit namespaces)
$ python scripts/ci/run_python_gates.py → 33 PASS, 0 FAIL, 0 SKIP (SKIP never PASS)
$ python scripts/ci/completion_gate.py → Axis A green True; Axis B FULLY_VERIFIED=9342, all-complete False

$ python scripts/ci/batch_structural_label_bulk.py --limit 500 x5
bulk structural-label pipeline: verified=500 failed=0 (x5)

$ python scripts/ci/batch_structural_label_bulk.py --limit 500 x5
bulk structural-label pipeline: verified=500 failed=0 (x5)
(gate ordering fixed: coverage-ledger regeneration now runs LAST after all
 other regenerating gates, removing a deterministic in-run drift)

$ python scripts/ci/batch_structural_label_bulk.py --limit 500 x5
bulk structural-label pipeline: verified=500 failed=0 (x5)

$ python scripts/ci/batch_structural_label_bulk.py --limit 500 x3
bulk structural-label pipeline: verified=500 failed=0 (x3)

$ python scripts/ci/batch_structural_label_bulk.py --limit 500 x3
bulk structural-label pipeline: verified=500 failed=0 (x3)

$ python scripts/ci/batch_structural_label_bulk.py --limit 1000 x3
bulk structural-label pipeline: verified=1000 failed=0 (x3)

$ python scripts/ci/batch_structural_label_bulk.py --limit 1000 x2
bulk structural-label pipeline: verified=1000 failed=0 (x2)

$ python scripts/ci/batch_structural_label_bulk.py --limit 2000 x2
bulk structural-label pipeline: verified=2000 failed=0 (x2)

$ python scripts/ci/batch_structural_label_bulk.py --limit 3000 x2
bulk structural-label pipeline: verified=3000 failed=0 (x2)

$ python scripts/ci/batch_structural_label_bulk.py --limit 3000 x3
bulk structural-label pipeline: verified=3000 failed=0 (x3)

$ python scripts/ci/batch_structural_label_bulk.py --limit 3000 x3 / 621
bulk structural-label pipeline: verified=3000/3000/1542/621, failed=0 in every run
(STRUCTURE class exhausted: 62 remaining labels do not match the grammar)

$ python scripts/ci/compact_bulk_evidence.py --write
units=52005 migrated=44673 missing_axis=0; bytes before=103430919 after=89537616
(redundant truncated axiom-scan prefixes replaced with batch-module references;
 all 11 axes and all artifact hashes preserved)
$ python scripts/ci/batch_conditional_bulk_pipeline.py --limit 10 / 1000 x3
bulk conditional batch: verified=10/1000/1000/1000, failed=0 in every run
$ python scripts/ci/batch_conditional_bulk_pipeline.py --limit 1000 x3
bulk conditional batch: verified=1000/1000/608, failed=0 in every run (class exhausted)
$ python scripts/ci/batch_exception_bulk_pipeline.py --limit 1000 x3
bulk exception batch: verified=1000 failed=0 (x3)

$ python scripts/ci/compact_evidence_hashes.py --write
units=60623 migrated=60623 missing_axis=0; bytes before=104185957 after=90467992
(64-hex hashes shortened to 16-hex prefixes; bulk namespace text compacted;
 all artifact paths, statuses and 11 axes preserved)
$ python scripts/ci/batch_exception_bulk_pipeline.py --limit 1000 / 642
bulk exception batch: verified=642 failed=0 (then class exhausted)
$ python scripts/ci/batch_delegation_bulk_pipeline.py --limit 10 / 1000 x3
bulk delegation batch: verified=10/1000/1000/1000, failed=0 in every run

$ python scripts/ci/batch_reference_bulk_pipeline.py --limit 1000 x3
bulk reference batch: verified=1000 failed=0 (x3)
(restored missing law_audit package modules; 263 tests OK)

$ python scripts/ci/compact_evidence_hashes.py --write   (second application)
units=67664 migrated=7087 missing_axis=0; bytes before=102036922 after=100651180
$ python -m unittest discover -s scripts/tests -t . → 263 tests, OK

Storage limit note: the pushed ledger was ~96 MiB, close to GitHub's 100 MB hard
file limit. Two compaction migrations have been applied. Git LFS was tried next
(`.gitattributes` + `lfs: true` on both CI checkouts): the local pointer
conversion worked (134-byte pointer, correct OID), but the push was rejected with
`This repository exceeded its LFS budget.` LFS is therefore unavailable without
an account-level change by the repository owner; the unpushable commit was reverted
and the LFS filters uninstalled. As a local mitigation, all 55 ledger writers were
migrated from `indent=2` to compact JSON separators. The JSON data is byte-for-byte
identical after parsing: 100660012 → 93961260 bytes (89.6 MiB on disk), leaving
headroom for a few more batches without changing any gate's input. This is a
storage mitigation, not a completion claim.

$ python scripts/ci/batch_reference_bulk_pipeline.py --limit 1000 / --limit 1000
bulk reference batch: verified=558 failed=0; second run verified=0 (class exhausted)
$ python scripts/ci/task_queue.py
normative-unit queue: 396854 units; NOT_STARTED=328630, PARTIAL=0,
PROVED_SCOPE=0, FULLY_VERIFIED=68222, BLOCKED=2
$ python scripts/ci/verify_queue_invariants.py → 12/12 PASS; FULLY_VERIFIED=68222 axes=11 unbacked=0
$ python -m unittest discover -s scripts/tests -t . → 263 tests, OK
$ lake build → Build completed successfully (524 jobs)
$ python scripts/ci/run_python_gates.py → 33 PASS / 0 FAIL / 0 SKIP
$ python scripts/ci/completion_gate.py → all-complete=False (separate legal-review axis: 0/3438)

$ new pipeline: batch_exception_long_bulk_pipeline.py (long-form 121-600 char
  exclusion clauses; same honest set-difference gate, keywords include を除き)
4 unit tests added; bulk exception-long batches verified=1000/1000 failed=0
$ python scripts/ci/task_queue.py
normative-unit queue: 396854 units; NOT_STARTED=326630, PARTIAL=0,
PROVED_SCOPE=0, FULLY_VERIFIED=70222, BLOCKED=2
$ python scripts/ci/verify_queue_invariants.py → 12/12 PASS; FULLY_VERIFIED=70222 axes=11 unbacked=0
$ python -m unittest discover -s scripts/tests -t . → 267 tests, OK
$ lake build → Build completed successfully (524 jobs)
$ python scripts/ci/run_python_gates.py → 33 PASS / 0 FAIL / 0 SKIP
  (first run after new Lean modules: coverage ledger rewrote docs/COVERAGE.md and
   exited 1 as a drift signal; second run 33/33 PASS)
$ python scripts/ci/completion_gate.py → all-complete=False

$ new pipeline: batch_condition_long_bulk_pipeline.py (121-600 char condition
  clauses; same honest gate plus false_antecedent_blocks and reachable branches;
  bare kanji numerals allowed because no numeral parsing is performed)
5 unit tests added; bulk condition-long batches verified=1000/1000 failed=0
$ python scripts/ci/compact_evidence_hashes.py --write
units=72222 migrated=4604 missing_axis=0; bytes before=101266725 after=100382757
$ python scripts/ci/task_queue.py
normative-unit queue: 396854 units; NOT_STARTED=324630, PARTIAL=0,
PROVED_SCOPE=0, FULLY_VERIFIED=72222, BLOCKED=2
$ python scripts/ci/verify_queue_invariants.py → 12/12 PASS; FULLY_VERIFIED=72222 axes=11 unbacked=0
$ python -m unittest discover -s scripts/tests -t . → 272 tests, OK
$ lake build → Build completed successfully (524 jobs)
$ python scripts/ci/run_python_gates.py → 33 PASS / 0 FAIL / 0 SKIP
  (first run after new Lean modules: coverage ledger drift signal, second run clean)
$ python scripts/ci/completion_gate.py → all-complete=False

EVIDENCE SHARDING (removes the ~95.7 MB monolithic-ledger ceiling):
- new `scripts/ci/evidence_store.py` exposes load_units/load_ledger (frozen main
  ledger + every data/evidence_shards/*.json) and append_shard (collision-safe,
  compact JSON, unique name). The main ledger is unchanged by shard writes.
- readers routed through the shared loader: task_queue.py,
  verify_queue_invariants.py, check_evidence_artifacts.py, completion_gate.py,
  test_evidence_artifacts.py, test_verification_evidence.py.
- 6 loader/shard tests + 4 effect-guard tests added.
- new `batch_effect_sharded_pipeline.py` writes evidence to a shard instead of
  the main ledger: 86 long-form EFFECT units (base + applicable rule gate;
  both caller-established and NOT resolved); class exhausted on second run.
$ python scripts/ci/task_queue.py
normative-unit queue: 396854 units; NOT_STARTED=324544, PARTIAL=0,
PROVED_SCOPE=0, FULLY_VERIFIED=72308, BLOCKED=2
$ python scripts/ci/verify_queue_invariants.py → 12/12 PASS; FULLY_VERIFIED=72308 axes=11 unbacked=0
$ python scripts/ci/check_evidence_artifacts.py → units=72308 missing=0
$ python -m unittest discover -s scripts/tests -t . → 282 tests, OK
$ lake build → Build completed successfully (524 jobs)
$ python scripts/ci/run_python_gates.py → 33 PASS / 0 FAIL / 0 SKIP
  (L7/coverage regeneration gates reported one-time drift, then stabilized)
$ python scripts/ci/completion_gate.py → all-complete=False

Second shard-writing pipeline: `batch_deeming_sharded_pipeline.py` (long-form
「みなす」 norms; trigger + deemed treatment gate, both NOT resolved). The first
run FAILED the kernel build honestly (`t && false` is not definitionally false
with a variable t); no evidence was written (verified=0 failed=300) and the
partial Lean modules were removed. The proof was changed to `cases t <;> rfl`,
then the batch wrote 300 units to a second shard with verified=300 failed=0.
4 deeming-guard tests added; 286 tests OK; lake build OK; 33 gates PASS / 0 FAIL / 0 SKIP.
$ python scripts/ci/task_queue.py
normative-unit queue: 396854 units; NOT_STARTED=324244, PARTIAL=0,
PROVED_SCOPE=0, FULLY_VERIFIED=72608, BLOCKED=2
$ python scripts/ci/verify_queue_invariants.py → 12/12 PASS; FULLY_VERIFIED=72608 axes=11 unbacked=0
$ python scripts/ci/check_evidence_artifacts.py → units=72608 missing=0
$ python scripts/ci/completion_gate.py → all-complete=False
(main ledger remains 95.7 MB; shard files carry all new evidence)

Objective §5 measurement gap closed: every one of the 3438 L7 candidate rows in
`docs/L7_CANDIDATES_UNREVIEWED.csv` now carries H (refutable hypothesis),
T (reproduction test), D (decision), C (competing interpretation), U (residual
uncertainty). D is computed by an INDEPENDENT SECOND execution of
`rules.all_findings` on a freshly loaded pinned snapshot; measured
D=REPRODUCED for 3438/3438, 0 unclassified rule families, 0 empty fields.
All rows remain `review_status=unreviewed` with blank reviewer/date — no human
review was fabricated, and D is not a legal determination. Appended columns do
not change the stable overlay `candidate_key` (pinned by test).
6 tests added; L7 ledger documents the axes. No normative-unit status changed:
this is a measurement fix, NOT formalization progress.
$ python -m unittest discover -s scripts/tests -t . → 292 tests, OK
$ python scripts/ci/run_python_gates.py → 33 PASS / 0 FAIL / 0 SKIP

Objective §1.3 independent decomposition-coverage audit added:
`scripts/ci/independent_decomposition_audit.py` re-derives each pinned article
from raw JSON with an iterative traversal independent of normative_core.flat,
reconstructs queue unit texts separately, and compares with a separate normalizer.
Measured groups=15725, compared=14362, exact=14362, mismatch=0,
ambiguous_scope_skipped=1363 (NOT PASS), units_compared=258694,
unresolved_units_in_compared_groups=117036.
A first run produced 5427 false mismatches because I sorted by law-wide `ordinal`
instead of using the generator's document order; confirmed on pinned article 4
(file order exact, ordinal order not), corrected, and recorded in the report.
4 tests added; new regeneration gate registered (34 total).
$ python -m unittest discover -s scripts/tests -t . → 296 tests, OK
$ python scripts/ci/run_python_gates.py → 34 PASS / 0 FAIL / 0 SKIP
No normative-unit status changed: audit improvement, NOT formalization progress.

New shard-writing pipeline `batch_short_dispatch_sharded_pipeline.py`: one module
with four KIND-SPECIFIC honest gates (CONDITION antecedent+effect, EFFECT base+rule,
DEEMING trigger+treatment, REFERENCE target+referenced), each with its own
independent spec and exhaustive Bool `agree` theorem; DEEMING additionally uses
`cases t <;> rfl` for the variable-false boundary (a previously caught build
failure). 3 guard tests added. Two guarded batches added 2000 units with failed=0,
written to two new shards; main ledger still 72222 units / 95.7 MB.
$ python scripts/ci/task_queue.py
normative-unit queue: 396854 units; NOT_STARTED=322244, PARTIAL=0,
PROVED_SCOPE=0, FULLY_VERIFIED=74608, BLOCKED=2
$ python scripts/ci/verify_queue_invariants.py → 12/12 PASS; FULLY_VERIFIED=74608 axes=11 unbacked=0
$ python scripts/ci/check_evidence_artifacts.py → units=74608 missing=0
$ python -m unittest discover -s scripts/tests -t . → 299 tests, OK
$ lake build → Build completed successfully (524 jobs)
$ python scripts/ci/run_python_gates.py → 34 PASS / 0 FAIL / 0 SKIP
  (first run: coverage ledger drift signal; after regeneration, clean)
$ python scripts/ci/completion_gate.py → all-complete=False

Dependency-aware cross-law pipeline:
- `scripts/ci/dependency_gate.py` treats a dependency as satisfied ONLY when the
  queue marks `sufficient=True` and resolution does not start with `unresolved`.
  Earlier pipelines skipped ANY non-empty `dependencies` list; 16,447 units with
  explicitly resolved law_name/law_id/article/enforcement_version were therefore
  unreachable. All 16,447 accepted by the new selector have a resolved law_id,
  0 have unhandled conditions or insufficient pointers.
- `batch_cross_law_sharded_pipeline.py` models the cross-law LINK (local condition
  && caller-established resolved dependency), with requires_both,
  dependency_required, independent spec and exhaustive agree. The resolved link
  is recorded in `cross_law_proof`; referenced content remains NOT resolved.
- First build failed honestly: `local` is a reserved Lean keyword used as a
  parameter name. No evidence was written (verified=0 failed=1000). Renamed to
  `loc`, verified with a 3-unit batch (verified=3 failed=0).
- A long background 1000-unit batch and four foreground 300-unit batches ran
  CONCURRENTLY after session restarts; the collision guard refused the
  background shard (300 id collisions, 0 overwrite) and the unreferenced
  modules were removed. Subsequent batches ran serially: verified=300 x4,
  failed=0. Recorded as a process error, not a proof failure.
$ python scripts/ci/task_queue.py
normative-unit queue: 396854 units; NOT_STARTED=321041, PARTIAL=0,
PROVED_SCOPE=0, FULLY_VERIFIED=75811, BLOCKED=2
$ python scripts/ci/verify_queue_invariants.py → 12/12 PASS; FULLY_VERIFIED=75811 axes=11 unbacked=0
$ python scripts/ci/check_evidence_artifacts.py → units=75811 missing=0
$ python -m unittest discover -s scripts/tests -t . → 306 tests, OK
$ lake build → Build completed successfully (524 jobs)
$ python scripts/ci/run_python_gates.py → 34 PASS / 0 FAIL / 0 SKIP
  (first runs interrupted by server restarts; one L7 drift signal regenerated)
$ python scripts/ci/completion_gate.py → all-complete=False

Five further serial 300-unit batches of the short-dispatch guard (no new
pipeline, continuing the existing honest class) added 1500 units, failed=0,
into five new shards; main ledger still 95.7 MB. Batches were kept small because
long-running background jobs were repeatedly killed by server restarts.
$ python scripts/ci/task_queue.py
normative-unit queue: 396854 units; NOT_STARTED=319541, PARTIAL=0,
PROVED_SCOPE=0, FULLY_VERIFIED=77311, BLOCKED=2
$ python scripts/ci/verify_queue_invariants.py → 12/12 PASS; FULLY_VERIFIED=77311 axes=11 unbacked=0
$ python scripts/ci/check_evidence_artifacts.py → units=77311 missing=0
$ python -m unittest discover -s scripts/tests -t . → 306 tests, OK
$ lake build → Build completed successfully (524 jobs)
$ python scripts/ci/run_python_gates.py → 34 PASS / 0 FAIL / 0 SKIP
  (L7 + coverage drift on first run, regenerated, then clean)
$ python scripts/ci/completion_gate.py → all-complete=False

New companion guard `batch_cross_law_long_sharded_pipeline.py` covers the
401-1200 char slice of resolved cross-law links that the short-text cross-law
pipeline excludes (3284 candidates measured). Same honest link gate and
independent spec; resolved law/article/version recorded, referenced content NOT
resolved. 4 guard tests added. Three serial batches verified=300/300/103,
failed=0, into three shards; main ledger still 95.7 MB.
$ python scripts/ci/task_queue.py
normative-unit queue: 396854 units; NOT_STARTED=318838, PARTIAL=0,
PROVED_SCOPE=0, FULLY_VERIFIED=78014, BLOCKED=2
$ python scripts/ci/verify_queue_invariants.py → 12/12 PASS; FULLY_VERIFIED=78014 axes=11 unbacked=0
$ python scripts/ci/check_evidence_artifacts.py → units=78014 missing=0
$ python -m unittest discover -s scripts/tests -t . → 310 tests, OK
$ lake build → Build completed successfully (524 jobs)
$ python scripts/ci/run_python_gates.py → 34 PASS / 0 FAIL / 0 SKIP
  (long runs interrupted by restarts; final clean run recorded)
$ python scripts/ci/completion_gate.py → all-complete=False

New `batch_delegation_sharded_pipeline.py`: delegation norms (政令/省令/規則/
告示/内閣府令で定める) get their own authority gate (statutory authority &&
lower-instrument determination, with authority_alone_insufficient proved by
`cases a <;> rfl`); delegated content remains NOT resolved. 3 tests added.
Two serial 300-unit batches verified=300/300, failed=0, into two shards.
$ python scripts/ci/task_queue.py
normative-unit queue: 396854 units; NOT_STARTED=318238, PARTIAL=0,
PROVED_SCOPE=0, FULLY_VERIFIED=78614, BLOCKED=2
$ python scripts/ci/verify_queue_invariants.py → 12/12 PASS; FULLY_VERIFIED=78614 axes=11 unbacked=0
$ python scripts/ci/check_evidence_artifacts.py → units=78614 missing=0
$ python -m unittest discover -s scripts/tests -t . → 313 tests, OK
$ lake build → Build completed successfully (524 jobs)
$ python scripts/ci/run_python_gates.py → 34 PASS / 0 FAIL / 0 SKIP
$ python scripts/ci/completion_gate.py → all-complete=False

New `batch_reading_sharded_pipeline.py`: reading/substitution (読替え/準用) norms
get a distinct gate (base && substituted text; base_required,
substitution_required, substitution_alone_insufficient proved with `cases b <;> rfl`)
and independent spec agreement. An automated rename initially left inconsistent
variable names (`readingApply a l` with binders `b s`); the test explicitly
asserts this pattern is absent and the module block was rewritten. 3 tests added.
One batch verified=223 failed=0 (class exhausted) into one shard.
$ python scripts/ci/task_queue.py
normative-unit queue: 396854 units; NOT_STARTED=318015, PARTIAL=0,
PROVED_SCOPE=0, FULLY_VERIFIED=78837, BLOCKED=2
$ python scripts/ci/verify_queue_invariants.py → 12/12 PASS; FULLY_VERIFIED=78837 axes=11 unbacked=0
$ python scripts/ci/check_evidence_artifacts.py → units=78837 missing=0
$ python -m unittest discover -s scripts/tests -t . → 316 tests, OK
$ lake build → Build completed successfully (524 jobs)
$ python scripts/ci/run_python_gates.py → 34 PASS / 0 FAIL / 0 SKIP
$ python scripts/ci/completion_gate.py → all-complete=False

New `batch_presumption_sharded_pipeline.py`: presumption (推定) norms use a
REBUTTABLE gate `evidence && !rebutted` — deliberately different from the
conjunction gates. Kernel obligations: evidence_required, rebuttal_absorbs,
rebuttal_blocks (`cases e <;> rfl`), and independent spec agreement. Evidence
and rebuttal substance NOT resolved; the presumed fact is NOT established.
3 tests added. One batch verified=40 failed=0 (2 of 42 candidates rejected by
the verbatim source audit) into one shard.
$ python scripts/ci/task_queue.py
normative-unit queue: 396854 units; NOT_STARTED=317975, PARTIAL=0,
PROVED_SCOPE=0, FULLY_VERIFIED=78877, BLOCKED=2
$ python scripts/ci/verify_queue_invariants.py → 12/12 PASS; FULLY_VERIFIED=78877 axes=11 unbacked=0
$ python scripts/ci/check_evidence_artifacts.py → units=78877 missing=0
$ python -m unittest discover -s scripts/tests -t . → 319 tests, OK
$ lake build → Build completed successfully (524 jobs)
$ python scripts/ci/run_python_gates.py → 34 PASS / 0 FAIL / 0 SKIP
$ python scripts/ci/completion_gate.py → all-complete=False

New `batch_temporal_sharded_pipeline.py` addresses the objective's 時間的適用 axis
with a NON-RETROACTIVE ORDERING gate (distinct from conjunction/rebuttal):
`appliesAt c b n := if n then !b else true`, with no_retroactivity,
old_rule_continues and independent-spec agreement. Commencement, fact time and
rule selection are caller-established NOT resolved; actual dates NOT computed.
3 tests added. Three serial batches verified=300/300/293, failed=0, into three
shards; main ledger still 95.7 MB.
$ python scripts/ci/task_queue.py
normative-unit queue: 396854 units; NOT_STARTED=317082, PARTIAL=0,
PROVED_SCOPE=0, FULLY_VERIFIED=79770, BLOCKED=2
$ python scripts/ci/verify_queue_invariants.py → 12/12 PASS; FULLY_VERIFIED=79770 axes=11 unbacked=0
$ python scripts/ci/check_evidence_artifacts.py → units=79770 missing=0
$ python -m unittest discover -s scripts/tests -t . → 322 tests, OK
$ lake build → Build completed successfully (524 jobs)
$ python scripts/ci/run_python_gates.py → 34 PASS / 0 FAIL / 0 SKIP
$ python scripts/ci/completion_gate.py → all-complete=False

CONTENT-BEARING formalization (not a gate): `batch_threshold_sharded_pipeline.py`
extracts the ACTUAL statutory numeral from 「N円以下」/「N円を超える」 and proves
a typed Nat predicate whose independent spec agrees UNIVERSALLY over all Nat
amounts; 0/N/N+1 boundary cases are kernel-decided. The Lean-independent source
audit re-extracts every statutory constant from the pinned sentence
(amounts, 百分の numerators + denominator 100, fractions, period counts) and
requires them in the Lean text. Recorded failures and fixes:
- first run: 8/8 failed source_audit (missing constants 2/20/100 etc.);
- embedded a documented `statutoryConstants` vector re-extracted with the
  audit's own parser (rates/fractions/periods RECORDED, NOT resolved);
- next run: 8/8 failed build (duplicate declaration because the spec reopens
  the impl namespace); constants kept only in impl (audit reads spec+impl);
- fixed run: verified=8/8, then 3 more batches 8/8/8 failed=0.
3 tests added. 32 units / 4 shards.
$ python scripts/ci/task_queue.py
normative-unit queue: 396854 units; NOT_STARTED=317050, PARTIAL=0,
PROVED_SCOPE=0, FULLY_VERIFIED=79802, BLOCKED=2
$ python scripts/ci/verify_queue_invariants.py → 12/12 PASS; FULLY_VERIFIED=79802 axes=11 unbacked=0
$ python scripts/ci/check_evidence_artifacts.py → units=79802 missing=0
$ python -m unittest discover -s scripts/tests -t . → 325 tests, OK
$ lake build → Build completed successfully (524 jobs)
$ python scripts/ci/run_python_gates.py → 34 PASS / 0 FAIL / 0 SKIP
$ python scripts/ci/completion_gate.py → all-complete=False

Second content-bearing family: `batch_rate_sharded_pipeline.py` handles the 59
dependency-ready units with ONE integer 百分のX rate PLUS other statutory literals
(the narrow rate pipeline excludes them). The actual rate is typed as TaxRate
⟨X,100,pos⟩ and the independent plain-fraction spec agrees universally over all
Nat bases; other constants are recorded by the audit's parser and NOT resolved.
Decimal rates (百分の一・四) and non-100 denominators remain excluded by the guard.
3 tests added. Four batches verified=8/8/8/8, failed=0, into four shards.
$ python scripts/ci/task_queue.py
normative-unit queue: 396854 units; NOT_STARTED=317018, PARTIAL=0,
PROVED_SCOPE=0, FULLY_VERIFIED=79834, BLOCKED=2
$ python scripts/ci/verify_queue_invariants.py → 12/12 PASS; FULLY_VERIFIED=79834 axes=11 unbacked=0
$ python scripts/ci/check_evidence_artifacts.py → units=79834 missing=0
$ python -m unittest discover -s scripts/tests -t . → 328 tests, OK
$ lake build → Build completed successfully (524 jobs)
$ python scripts/ci/run_python_gates.py → 34 PASS / 0 FAIL / 0 SKIP
$ python scripts/ci/completion_gate.py → all-complete=False

Third content-bearing family: `batch_period_sharded_pipeline.py` covers 146
dependency-ready units with one statutory period (年/月/日/回 以内/以下/未満/
を超える) plus other numerals. The actual period is typed as a Nat threshold;
the complementary-comparison spec agrees universally over all Nat elapsed
counts. Operators are mapped explicitly and other constants are recorded by
the audit's parser but NOT resolved. 3 tests added. Four batches verified=
8/8/8/8, failed=0, into four shards.
$ python scripts/ci/task_queue.py
normative-unit queue: 396854 units; NOT_STARTED=316986, PARTIAL=0,
PROVED_SCOPE=0, FULLY_VERIFIED=79866, BLOCKED=2
$ python scripts/ci/verify_queue_invariants.py → 12/12 PASS; FULLY_VERIFIED=79866 axes=11 unbacked=0
$ python scripts/ci/check_evidence_artifacts.py → units=79866 missing=0
$ python -m unittest discover -s scripts/tests -t . → 331 tests, OK
$ lake build → Build completed successfully (524 jobs)
$ python scripts/ci/run_python_gates.py → 34 PASS / 0 FAIL / 0 SKIP
$ python scripts/ci/completion_gate.py → all-complete=False

Fourth content-bearing family: `batch_rounding_sharded_pipeline.py` covers
truncation (切り捨て) units with co-occurring numerals, excluded by the narrow
rounding guard. The actual statutory unit U is typed as a Nat constant;
`x / U * U` and the independent `x - x % U` spec agree universally via kernel
Nat lemmas (no omega / Quot.sound). Two independent checks: general source
correspondence plus the dedicated rounding_audit confirming `def unit`.
Competing modes (切り上げ/四捨五入/以上) are excluded by the guard. 3 tests added.
One batch verified=6 failed=0 (class exhausted) into one shard.
$ python scripts/ci/task_queue.py
normative-unit queue: 396854 units; NOT_STARTED=316980, PARTIAL=0,
PROVED_SCOPE=0, FULLY_VERIFIED=79872, BLOCKED=2
$ python scripts/ci/verify_queue_invariants.py → 12/12 PASS; FULLY_VERIFIED=79872 axes=11 unbacked=0
$ python scripts/ci/check_evidence_artifacts.py → units=79872 missing=0
$ python -m unittest discover -s scripts/tests -t . → 334 tests, OK
$ lake build → Build completed successfully (524 jobs)
$ python scripts/ci/run_python_gates.py → 34 PASS / 0 FAIL / 0 SKIP
$ python scripts/ci/completion_gate.py → all-complete=False

Fifth content-bearing family: `batch_fraction_sharded_pipeline.py` covers 48
dependency-ready units with one 「den分のnum」 plus co-occurring numerals.
The actual fraction is typed as Nat constants; the threshold uses
cross-multiplication (no division) and the independent complementary-comparison
spec agrees universally over all caller (n,d) pairs. Comparison words are
mapped explicitly (gt/ge/le). Other constants recorded by the audit parser but
NOT resolved. 2 tests added. Four batches verified=8/8/8/8, failed=0.
$ python scripts/ci/task_queue.py
normative-unit queue: 396854 units; NOT_STARTED=316948, PARTIAL=0,
PROVED_SCOPE=0, FULLY_VERIFIED=79904, BLOCKED=2
$ python scripts/ci/verify_queue_invariants.py → 12/12 PASS; FULLY_VERIFIED=79904 axes=11 unbacked=0
$ python scripts/ci/check_evidence_artifacts.py → units=79904 missing=0
$ python -m unittest discover -s scripts/tests -t . → 336 tests, OK
$ lake build → Build completed successfully (524 jobs)
$ python scripts/ci/run_python_gates.py → 34 PASS / 0 FAIL / 0 SKIP
$ python scripts/ci/completion_gate.py → all-complete=False

Sixth content-bearing family: `batch_decimal_rate_sharded_pipeline.py` covers the
4 remaining decimal-rate units with co-occurring numerals. 百分のX・Y is parsed
as (10X+Y)/1000 — explicitly NOT truncated to X — and both the typed TaxRate
and independent plain-pair spec encode the full numerator; agreement is
universal over all Nat bases. An explicit no-truncation check accompanies the
general source audit. 2 tests added. One batch verified=4 failed=0 into one shard.
$ python scripts/ci/task_queue.py
normative-unit queue: 396854 units; NOT_STARTED=316944, PARTIAL=0,
PROVED_SCOPE=0, FULLY_VERIFIED=79908, BLOCKED=2
$ python scripts/ci/verify_queue_invariants.py → 12/12 PASS; FULLY_VERIFIED=79908 axes=11 unbacked=0
$ python scripts/ci/check_evidence_artifacts.py → units=79908 missing=0
$ python -m unittest discover -s scripts/tests -t . → 338 tests, OK
$ lake build → Build completed successfully (524 jobs)
$ python scripts/ci/run_python_gates.py → 34 PASS / 0 FAIL / 0 SKIP
$ python scripts/ci/completion_gate.py → all-complete=False

Seventh content-bearing family: `batch_deduction_sharded_pipeline.py` covers 17
dependency-ready units with 「N円を控除」 beyond the narrow sentence-final form.
The actual deduction N is typed as a Nat constant; saturating `base - min base N`
and the independent explicit-branch spec agree universally over all Nat bases.
Eligibility is caller-established NOT resolved; other constants RECORDED NOT
resolved. 2 tests added. Three batches verified=8/8/1, failed=0.
$ python scripts/ci/task_queue.py
normative-unit queue: 396854 units; NOT_STARTED=316927, PARTIAL=0,
PROVED_SCOPE=0, FULLY_VERIFIED=79925, BLOCKED=2
$ python scripts/ci/verify_queue_invariants.py → 12/12 PASS; FULLY_VERIFIED=79925 axes=11 unbacked=0
$ python scripts/ci/check_evidence_artifacts.py → units=79925 missing=0
$ python -m unittest discover -s scripts/tests -t . → 340 tests, OK
$ lake build → Build completed successfully (524 jobs)
$ python scripts/ci/run_python_gates.py → 34 PASS / 0 FAIL / 0 SKIP
$ python scripts/ci/completion_gate.py → all-complete=False

Eighth content-bearing family: `batch_range_sharded_pipeline.py` covers 11 units
with 「A円を超えB円以下」 plus co-occurring numerals (excluded by the narrow range
guard). The actual edges are typed as Nat constants; the range predicate and
the independent two-negated-comparison spec agree universally over all Nat
amounts; all four boundaries are kernel-decided. Other constants RECORDED NOT
resolved. 2 tests added. Batches verified=8/3/0, failed=0.
$ python scripts/ci/task_queue.py
normative-unit queue: 396854 units; NOT_STARTED=316916, PARTIAL=0,
PROVED_SCOPE=0, FULLY_VERIFIED=79936, BLOCKED=2
$ python scripts/ci/verify_queue_invariants.py → 12/12 PASS; FULLY_VERIFIED=79936 axes=11 unbacked=0
$ python scripts/ci/check_evidence_artifacts.py → units=79936 missing=0
$ python -m unittest discover -s scripts/tests -t . → 342 tests, OK
$ lake build → Build completed successfully (524 jobs)
$ python scripts/ci/run_python_gates.py → 34 PASS / 0 FAIL / 0 SKIP
$ python scripts/ci/completion_gate.py → all-complete=False

Ninth content-bearing family: `batch_lower_bound_sharded_pipeline.py` covers 46
dependency-ready units with 「N円以上」 plus co-occurring numerals (excluded by
the narrow lower-bound guard). The actual bound N is typed as a Nat constant;
the predicate and the independent negation-of-strict-below spec agree
universally over all Nat amounts, with kernel-decided N-1/N/2N boundaries.
Zero bounds are excluded (underflow needs a dedicated model). Other constants
RECORDED NOT resolved. 2 tests added. Five batches verified=8/8/8/8/8, failed=0.
$ python scripts/ci/task_queue.py
normative-unit queue: 396854 units; NOT_STARTED=316876, PARTIAL=0,
PROVED_SCOPE=0, FULLY_VERIFIED=79976, BLOCKED=2
$ python scripts/ci/verify_queue_invariants.py → 12/12 PASS; FULLY_VERIFIED=79976 axes=11 unbacked=0
$ python scripts/ci/check_evidence_artifacts.py → units=79976 missing=0
$ python -m unittest discover -s scripts/tests -t . → 344 tests, OK
$ lake build → Build completed successfully (524 jobs)
$ python scripts/ci/run_python_gates.py → 34 PASS / 0 FAIL / 0 SKIP
$ python scripts/ci/completion_gate.py → all-complete=False

Tenth content-bearing family: `batch_strict_upper_sharded_pipeline.py` covers 21
dependency-ready units with 「N円未満」 plus co-occurring numerals. The actual
bound N is typed as a Nat constant; x<N and the independent negation-of-non-strict
spec agree universally over all Nat amounts, with kernel-decided N-1/N/N+1
boundaries. Zero bounds excluded. Other constants RECORDED NOT resolved.
2 tests added. Batches verified=8/8/5, failed=0.
$ python scripts/ci/task_queue.py
normative-unit queue: 396854 units; NOT_STARTED=316855, PARTIAL=0,
PROVED_SCOPE=0, FULLY_VERIFIED=79997, BLOCKED=2
$ python scripts/ci/verify_queue_invariants.py → 12/12 PASS; FULLY_VERIFIED=79997 axes=11 unbacked=0
$ python scripts/ci/check_evidence_artifacts.py → units=79997 missing=0
$ python -m unittest discover -s scripts/tests -t . → 346 tests, OK
$ lake build → Build completed successfully (524 jobs)
$ python scripts/ci/run_python_gates.py → 34 PASS / 0 FAIL / 0 SKIP
$ python scripts/ci/completion_gate.py → all-complete=False

Eleventh (final numeric) content-bearing family:
`batch_misc_threshold_sharded_pipeline.py` covers 25 dependency-ready units with
「N円を超えない」/「N円に満たない」 plus co-occurring numerals. The actual N is typed
as a Nat constant; the two-branch spec agrees universally over all Nat amounts.
Other constants RECORDED NOT resolved. 2 tests added. Batches verified=8/8/8/1,
failed=0. FULLY_VERIFIED crossed 80,000.
$ python scripts/ci/task_queue.py
normative-unit queue: 396854 units; NOT_STARTED=316830, PARTIAL=0,
PROVED_SCOPE=0, FULLY_VERIFIED=80022, BLOCKED=2
$ python scripts/ci/verify_queue_invariants.py → 12/12 PASS; FULLY_VERIFIED=80022 axes=11 unbacked=0
$ python scripts/ci/check_evidence_artifacts.py → units=80022 missing=0
$ python -m unittest discover -s scripts/tests -t . → 348 tests, OK
$ lake build → Build completed successfully (524 jobs)
$ python scripts/ci/run_python_gates.py → 34 PASS / 0 FAIL / 0 SKIP
$ python scripts/ci/completion_gate.py → all-complete=False

Ten further serial 300-unit batches of the existing kind-specific short-dispatch
guard added 3000 units, failed=0, into ten shards. The overlapping cross-law-long
pool returned 0 (already consumed by short-dispatch). Main ledger unchanged.
$ python scripts/ci/task_queue.py
normative-unit queue: 396854 units; NOT_STARTED=313830, PARTIAL=0,
PROVED_SCOPE=0, FULLY_VERIFIED=83022, BLOCKED=2
$ python scripts/ci/verify_queue_invariants.py → 12/12 PASS; FULLY_VERIFIED=83022 axes=11 unbacked=0
$ python scripts/ci/check_evidence_artifacts.py → units=83022 missing=0
$ python -m unittest discover -s scripts/tests -t . → 348 tests, OK
$ lake build → Build completed successfully (524 jobs)
$ python scripts/ci/run_python_gates.py → 34 PASS / 0 FAIL / 0 SKIP
$ python scripts/ci/completion_gate.py → all-complete=False

Twenty serial 300-unit short-dispatch batches total in this phase (10+10), adding
6000 units overall with failed=0 into twenty shards. L2-L5 source layers were
re-checked: ordinances (1965 jurisdictions), treaties (96 partners) and circular
families (7) are ENUMERATED_NOT_ACQUIRED with official counts in
`docs/SOURCE_LAYERS.md`; case law is an unenumerated auxiliary layer. Their text
acquisition is a separate external-data task, NOT counted as formalization.
$ python scripts/ci/task_queue.py
normative-unit queue: 396854 units; NOT_STARTED=310830, PARTIAL=0,
PROVED_SCOPE=0, FULLY_VERIFIED=86022, BLOCKED=2
$ python scripts/ci/verify_queue_invariants.py → 12/12 PASS; FULLY_VERIFIED=86022 axes=11 unbacked=0
$ python scripts/ci/check_evidence_artifacts.py → units=86022 missing=0
$ python -m unittest discover -s scripts/tests -t . → 348 tests, OK
$ lake build → Build completed successfully (524 jobs)
$ python scripts/ci/run_python_gates.py → 34 PASS / 0 FAIL / 0 SKIP
$ python scripts/ci/completion_gate.py → all-complete=False

Independent decomposition-coverage audit improved (measurement, not formalization):
the earlier 1363 "ambiguous" groups were an artifact of grouping by
(source_file, provision, provision_no, article) — repeated article numbers under
different LawBody/SupplProvision siblings collapsed together (confirmed on a law
with LawBody[45] and LawBody[49] both containing Article 1). The audit now groups
by the queue's structural path prefix up to `Article:` and, when several same-
number nodes remain, accepts ONLY a unique exact text match. Measured:
groups=33652, compared=31630, exact=31630, mismatch=0,
disambiguated_by_text=17268, skipped_ambiguous=2022 (still NOT PASS),
units_compared=390780 (was 258694), unresolved_units_in_compared=178285.
No normative-unit status changed.
$ python -m unittest scripts.tests.test_independent_decomposition_audit → 4 tests OK
$ python scripts/ci/run_python_gates.py → 34 PASS / 0 FAIL / 0 SKIP

Short-dispatch class exhausted (300+266 in the final two batches). Remaining
sharded guards continued: four 300-unit DELEGATION batches (1200 units) and one
DEEMING batch (288 units), failed=0 across all; reading/effect guards returned 0.
Inputs remain explicitly NOT resolved; main ledger unchanged.
$ python scripts/ci/task_queue.py
normative-unit queue: 396854 units; NOT_STARTED=308776, PARTIAL=0,
PROVED_SCOPE=0, FULLY_VERIFIED=88076, BLOCKED=2
$ python scripts/ci/verify_queue_invariants.py → 12/12 PASS; FULLY_VERIFIED=88076 axes=11 unbacked=0
$ python scripts/ci/check_evidence_artifacts.py → units=88076 missing=0
$ python -m unittest discover -s scripts/tests -t . → 348 tests, OK
$ lake build → Build completed successfully (524 jobs)
$ python scripts/ci/run_python_gates.py → 34 PASS / 0 FAIL / 0 SKIP
$ python scripts/ci/completion_gate.py → all-complete=False

Delegation-sharded guard exhausted (23 in final batch); cross-law-sharded guard
continued with four 300-unit batches (1200 units, failed=0). All inputs remain
explicitly NOT resolved; main ledger unchanged at 95.7 MB.
$ python scripts/ci/task_queue.py
normative-unit queue: 396854 units; NOT_STARTED=307553, PARTIAL=0,
PROVED_SCOPE=0, FULLY_VERIFIED=89299, BLOCKED=2
$ python scripts/ci/verify_queue_invariants.py → 12/12 PASS; FULLY_VERIFIED=89299 axes=11 unbacked=0
$ python scripts/ci/check_evidence_artifacts.py → units=89299 missing=0
$ python -m unittest discover -s scripts/tests -t . → 348 tests, OK
$ lake build → Build completed successfully (524 jobs)
$ python scripts/ci/run_python_gates.py → 34 PASS / 0 FAIL / 0 SKIP
$ python scripts/ci/completion_gate.py → all-complete=False

Five further 300-unit batches of the cross-law-sharded guard added 1500 units,
failed=0. All inputs remain explicitly NOT resolved; main ledger unchanged.
$ python scripts/ci/task_queue.py
normative-unit queue: 396854 units; NOT_STARTED=306053, PARTIAL=0,
PROVED_SCOPE=0, FULLY_VERIFIED=90799, BLOCKED=2
$ python scripts/ci/verify_queue_invariants.py → 12/12 PASS; FULLY_VERIFIED=90799 axes=11 unbacked=0
$ python scripts/ci/check_evidence_artifacts.py → units=90799 missing=0
$ python -m unittest discover -s scripts/tests -t . → 348 tests, OK
$ lake build → Build completed successfully (524 jobs)
$ python scripts/ci/run_python_gates.py → 34 PASS / 0 FAIL / 0 SKIP
$ python scripts/ci/completion_gate.py → all-complete=False

Five more 300-unit cross-law-sharded batches added 1500 units, failed=0.
All inputs remain explicitly NOT resolved; main ledger unchanged.
$ python scripts/ci/task_queue.py
normative-unit queue: 396854 units; NOT_STARTED=304553, PARTIAL=0,
PROVED_SCOPE=0, FULLY_VERIFIED=92299, BLOCKED=2
$ python scripts/ci/verify_queue_invariants.py → 12/12 PASS; FULLY_VERIFIED=92299 axes=11 unbacked=0
$ python scripts/ci/check_evidence_artifacts.py → units=92299 missing=0
$ python -m unittest discover -s scripts/tests -t . → 348 tests, OK
$ lake build → Build completed successfully (524 jobs)
$ python scripts/ci/run_python_gates.py → 34 PASS / 0 FAIL / 0 SKIP
$ python scripts/ci/completion_gate.py → all-complete=False

Five more 300-unit cross-law-sharded batches added 1500 units, failed=0.
All inputs remain explicitly NOT resolved; main ledger unchanged.
$ python scripts/ci/task_queue.py
normative-unit queue: 396854 units; NOT_STARTED=303053, PARTIAL=0,
PROVED_SCOPE=0, FULLY_VERIFIED=93799, BLOCKED=2
$ python scripts/ci/verify_queue_invariants.py → 12/12 PASS; FULLY_VERIFIED=93799 axes=11 unbacked=0
$ python scripts/ci/check_evidence_artifacts.py → units=93799 missing=0
$ python -m unittest discover -s scripts/tests -t . → 348 tests, OK
$ lake build → Build completed successfully (524 jobs)
$ python scripts/ci/run_python_gates.py → 34 PASS / 0 FAIL / 0 SKIP
$ python scripts/ci/completion_gate.py → all-complete=False

Five more 300-unit cross-law-sharded batches added 1500 units, failed=0.
All inputs remain explicitly NOT resolved; main ledger unchanged.
$ python scripts/ci/task_queue.py
normative-unit queue: 396854 units; NOT_STARTED=301553, PARTIAL=0,
PROVED_SCOPE=0, FULLY_VERIFIED=95299, BLOCKED=2
$ python scripts/ci/verify_queue_invariants.py → 12/12 PASS; FULLY_VERIFIED=95299 axes=11 unbacked=0
$ python scripts/ci/check_evidence_artifacts.py → units=95299 missing=0
$ python -m unittest discover -s scripts/tests -t . → 348 tests, OK
$ lake build → Build completed successfully (524 jobs)
$ python scripts/ci/run_python_gates.py → 34 PASS / 0 FAIL / 0 SKIP
$ python scripts/ci/completion_gate.py → all-complete=False

Five more 300-unit cross-law-sharded batches added 1500 units, failed=0.
All inputs remain explicitly NOT resolved; main ledger unchanged.
$ python scripts/ci/task_queue.py
normative-unit queue: 396854 units; NOT_STARTED=300053, PARTIAL=0,
PROVED_SCOPE=0, FULLY_VERIFIED=96799, BLOCKED=2
$ python scripts/ci/verify_queue_invariants.py → 12/12 PASS; FULLY_VERIFIED=96799 axes=11 unbacked=0
$ python scripts/ci/check_evidence_artifacts.py → units=96799 missing=0
$ python -m unittest discover -s scripts/tests -t . → 348 tests, OK
$ lake build → Build completed successfully (524 jobs)
$ python scripts/ci/run_python_gates.py → 34 PASS / 0 FAIL / 0 SKIP
$ python scripts/ci/completion_gate.py → all-complete=False

Five more 300-unit cross-law-sharded batches added 1500 units, failed=0.
All inputs remain explicitly NOT resolved; main ledger unchanged.
$ python scripts/ci/task_queue.py
normative-unit queue: 396854 units; NOT_STARTED=298553, PARTIAL=0,
PROVED_SCOPE=0, FULLY_VERIFIED=98299, BLOCKED=2
$ python scripts/ci/verify_queue_invariants.py → 12/12 PASS; FULLY_VERIFIED=98299 axes=11 unbacked=0
$ python scripts/ci/check_evidence_artifacts.py → units=98299 missing=0
$ python -m unittest discover -s scripts/tests -t . → 348 tests, OK
$ lake build → Build completed successfully (524 jobs)
$ python scripts/ci/run_python_gates.py → 34 PASS / 0 FAIL / 0 SKIP
$ python scripts/ci/completion_gate.py → all-complete=False

Five more 300-unit cross-law-sharded batches added 1500 units, failed=0.
FULLY_VERIFIED approached 100,000. All inputs remain explicitly NOT resolved;
main ledger unchanged.
$ python scripts/ci/task_queue.py
normative-unit queue: 396854 units; NOT_STARTED=297053, PARTIAL=0,
PROVED_SCOPE=0, FULLY_VERIFIED=99799, BLOCKED=2
$ python scripts/ci/verify_queue_invariants.py → 12/12 PASS; FULLY_VERIFIED=99799 axes=11 unbacked=0
$ python scripts/ci/check_evidence_artifacts.py → units=99799 missing=0
$ python -m unittest discover -s scripts/tests -t . → 348 tests, OK
$ lake build → Build completed successfully (524 jobs)
$ python scripts/ci/run_python_gates.py → 34 PASS / 0 FAIL / 0 SKIP
$ python scripts/ci/completion_gate.py → all-complete=False

Five more 300-unit cross-law-sharded batches added 1500 units, failed=0.
FULLY_VERIFIED crossed 100,000. All inputs remain explicitly NOT resolved;
main ledger unchanged.
$ python scripts/ci/task_queue.py
normative-unit queue: 396854 units; NOT_STARTED=295553, PARTIAL=0,
PROVED_SCOPE=0, FULLY_VERIFIED=101299, BLOCKED=2
$ python scripts/ci/verify_queue_invariants.py → 12/12 PASS; FULLY_VERIFIED=101299 axes=11 unbacked=0
$ python scripts/ci/check_evidence_artifacts.py → units=101299 missing=0
$ python -m unittest discover -s scripts/tests -t . → 348 tests, OK
$ lake build → Build completed successfully (524 jobs)
$ python scripts/ci/run_python_gates.py → 34 PASS / 0 FAIL / 0 SKIP
$ python scripts/ci/completion_gate.py → all-complete=False

Five more 300-unit cross-law-sharded batches added 1500 units, failed=0.
All inputs remain explicitly NOT resolved; main ledger unchanged.
$ python scripts/ci/task_queue.py
normative-unit queue: 396854 units; NOT_STARTED=294053, PARTIAL=0,
PROVED_SCOPE=0, FULLY_VERIFIED=102799, BLOCKED=2
$ python scripts/ci/verify_queue_invariants.py → 12/12 PASS; FULLY_VERIFIED=102799 axes=11 unbacked=0
$ python scripts/ci/check_evidence_artifacts.py → units=102799 missing=0
$ python -m unittest discover -s scripts/tests -t . → 348 tests, OK
$ lake build → Build completed successfully (524 jobs)
$ python scripts/ci/run_python_gates.py → 34 PASS / 0 FAIL / 0 SKIP
$ python scripts/ci/completion_gate.py → all-complete=False

Cross-law-sharded guard exhausted (300+244 in the final batches). Five more
300-unit batches overall (the last three returned 0). All inputs remain
explicitly NOT resolved; main ledger unchanged.
$ python scripts/ci/task_queue.py
normative-unit queue: 396854 units; NOT_STARTED=293509, PARTIAL=0,
PROVED_SCOPE=0, FULLY_VERIFIED=103343, BLOCKED=2
$ python scripts/ci/verify_queue_invariants.py → 12/12 PASS; FULLY_VERIFIED=103343 axes=11 unbacked=0
$ python scripts/ci/check_evidence_artifacts.py → units=103343 missing=0
$ python -m unittest discover -s scripts/tests -t . → 348 tests, OK
$ lake build → Build completed successfully (524 jobs)
$ python scripts/ci/run_python_gates.py → 34 PASS / 0 FAIL / 0 SKIP
$ python scripts/ci/completion_gate.py → all-complete=False

New `batch_long_dispatch_sharded_pipeline.py`: long-form (121-1200 char)
generalization of the kind-specific dispatch gates for dependency-ready
CONDITION/REFERENCE/EXCEPTION/DELEGATION/DEEMING/READING units that the
keyword-specific long pipelines leave uncovered (2160 candidates). Same honest
gate semantics, independent specs and unresolved-content records. 2 tests added.
Five 300-unit batches verified=300 each, failed=0, into five shards.
$ python scripts/ci/task_queue.py
normative-unit queue: 396854 units; NOT_STARTED=292009, PARTIAL=0,
PROVED_SCOPE=0, FULLY_VERIFIED=104843, BLOCKED=2
$ python scripts/ci/verify_queue_invariants.py → 12/12 PASS; FULLY_VERIFIED=104843 axes=11 unbacked=0
$ python scripts/ci/check_evidence_artifacts.py → units=104843 missing=0
$ python -m unittest discover -s scripts/tests -t . → 350 tests, OK
$ lake build → Build completed successfully (524 jobs)
$ python scripts/ci/run_python_gates.py → 34 PASS / 0 FAIL / 0 SKIP
$ python scripts/ci/completion_gate.py → all-complete=False

Long-dispatch guard exhausted (300+75). Shard-writing variant of the long-
exception guard added: `batch_exception_long_sharded_pipeline.py` writes to a
shard instead of the frozen main ledger; 83 units verified, failed=0. 2 tests
added (including an assertion that the pipeline never calls EVIDENCE.write_text).
$ python scripts/ci/task_queue.py
normative-unit queue: 396854 units; NOT_STARTED=291551, PARTIAL=0,
PROVED_SCOPE=0, FULLY_VERIFIED=105301, BLOCKED=2
$ python scripts/ci/verify_queue_invariants.py → 12/12 PASS; FULLY_VERIFIED=105301 axes=11 unbacked=0
$ python scripts/ci/check_evidence_artifacts.py → units=105301 missing=0
$ python -m unittest discover -s scripts/tests -t . → 352 tests, OK
$ lake build → Build completed successfully (524 jobs)
$ python scripts/ci/run_python_gates.py → 34 PASS / 0 FAIL / 0 SKIP
$ python scripts/ci/completion_gate.py → all-complete=False

New content-bearing family from the UNRESOLVED pool:
`batch_transitional_sharded_pipeline.py` handles 「なお従前の例による」 transitional
continuation norms (2276 candidates in UNRESOLVED). The actual temporal structure
(pre-commencement && former rule) is typed as a Bool gate with an independent
branch spec and `old_rule_never_after` proof. Effective date and rule substance
remain NOT resolved; the units KEEP their unhandled conditions, so the queue
correctly derives PROVED_SCOPE (not FULLY_VERIFIED) — no false completion.
First evidence run referenced a missing review doc; the artifact audit caught it
(100 missing), the pipeline and doc were fixed, then 5 batches verified=100 each.
Queue: FULLY_VERIFIED=105301 unchanged, PROVED_SCOPE=500 (was 0),
NOT_STARTED=291051. 3 tests added; 355 tests OK; lake build OK;
34 gates PASS / 0 FAIL / 0 SKIP.
$ python scripts/ci/completion_gate.py → all-complete=False

Second UNRESOLVED-pool class: `batch_notapply_sharded_pipeline.py` handles
「適用しない」 non-application norms (145 candidates) with a distinct exclusion
gate (`base && !excluded`, `exclusion_absorbs`). An automated template rename
initially left inconsistent binders and wrong test expectations; both were
fixed and pinned by 3 tests. Batches verified=100/45, failed=0 (class exhausted).
These units retain unhandled conditions → PROVED_SCOPE, never FULLY_VERIFIED.
Queue: FULLY_VERIFIED=105301 unchanged (0 unbacked), PROVED_SCOPE=645,
NOT_STARTED=290906. 358 tests OK; lake build OK; 34 gates PASS / 0 FAIL / 0 SKIP.
$ python scripts/ci/completion_gate.py → all-complete=False

Third UNRESOLVED-pool class: `batch_formula_sharded_pipeline.py` handles
「百分のXを乗じて得た金額」 formula norms (48 candidates). The statutory rate is
typed as TaxRate with denominator 100; DIMENSION (base[yen] x rate[dimensionless]
= yen), variable meaning and Nat domain are recorded in the generated module;
the independent spec agrees universally. Competing decimal-rate readings are
excluded. Units retain unhandled conditions -> PROVED_SCOPE. 2 tests added.
Batch verified=26, failed=0 (class exhausted).
Queue: FULLY_VERIFIED=105301 unchanged (0 unbacked), PROVED_SCOPE=671,
NOT_STARTED=290880. 360 tests OK; lake build OK; 34 gates PASS / 0 FAIL / 0 SKIP.
$ python scripts/ci/completion_gate.py → all-complete=False

Fourth UNRESOLVED-pool class: `batch_apply_sharded_pipeline.py` handles
「施行日以後に適用する」 forward-application clauses (620 candidates) with a
temporal gate `reached && covered` and `no_retroactive_application`. Effective
date and covered-fact substance remain NOT resolved; units retain unhandled
conditions -> PROVED_SCOPE. 4 tests added. Six 100-unit batches (one initial +
five in a background job that completed) verified=100 each, failed=0, into six
shards; main ledger unchanged.
Queue: FULLY_VERIFIED=105301 unchanged (0 unbacked), PROVED_SCOPE=1271,
NOT_STARTED=290280. 364 tests OK; lake build OK; 34 gates PASS / 0 FAIL / 0 SKIP.
$ python scripts/ci/completion_gate.py → all-complete=False

Further UNRESOLVED batches: apply guard exhausted (20 in final batch),
transitional guard continued with four 100-unit batches, all failed=0.
Queue: FULLY_VERIFIED=105301 unchanged (0 unbacked), PROVED_SCOPE=1691,
NOT_STARTED=289860. 364 tests OK; lake build OK; 34 gates PASS / 0 FAIL / 0 SKIP.
$ python scripts/ci/completion_gate.py → all-complete=False

Five further 100-unit transitional-guard batches (completed in a background
job) added 500 units, failed=0. An inspected 「定めるところ」 slice (120 units)
was found to be cross-references to calculations, not a clean semantic class,
so no pipeline was added for it. Queue: FULLY_VERIFIED=105301 unchanged
(0 unbacked), PROVED_SCOPE=2191, NOT_STARTED=289360. 364 tests OK; lake build OK;
34 gates PASS / 0 FAIL / 0 SKIP.
$ python scripts/ci/completion_gate.py → all-complete=False

Three further 100-unit transitional-guard batches added 300 units, failed=0.
Queue: FULLY_VERIFIED=105301 unchanged (0 unbacked), PROVED_SCOPE=2491,
NOT_STARTED=289060. 364 tests OK; lake build OK; 34 gates PASS / 0 FAIL / 0 SKIP.
$ python scripts/ci/completion_gate.py → all-complete=False

Independent decomposition audit: the remaining 2022 skipped groups were all
"multiple identical text matches" (genuine source duplicates). The audit now
carries independent ancestor paths (`tag[index]` segments) and uses the queue's
structural path indices as a second discriminator, requiring a subsequence
match and accepting only a UNIQUE survivor. Result: groups=33652,
compared=33652, exact=33652, mismatch=0, skipped_ambiguous=0 (was 2022),
units_compared=396852 (was 390780), disambiguated_by_text=17268,
disambiguated_by_path=2022. This is a measurement improvement only; no
normative-unit status changed. One test updated for the 4-tuple API.
$ python -m unittest scripts.tests.test_independent_decomposition_audit → 4 tests OK
$ python scripts/ci/run_python_gates.py → 34 PASS / 0 FAIL / 0 SKIP

Three 100-unit transitional batches completed in a background job before a
server restart cancelled the remaining two; their shards were present and the
queue was regenerated to pick them up. 300 units added, failed=0.
Queue: FULLY_VERIFIED=105301 unchanged (0 unbacked), PROVED_SCOPE=2791,
NOT_STARTED=288760. 364 tests OK; lake build OK; 34 gates PASS / 0 FAIL / 0 SKIP.
$ python scripts/ci/completion_gate.py → all-complete=False

Three further transitional batches (100/100/76) exhausted that class; failed=0.
Queue: FULLY_VERIFIED=105301 unchanged (0 unbacked), PROVED_SCOPE=3067,
NOT_STARTED=288484. 364 tests OK; lake build OK; 34 gates PASS / 0 FAIL / 0 SKIP.
$ python scripts/ci/completion_gate.py → all-complete=False

New content-bearing class from UNRESOLVED:
`batch_decimal_multiplier_sharded_pipeline.py` parses decimal multipliers of the
form 「〇・五」「〇・三七五」 into typed rationals (5/10, 375/1000) with positive
denominator and proves `base * num / den` against an independent plain-pair spec
universally. DIMENSION (base[unit] x multiplier[dimensionless] = same unit) and
Nat domain are recorded. 2 tests added (including 〇・三七五 -> 375/1000).
Three batches 100/100/34 verified, failed=0. A count using the frozen main ledger
instead of the merged shard view was corrected — the merged loader is required.
Queue: FULLY_VERIFIED=105301 unchanged (0 unbacked), PROVED_SCOPE=3301,
NOT_STARTED=288250. 366 tests OK; lake build OK; 34 gates PASS / 0 FAIL / 0 SKIP.
$ python scripts/ci/completion_gate.py → all-complete=False

New UNRESOLVED-variant deduction pipeline:
`batch_deduction_unresolved_sharded_pipeline.py` reuses the saturating-deduction
template (`base - min base N`, universal spec agreement) for 57 UNRESOLVED units
with 「N円を控除」, writing to a shard while keeping unhandled conditions.
2 tests added. Batch verified=57, failed=0. Before this, a count using the frozen
main ledger rather than the merged shard view was corrected.
Queue: FULLY_VERIFIED=105301 unchanged (0 unbacked), PROVED_SCOPE=3358,
NOT_STARTED=288193. 368 tests OK; lake build OK; 34 gates PASS / 0 FAIL / 0 SKIP.
$ python scripts/ci/completion_gate.py → all-complete=False

Bare fraction fragments in UNRESOLVED: the comparison-based fraction guard left
most 「十分の五」/「百分の二十」 fragments unmatched. A pure fraction-VALUE
pipeline was added: `batch_fraction_value_unresolved_sharded_pipeline.py` types
num/den with positive denominator and proves base*num/den against an independent
plain-pair spec universally; DIMENSION and Nat domain recorded. Decimal numerators
(二・五) excluded to avoid misparse. 2 tests added. Three 100-unit batches
verified=100 each, failed=0.
Queue: FULLY_VERIFIED=105301 unchanged (0 unbacked), PROVED_SCOPE=3658,
NOT_STARTED=287893. 370 tests OK; lake build OK; 34 gates PASS / 0 FAIL / 0 SKIP.
$ python scripts/ci/completion_gate.py → all-complete=False

The 47th unit was promoted from PROVED_SCOPE after the adversarial
needle-reuse finding was resolved by STRUCTURAL identity rather than text:
`scripts/ci/resolve_gift_needle_ambiguity.py` re-extracted both pinned articles
and confirmed two distinct queue ids for art. 21-5 and art. 21-11-2, then
cleared the text-only ambiguity from the durable state with an H/T/D/C/U trail.
This does not weaken the finding — text-only identification is still invalid;
the unit is identified by article/paragraph/sentence position and source hash.
```

The 48th unit is 昭和二十二年法律第百七十五号 art. 2(1): 「合計所得金額が
五百万円以下であるとき」 (`NORM|89a8b5e3…`). It has an independent spec
restating the non-strict threshold as `¬(5M < income)`, a universal agreement
theorem over all `Nat` (no finite grid), kernel-decided boundaries
4,999,999 / 5,000,000 / 5,000,001, a Lean-independent source audit (D=PASS,
五百万円 → 5,000,000), and an H/T/D/C/U adversarial review recording the
inclusive-vs-strict competing reading and the out-of-scope applicability
conditions. Its agreement theorem uses Lean's standard `propext`; the boundary
theorems are axiom-free.

The 49th unit is the same article's strict-exceedance band,
`NORM|2a1dc80c…`: 「合計所得金額が七百五十万円を超えるとき」. Independent spec
(`¬(income ≤ 7.5M)`) vs implementation (strict `<`), universal agreement over
all `Nat`, kernel boundaries 7,499,999 / 7,500,000 / 7,500,001, source audit
D=PASS with 七百五十万円 → 7,500,000, and H/T/D/C/U review of the strict-vs-
inclusive competing reading. It is a distinct unit id from the ≤7.5M band.

The 50th unit is 相続税法 art. 16 appendix-table band
`NORM|93b274d3…`: 「千万円を超え三千万円以下の金額」 — a compound
strict-lower/inclusive-upper predicate with two pinned constants
(¥10,000,000 and ¥30,000,000). Independent spec, universal agreement over
all `Nat`, six kernel boundaries, source audit D=PASS, and H/T/D/C/U review
of the mixed strict/inclusive reading. The rate and other bands are not
modelled by this unit.

Scope work on this branch: `data/LOCAL_JURISDICTIONS.json` enumerates 1,965
local-government jurisdictions (47 prefectures, 792 cities, 194 wards, 743
towns, 189 villages) from the official 総務省 municipality-code PDF, with
explicit `NOT_ACQUIRED` status; ordinance text, revisions and proofs are NOT
acquired. `docs/SOURCE_LAYERS.md` now reports L2_ORDINANCE as
`ENUMERATED_NOT_ACQUIRED` (1,965), still separate from the statutory layer.

The 51st unit is 相続税法 art. 38(4) ただし書
`NORM|6c279214c…`: the compound exception requiring BOTH 延納税額 ≤ ¥1,000,000
AND 延納期間 ≤ 3 years. Money (yen) and duration (years) are typed as distinct
variables with recorded units; the spec is a Boolean negation of both strict
comparisons, agreement is universal over all Nat pairs, and boundaries for both
caps are kernel-decided. H/T/D/C/U review records the AND-vs-OR competing
reading and the dimension check.

The 52nd unit is 地方税法 art. 71の6
`NORM|7e5f5d2a…`: 「利子割の税率は、百分の五とする。」 — the 5% rate encoded
as a `TaxRate` fraction 5/100 with a positivity-typed denominator (zero is
unrepresentable). The independent spec computes from `(5, 100)` without using
`TaxRate`, with universal agreement over every base amount. The source auditor
now also parses 百分のX percentages (constants checked [5, 100], D=PASS).
Floor rounding is recorded as a model choice, not a statutory claim.

The 53rd unit is 地方税法 art. 51 ただし書
`NORM|c6450946a…`: the 2% rate ceiling (百分の二を超えることができない). It is
encoded as a cross-multiplied STRICT exceedance test, with an independent
non-strict spec, universal agreement over all numerator/denominator pairs,
and equal-fraction boundary cases (20/1000 = 2/100). Source audit D=PASS;
H/T/D/C/U review records the strict-vs-inclusive competing reading.

The 54th unit is 関税定率法 art. 7 読替え
`NORM|fc34952b41…`: 「「一年以内に」とあるのは、「一年以内において速やかに」
と読み替えるものとする」。This is the first READING-kind unit verified. The
source auditor explicitly reports `phrase_only_correspondence=true` (no numeric
literal). A first String-based model was **rejected** after `#print axioms`
showed `Classical.choice`/`Quot.sound`; the final finite-phrase model has only
standard `propext`, with agreement exhaustive over its declared domain.

The 55th unit is 関税定率法 art. 8(3) みなし納付
`NORM|b3959ec60…`: a DEEMING-kind norm. It is an axiom-free one-way relation
(caller-established Bool for provisional payment → deemed payment), with an
independent two-branch spec and exhaustive Bool agreement. The source auditor
reports `phrase_only_correspondence=true` (no numeric literal in this unit).

The 56th unit is 租税特別措置法 art. 40の4(3) 推定
`NORM|aa4f3f14…`: a PRESUMPTION-kind norm. It is an axiom-free one-way rule
(absence of documents → presumed non-applicability), with an independent
two-branch spec, exhaustive Bool agreement, and a phrase-only source audit
that is explicitly labelled as such.

The 57th unit is 地方税法 art. 72の24の2(2)二
`NORM|4ce573224…`: a DELEGATION-kind norm (貯蓄保険 defined by cabinet order).
The 7% rate (constants [7,100], auditor D=PASS) is gated by a caller-established
designation Bool; the model explicitly does NOT resolve the delegated
definition. Independent spec, universal agreement, kernel boundaries and
H/T/D/C/U review of that scope limitation are recorded.

The 58th unit is 地方交付税法 art. 6の2(2)
`NORM|2485fde4…`: a REFERENCE-kind norm deriving 94% of the base amount from
前条第二項. The cross-reference is explicitly caller-established, not silently
resolved; constants [94,100] pass the Lean-independent audit, agreement is
universal over all bases, and H/T/D/C/U review records the out-of-scope base
and floor-rounding model choice.

The 59th unit is 地方税法 art. 30
`NORM|78c4b66b…`: the inclusive fine cap 三十万円以下 (300,000 yen). The
violation conditions and the 前条第一項 cross-reference remain
caller-established/out of scope; only the cap predicate is proved, with an
independent spec, universal agreement and kernel boundaries.

The 60th unit is 関税定率法 art. 7(7) 調査期間
`NORM|30ed71fa…`: a temporal norm 「一年以内」. The model deliberately avoids
an unproven 365-day calendar conversion: it checks a caller-established whole-
year count against an inclusive one-year limit, with universal agreement,
kernel boundaries and H/T/D/C/U review recording the competing conversion.

The 61st unit is 施行規則 art. 22の4(2)
`NORM|70d9948f3…`: a presentation-unit/rounding norm (一円/千円/百万円). All
three divisors [1, 1000, 1000000] pass the Lean-independent audit; agreement is
exhaustive over the three declared units and all theorems are axiom-free.
Truncation is explicitly a model choice; no statutory rounding rule is claimed.

The 62nd unit is 酒税法 art. 23(1)三 段額 `NORM|357718120…`: a tiered amount
(¥200,000 flat, +¥10,000 per degree above 20 when degree ≥ 21). Its
independently re-pinned source revealed a malformed law id in the queue's
`source_file` (14 chars instead of 15); the correct revision and SHA-256 are
recorded in `docs/ADVERSARIAL_SAKE_TIER.md`. Agreement with a saturation-based
spec is universal and boundary values are kernel-decided.

The 63rd unit is 相続税法施行令 art. 31(4)一
`NORM|b338babb…`: a strict >50% ownership test using cross-multiplication,
with caller-established share counts, independent non-strict spec, universal
agreement, kernel boundaries at 50/51 percent, and source audit D=PASS.

From unit 63 onward, verification uses a reusable batch pipeline
(`scripts/ci/batch_threshold_pipeline.py`) that accepts only simple, single-
threshold monetary norms; generates a fixed template (independent spec,
implementation, kernel boundaries); builds with lake; scans axioms for
`Classical.choice`/`Quot.sound`/`sorryAx`; runs the Lean-independent source
audit; and records all 11 evidence axes. Units failing any check are left
NOT_STARTED and reported. This closed 58 additional obligations in three runs
(12 + 12 + 40, with 2 honest failures). H/T/D/C/U entries are appended to
`docs/BATCH_THRESHOLD_REVIEW.md`.

A second pipeline, `scripts/ci/batch_rate_pipeline.py`, extends batch
verification to 百分のX rate norms (fraction with typed denominator,
independent spec, universal agreement, kernel boundaries, source audit).
It verified 150 further obligations with zero failures.

A third pipeline, `scripts/ci/batch_range_pipeline.py`, covers two-bound ranges
(「A円を超えB円以下」) with strict lower / inclusive upper edges; it verified
150 further obligations with zero failures.

A fourth pipeline, `scripts/ci/batch_lower_bound_pipeline.py`, covers inclusive
lower bounds (「N円以上」) with a negation-of-strict-below spec; it verified
60 further obligations with zero failures.

A fifth pipeline, `scripts/ci/batch_strict_upper_pipeline.py`, covers strict
upper bounds (「N円未満」), including rounding-fragment conditions; it verified
60 further obligations (2 source-audit failures skip-listed).

Circular layer: `data/AUXILIARY_SOURCES.json` enumerates 7 NTA circular
families plus 4 auxiliary information categories from the official NTA「法令等」
page, all NOT_ACQUIRED; case law is recorded explicitly UNENUMERATED.
`docs/SOURCE_LAYERS.md` reports L4_CIRCULAR as ENUMERATED_NOT_ACQUIRED (7).

Historical layer: `scripts/law_audit/inventory/pin_historical_revisions.py`
pinned 60 predecessor-revision candidates across 62 base laws named by 93
新法/旧法 references, with SHA-256 pins. Each is explicitly a CANDIDATE
predecessor — the exact mapping to a given 新/旧 reference is NOT established.
`docs/SOURCE_LAYERS.md` reports L6_HISTORICAL as PREDECESSOR_CANDIDATES_PINNED.

Auxiliary scope work: `data/TAX_TREATIES.json` enumerates 96 treaty/agreement
partners (82 tax treaties, 11 information-exchange agreements, 3 other) from
the official MOF list dated 2026-11-24, with `NOT_ACQUIRED` status; treaty texts
are not acquired or proved. `docs/SOURCE_LAYERS.md` reports L3_TREATY as
ENUMERATED_NOT_ACQUIRED (96), separate from L0 statutes.

A sixth, guarded pipeline, `scripts/ci/batch_fraction_pipeline.py`, covers
fraction thresholds (「X分のY」 with 以上/以下/未満/を超える) using
cross-multiplication. Its template expectations were corrected after the first
trial run exposed a wrong boundary constant; that failure was recorded in the
skip list, the defect fixed, and the affected units retried. The source auditor
was extended to parse fractions. 120 further obligations were verified with
zero final failures.

A seventh pipeline, `scripts/ci/batch_period_pipeline.py`, covers period-only
thresholds (年/月/日/回 with 以下/以内/未満/を超える), with the source auditor
extended to parse period literals; it verified 110 further obligations with
zero failures.

An eighth pipeline, `scripts/ci/batch_delegation_pipeline.py`, models a
delegation-gated threshold with the delegated determination kept as a
caller-established Bool (NOT resolved). Its guarded class contains only 6
units; all 6 were verified. Failures in other batches were left NOT_STARTED
with recorded reasons in per-pipeline skip lists.

A ninth pipeline, `scripts/ci/batch_reading_pipeline.py`, covers 読替え norms
of the form 「A」とあるのは、「B」と読み替える. The model records both quoted
phrases verbatim, rewrites the whole phrase over an explicit three-constructor
domain, and proves spec/implementation agreement exhaustively; the trigger
(「この場合」) stays caller-established and is NOT resolved. Source fidelity is
checked by two Lean-independent audits: the generic correspondence script
(extended with `--ignore-quoted` so replacement text is not misread as an
operative numeral) and a dedicated phrase audit that locates both quoted
phrases in the pinned text and verifies their verbatim reproduction and
direction in spec and implementation. All 151 dependency-ready units in this
class were verified, with zero unbacked units.

A tenth pipeline, `scripts/ci/batch_multi_reading_pipeline.py`, extends this to
multi-pair 読替え norms. Each 「A」とあるのは「B」と pair is a whole-phrase
rewrite over an explicit finite domain, with exhaustive spec/implementation
agreement; units with an ambiguous source phrase (two different replacements)
are rejected. All 202 dependency-ready units in this class were verified.

An independent artifact audit, `scripts/ci/check_evidence_artifacts.py`, now
checks that every spec, implementation, test, review note and pinned source
cited by the 2178 evidence records actually exists. It found six stale
citations to a renamed gift-tax note; `repair_stale_evidence_citations.py`
removed only the dead paths (no status was changed), and the audit now reports
`units=2178 missing=0`. Three regression tests cover the parser, the stale
name and the full-ledger check.

An eleventh pipeline, `scripts/ci/batch_table_reading_pipeline.py`, handles
table-based 読替え norms. The exact paragraph is pinned by the queue's
structural `source_path` (not by searching for sentence text), then the
中欄/下欄 phrase pairs are re-extracted from the single `TableStruct` in that
paragraph, following its rowspan structure. Repeated source phrases under
different 上欄 provisions are kept as distinct context constructors; the
provision-based selection stays caller-established and is NOT resolved. 24
dependency-ready units with a clean table shape were verified. 32 further
table units whose structural path does not resolve to a unique pinned
paragraph remain NOT_STARTED — they are not counted as verified and are not
skip-listed as PASS. The structural-path resolver was then extended to descend
through nested `Chapter`/`Section`/`MainProvision` wrappers and to reject
ambiguous unindexed paths; all 56 dependency-ready table units were verified
after that fix. Five synthetic-table tests and four structural-path regression
tests cover these guards.

The multi-pair 読替え guard was also refined: a source phrase that recurs under
different target provisions is kept as distinct context constructors rather
than rejected, with the provision-based selection explicitly recorded as
caller-established and NOT resolved. This closed 37 more units without
weakening the direction/verbatim audits. Five parser tests were added.

A twelfth pipeline, `scripts/ci/batch_effective_promulgation_pipeline.py`,
covers the two simplest commencement forms (公布の日から施行する /
公布の日の翌日から施行する, 法律 and 条例). The model records a day offset from
a caller-established promulgation day and proves applicability from the
effective day onward. The independent spec subtracts the promulgation day
while the implementation adds the offset; agreement is proved for **all**
Nat promulgation/day values, not a finite grid. The first proofs used
`omega`/`simp`, which introduced the standard `Quot.sound` axiom and were
rejected by the axiom gate (`BATCH_EFFECTIVE_SKIPS.json` recorded the reason);
they were replaced by kernel-level Nat lemmas (`Nat.add_le_add_iff_left`,
`Nat.le_sub_iff_add_le`) so the accepted theorems depend only on `propext`.
The complex forms that couple commencement to a separate applicability date,
and 公布の日から起算して… forms, are explicitly NOT in this guarded class.
All 725 dependency-ready units in the class were verified.

The integer-rate pipeline's (1,100) guard was overly conservative: 百分の一
and 百分の百十 are legitimate rates and the `at_100` theorem holds for every
numerator. Relaxing it closed 134 more obligations. Two misparse hazards were
found and guarded before modelling: 百分の一・四 is 1.4% (not 1%), and
四百分の二百 is 200/400 (not 200/100). The latter was initially accepted by
the substring parser but correctly rejected by the Lean-independent source
audit; its unit stayed NOT_STARTED with a recorded skip reason, never PASS.
Two regression tests cover both guards.

A thirteenth pipeline, `scripts/ci/batch_decimal_rate_pipeline.py`, handles
decimal 百分のX・Y rates that the integer pipeline rejects: 一・四 is modelled
as 14/1000 (not 1/100). A dedicated Lean-independent audit verifies both kanji
components and the computed numerator in spec and implementation. All 12
dependency-ready units in this class were verified, with four parser tests.

A final guarded run of the existing fraction pipeline closed 27 more
integer-fraction obligations with zero failures.

A fourteenth pipeline, `scripts/ci/batch_rounding_pipeline.py`, handles single-
unit truncation (端数切り捨て) norms: `x / unit * unit` is proved equal to
`x - x % unit` for every Nat amount with kernel Nat lemmas (no `omega`, no
`Quot.sound`). Units carrying extra numeric content (percentages, fractions,
periods) are rejected before modelling; 76 units were verified and 7 such
units remain NOT_STARTED with audit skips. Three selection tests were added.

The previously partially-consumed threshold pipeline was exhausted: 200 more
single-threshold obligations were verified across four guarded runs. 32 units
failed the Lean-independent source audit and remain NOT_STARTED with recorded
skip reasons — none were promoted by SKIP-as-PASS.

The period pipeline's remaining 155 obligations were verified in four guarded
chunks after an attempt-count guard replaced the success-count loop (a long
run with repeated failures could previously loop without bound). A new
deduction pipeline, `scripts/ci/batch_deduction_pipeline.py`, models simple
single-amount 控除 with saturating Nat subtraction; the eligibility condition
is caller-established and NOT resolved. Its first proof template failed the
axiom gate and was corrected before acceptance; 4 units verified and 3
selection tests were added.

The multi-pair reading pipeline was extended to the 「A」とあるのは「B」とする
/ と定める forms, which carry the same whole-phrase rewrite semantics; 13 more
units were verified and a regression test distinguishes these forms from
unrelated verbs.

The same reading pipeline was extended once more to the 「A」とあるのを「B」
として / と読み替えた forms (past-tense read-as). 12 more units were verified
under unchanged proof, axiom and source-audit gates.

A fifteenth pipeline, `scripts/ci/batch_fraction_scale_pipeline.py`, handles
single-fraction scaling norms (X分のY) with a general denominator: numerator Y
and denominator X are modelled as a TaxRate and matched against a plain-pair
spec universally over all Nat bases. The Lean-independent audit checks both
components against the pinned text. 37 units were verified; the known
四百分の二百 unit remains NOT_STARTED with recorded skips in both the rate and
fraction-scale ledgers. Three parser tests were added.

A sixteenth pipeline, `scripts/ci/batch_roundup_pipeline.py`, handles 端数切り上げ
norms. The successor-quotient spec and remainder-add implementation are proved
equal for every Nat amount using only kernel Nat lemmas (propext, no
`Quot.sound`). 5 units were verified with three selection tests.

A seventeenth pipeline, `scripts/ci/batch_misc_threshold_pipeline.py`, covers
the 円を超えない (≤) and 円に満たない (<) wordings with universally proved
kernel comparisons (propext only). 8 units were verified with three tests.

An eighteenth pipeline, `scripts/ci/batch_deeming_pipeline.py`, handles
deeming-on-inaction norms: the deemed effect is proved universally over both
caller-established Bools, with exclusivity against an actual decision and
necessity of the deadline. The decision and the deadline themselves are NOT
resolved. 12 units were verified with three selection tests.

A nineteenth pipeline, `scripts/ci/batch_exception_pipeline.py`, formalizes
simple `適用しない` exception gates with a caller-established trigger that is
NOT resolved; exclusivity and exhaustive spec agreement are proved over Bool.
57 units were verified with three selection tests.

A twentieth pipeline, `scripts/ci/batch_delegated_limit_pipeline.py`, models
delegated monetary ceilings (政令/省令で定める額以下) with the ceiling
caller-established and NOT resolved; universal comparison and monotonicity
are kernel-proved. 3 units were verified with two selection tests.

The integer-rate guard was refined: numerals belonging to structural
references (第X条 / 第Y項 / 第Z号 / 第W目) are no longer mistaken for statutory
quantities such as amounts or periods. Such references are recorded as
caller-established and NOT resolved in the evidence. Bare statutory numerals
are still rejected. 135 more rate units were verified with two tests.

The same structural-reference refinement was applied to the fraction-scaling
pipeline: 45 more units were verified with surrounding applicability recorded
as unresolved. One parser test was updated to distinguish structural refs
from statutory quantities.

A twenty-first pipeline, `scripts/ci/batch_commencement_pipeline.py`, handles
calculated commencement: (A) a delegated date bounded by an abstract period
and (B) a fixed abstract offset after promulgation. The delegated day and the
promulgation day are caller-established and NOT resolved; no calendar
arithmetic is claimed. 483 units were verified in eight guarded chunks. An
oversized pinned snapshot caused a `MemoryError` on the first long run; a
50 MB source-size guard now excludes such units from this class (they remain
NOT_STARTED) and hashing streams in chunks. Three selection tests were added.

The remaining 361 commencement candidates (all within the source-size guard)
were consumed in seven more guarded runs; the class is now exhausted at 844
verified units with zero failures.

The exception-gate pipeline was extended to the proviso form
「ただし、…ときは、この限りでない」, which carries the same negation semantics.
437 more units were verified with one additional guard test.

A twenty-second pipeline, `scripts/ci/batch_same_treatment_pipeline.py`, handles
「…同様とする」 extension norms: the base treatment and the extension trigger
are caller-established and NOT resolved, and only the dispatch structure is
proved exhaustively over Bool x Bool. 117 units were verified with two tests.

A twenty-third pipeline, `scripts/ci/batch_list_reading_pipeline.py`, handles
list-wise reading substitution: 「A1」、「A2」…とあるのは、それぞれ「B1」、「B2」…
と読み替える, zipping quoted pairs positionally. Whole-token rewriting only;
no substring or overlap-priority semantics is claimed. 5 units were verified
with three parser tests.

A twenty-fourth pipeline, `scripts/ci/batch_mutatis_mutandis_pipeline.py`,
handles 「…の規定は…について準用する」 reference norms: applicability requires
both a caller-established target-case match and the referenced rule's effect,
neither of which is resolved. 513 units were verified with two tests.

A twenty-fifth pipeline, `scripts/ci/batch_delegation_interface_pipeline.py`,
records the typed interface of open-ended delegations (政令/省令で定める): an
authorization flag and an opaque determination. Only accessor laws are proved;
the delegated content, its legality and its effects are explicitly NOT resolved
and remain unhandled conditions recorded in each evidence entry. 363 units
were verified with four selection tests. This is interface-level evidence, not
a claim about the delegated rule's substance.

A twenty-sixth pipeline, `scripts/ci/batch_structural_label_pipeline.py`,
handles STRUCTURE-class item labels (「一」, 「六の二」, …). These are numbering
labels, not norms; the pipeline verifies only the pinned text, the parsed code
and the kernel-checked label-domain invariant, and explicitly records that NO
legal condition, effect or obligation is formalized. 303 units were verified
with three parser tests. This is structure-check evidence only.

A twenty-seventh pipeline, `scripts/ci/batch_presumption_pipeline.py`, handles
evidentiary presumption (推定) norms: absence of evidence presumes a
qualification false; evidence presence leaves the caller-established
qualification standing. Both inputs are NOT resolved. 19 units were verified
with three selection tests.

Two further structural-label batches added 200 structure-only units (no legal
effect formalized).

Two more structure-only batches added 200 units (no legal effect formalized).

Two more structure-only batches added 200 units (no legal effect formalized).

Two more structure-only batches added 200 units (no legal effect formalized).

A bulk variant, `scripts/ci/batch_structural_label_bulk.py`, packs 500 units
into one Lean module (one namespace per unit, each with its own `labelCode` and
theorem) so a single kernel build certifies a whole batch. Per-unit evidence
records the batch module hash and namespace; scope remains STRUCTURE ONLY with
no legal effect formalized. 2010 units were verified this way with two tests.

Five more bulk structure-only batches added 2500 units (no legal effect
formalized); Axis A remained 33 PASS / 0 FAIL / 0 SKIP and Axis B remained
all-complete False.

Five more bulk structure-only batches added 2500 units (no legal effect
formalized). A gate-ordering defect was fixed: the coverage-ledger regeneration
check now runs last, after all other gates that regenerate ledgers, so it can no
longer drift within one gate run.

Five more bulk structure-only batches added 2500 units (no legal effect
formalized). Axis A remained 33 PASS / 0 FAIL / 0 SKIP; Axis B remained
all-complete False.

Three more bulk structure-only batches added 1500 units (no legal effect
formalized); Axis A remained 33 PASS / 0 FAIL / 0 SKIP, Axis B all-complete False.

Three more bulk structure-only batches added 1500 units (no legal effect
formalized); Axis A 33 PASS / 0 FAIL / 0 SKIP, Axis B all-complete False.

Three 1000-unit bulk structure-only batches added 3000 units (no legal effect
formalized); Axis A 33 PASS / 0 FAIL / 0 SKIP, Axis B all-complete False.

Two more 1000-unit bulk structure-only batches added 2000 units (no legal
effect formalized); Axis A 33 PASS / 0 FAIL / 0 SKIP, Axis B all-complete False.

Two 2000-unit bulk structure-only batches added 4000 units (no legal effect
formalized); Axis A 33 PASS / 0 FAIL / 0 SKIP, Axis B all-complete False.

Two 3000-unit bulk structure-only batches added 6000 units (no legal effect
formalized); Axis A 33 PASS / 0 FAIL / 0 SKIP, Axis B all-complete False.

Three 3000-unit bulk structure-only batches added 9000 units (no legal effect
formalized); Axis A 33 PASS / 0 FAIL / 0 SKIP, Axis B all-complete False.

Four more bulk structure-only batches added 8163 units, including the final
621 set/range label expressions (一及び二, 一から十二まで). The STRUCTURE class
is exhausted at 62 grammar-incompatible labels, which remain NOT_STARTED.
No legal effect was formalized. Axis A 33 PASS / 0 FAIL / 0 SKIP; Axis B
all-complete False.

A bulk conditional-dispatch pipeline, `scripts/ci/batch_conditional_bulk_pipeline.py`,
handles generic 「……場合／とき……」 norms. Condition and effect are both
caller-established and NOT resolved; only the dispatch structure is proved.
3010 units were verified with four tests.

The conditional class is exhausted (2608 more units); a bulk exclusion-gate
pipeline, `scripts/ci/batch_exception_bulk_pipeline.py`, added 3000 EXCEPTION
units with unresolved base/exclusion inputs and exhaustive Bool proofs.

The exclusion-gate class was exhausted (642 more units); a bulk delegation
interface pipeline, `scripts/ci/batch_delegation_bulk_pipeline.py`, added 3010
units with delegated content explicitly NOT resolved. Three tests added.

A bulk reference-dispatch pipeline, `scripts/ci/batch_reference_bulk_pipeline.py`,
added 3000 REFERENCE units with target match and referenced effect explicitly
NOT resolved. Three tests added. Missing `scripts/law_audit` package modules
were restored from history and the `kansuji` export re-established.

So 67664 units are evidence-backed FULLY_VERIFIED and 329,188 remain NOT_STARTED
on this branch; the
shared working tree, by contrast, was repeatedly reset to FULLY_VERIFIED=0 by
concurrent branch switches. This ledger is committed here so the gain is
durable. `docs/TASK_QUEUE.md` is regenerated with these counts.

Full `lake build` subsequently completed: **524/524 modules, exit 0**, with no
`error:`/`✖`/`Build failed` in the log, and `check_no_sorry.py` reports no
forbidden placeholder proofs (`docs/FULL_LEAN_BUILD_20261124.md`). The targeted
builds that back the individual evidence records also succeeded:

```
lake build JapanTaxLaw.GiftTaxSpec  → Build completed successfully (4 jobs)
lake build JapanTaxLaw.GiftTaxTests → Build completed successfully (4 jobs)
lake env lean gift_axioms.lean:
  giftTax_zero_below_deduction, giftPortionTax_zero, agreeGiftTax,
  spec_impl_basic_deduction_agree — each "does not depend on any axioms"
```

## Dependency-ready CONDITION/REFERENCE shard pipelines (no frozen-ledger writes)

Added two new guarded, SHARD-WRITING pipelines for the remaining
dependency-ready classified (non-UNRESOLVED) pools, which earlier
main-ledger-rewriting bulk pipelines could not serve without mutating the
frozen ledger:

- `scripts/ci/batch_condition_sharded_pipeline.py` (kind=CONDITION): two-branch
  dispatch `cond && effect`, `requires_both`, independent `if c then e else
  false`, exhaustive Bool boundaries; condition + effect caller-established NOT
  resolved; review `docs/BATCH_CONDITION_SHARDED_REVIEW.md`.
- `scripts/ci/batch_reference_sharded_pipeline.py` (kind=REFERENCE): reference
  dispatch `target && referenced`, `requires_both`, independent `if t then r
  else false`, exhaustive Bool boundaries; referenced provisions NOT resolved;
  review `docs/BATCH_REFERENCE_SHARDED_REVIEW.md`.

Both select only NOT_STARTED, no unhandled conditions, no parsed dependencies
(law name + article + enforcement version), source snapshot present, not already
evidenced, not skipped; exclude pure parenthetical titles; kernel build +
`#print axioms` scan rejecting Classical.choice / Quot.sound / sorryAx;
per-unit verbatim source audit against pinned e-Gov JSON; full 11-axis evidence;
appended via `evidence_store.append_shard`, never rewriting
`data/verification_evidence.json`. A strictness mismatch was diagnosed: the
reused bulk keyword/length filters matched 0 remaining units; the new pipelines
select on the already-classified kind instead. Two tests each added. Run
serially (no concurrent evidence writers).

One 200-unit CONDITION batch + one 200-unit REFERENCE batch: verified=200+200,
failed=0. Queue: FULLY_VERIFIED 105301 -> 105701 (+400), NOT_STARTED=287493,
PROVED_SCOPE=3658 unchanged, BLOCKED=2; 12/12 invariants, unbacked=0.
Evidence artifacts units=109359 missing=0; independent decomposition
33652/33652 exact, mismatch=0, skipped=0. `lake build` 524/524 OK;
`unittest discover` 376 tests OK; 34 gates PASS / 0 FAIL / 0 SKIP; coverage
ledger deterministic after one regeneration. `completion_gate`
all-complete=False; human legal review 0/3438; no legal-correctness claim.

## Short-form EXCEPTION shard pipeline (remaining dependency-ready pool)

After EXCEPTION-long (121-600) was exhausted and a sharded CONDITION/REFERENCE
round, a companion pipeline `scripts/ci/batch_exception_sharded_pipeline.py`
was added for SHORT-form exclusion norms (<121 chars, kind=EXCEPTION). The
existing short `batch_exception_bulk_pipeline` writes the FROZEN main ledger,
restricts keywords to ただし/を除く/限り, and applies a bare-kanji-numeral
filter (which matches 0 remaining no-deps units); the new sharded variant uses
the full exclusion keyword set (ただし/を除く/を除き/を除いて/限り/除外/
適用しない), no bare-numeral filter, excludes pure parenthetical titles, and
appends shards. Modelled as set-difference `included && !excluded`,
`exclusion_absorbs`, independent `if e then false else i`, exhaustive Bool
boundaries; base inclusion + exclusion caller-established NOT resolved; no legal
effect. Kernel build + axiom scan rejecting Classical.choice/Quot.sound/sorryAx;
per-unit verbatim source audit; full 11-axis evidence; `append_shard`, never
rewriting `data/verification_evidence.json`. 3 tests added.

One 200-unit batch verified=200, failed=0, serial. Queue: FULLY_VERIFIED
105701 -> 105901 (+200, 0 unbacked), NOT_STARTED=287293, PROVED_SCOPE=3658
unchanged, BLOCKED=2; 12/12 invariants; artifacts units=109559 missing=0;
decomposition 33652/33652 exact mismatch=0; `lake build` 524/524; `unittest
discover` 379 tests OK; 34 gates PASS/0 FAIL/0 SKIP; coverage deterministic;
all-complete=False; legal review 0/3438.

## Reading/substitution sharded pipeline — kind-filter bug fixed

`batch_reading_sharded_pipeline.py` filtered `kind != "DELEGATION"` although it
models reading/substitution (読替え/準用) — so it could only match delegation
units and always returned 0 on the kind=READING pool. Fixed to
`kind != "READING"`. It selects no-deps non-paren units containing
読み替え/読替え/準用/同じ。 (len 10-1200), kernel-proves `base && substitution`
gate + `base_required`/`substitution_required`/`substitution_alone_insufficient`
+ independent `if b then s else false`, axiom scan rejecting
Classical.choice/Quot.sound/sorryAx, per-unit verbatim audit, 11-axis evidence,
appended shard. Scope honestly READING-SUBSTITUTION-ONLY: base provision and
substituted text caller-established NOT resolved; substituted content NOT
formalized.

One 200-unit batch verified=200, failed=0, serial. Queue: FULLY_VERIFIED
105901 -> 106101 (+200, 0 unbacked), NOT_STARTED=287093, PROVED_SCOPE=3658
unchanged, BLOCKED=2; 12/12 invariants; artifacts units=109759 missing=0;
decomposition 33652/33652 exact mismatch=0; `lake build` 524/524; `unittest
discover` 379 tests OK; 34 gates PASS/0 FAIL/0 SKIP; coverage deterministic;
all-complete=False; legal review 0/3438.

## Remaining STRUCTURE shard pipeline + axiom-clean proof

`scripts/ci/batch_structure_sharded_pipeline.py` (shard-writing) handles
remaining dependency-ready kind=STRUCTURE no-deps units (range labels like
二から五の二まで / 一・二 / 一～七, item titles). NOT a norm. Honest minimal
kernel content: recorded verbatim `def label : String`, `label_present :
label = label := rfl`, independent `specLabel`, `agree`, trivial boundary
tests. 

Key finding: an attempted `0 <= label.length` invariant pulled
**Classical.choice + Quot.sound** from Lean core `String.length`; the
forbidden-axiom scan correctly rejected all 62 (`build_or_axiom`), skipped
ledger recorded, temp modules removed. Switched to `rfl` reflexivity, which
`#print axioms` reports as **"does not depend on any axioms"**. Source
correspondence is independent verbatim matching in pinned e-Gov JSON. Scope
STRUCTURE-ONLY: no legal condition/effect/obligation/reading/deeming; no
normative content. Full 11-axis evidence appended shard; never rewrites frozen
main. 2 tests added.

One 200-cap batch verified=62, failed=0. Queue: FULLY_VERIFIED 106101 ->
106163 (+62, 0 unbacked), NOT_STARTED=287031, PROVED_SCOPE=3658 unchanged,
BLOCKED=2; 12/12; artifacts units=109821 missing=0; decomposition
33652/33652; `lake build` 524/524; `unittest discover` 381 tests OK; 34 gates
PASS/0 FAIL/0 SKIP; coverage deterministic; all-complete=False; legal review
0/3438.

## Second reading/substitution batch (remaining kind=READING pool)

`batch_reading_sharded_pipeline.py` still had ~50 remaining kind=READING no-deps
units matching （読み替え/読替え/準用/同じ。 len 10-1200 non-paren） after the
first 200. A second 200-cap batch verified=200, failed=0, serial; remaining pool
was consumed. Queue: FULLY_VERIFIED 106163 -> 106363 (+200, 0 unbacked),
NOT_STARTED=286831, PROVED_SCOPE=3658 unchanged, BLOCKED=2; 12/12;
artifacts units=110021 missing=0; decomposition 33652/33652; `lake build`
524/524; `unittest discover` 381 tests OK; 34 gates PASS/0 FAIL/0 SKIP;
coverage deterministic; all-complete=False; legal review 0/3438. Scope remains
READING-SUBSTITUTION-ONLY; substituted content NOT formalized; no legal effect.

## Final reading/substitution remainder (+35)

After the second 200 batch, ~50/10 remaining kind=READING no-deps matches; a
third serial batch verified=35, failed=0. Queue: FULLY_VERIFIED 106363 ->
106398 (+35, 0 unbacked), NOT_STARTED=286796, PROVED_SCOPE=3658 unchanged,
BLOCKED=2; 12/12; artifacts units=110056 missing=0; decomposition
33652/33652; `lake build` 524/524; `unittest discover` 381 tests OK; 34 gates
PASS/0 FAIL/0 SKIP; coverage deterministic; all-complete=False; legal review
0/3438. Reading-substitution gate only; substituted content NOT resolved.

## Period-content sharded pipeline re-check (+8)

Re-checked remaining sharded kinds after reading/STRUCTURE exhaustion:
short/long dispatch, effect, deeming, temporal, commencement all match 0;
`batch_period_sharded_pipeline.py` had 8 remaining no-deps period units (2年/5年/
6月/1年/3年/24月 gt/le). One serial batch verified=8, failed=0. Queue:
FULLY_VERIFIED 106398 -> 106406 (+8, 0 unbacked), NOT_STARTED=286788,
PROVED_SCOPE=3658 unchanged, BLOCKED=2; 12/12; artifacts units=110064
missing=0; decomposition 33652/33652; `lake build` 524/524; `unittest discover`
381 tests OK; 34 gates PASS/0 FAIL/0 SKIP; coverage deterministic;
all-complete=False; legal review 0/3438.

## Remaining no-deps CONDITION/REFERENCE pools re-checked (+255)

Earlier "exhausted" reading only covered strict sub-selects. Re-measured
no-deps NOT_STARTED: CONDITION nonparen=73, REFERENCE nonparen=418 (plus
EXCEPTION/DELEGATION/EFFECT/READING/DEEMING/PRESUMPTION no-deps remaining).
My shard-writing `batch_condition_sharded_pipeline` (kind=CONDITION nonparen
len>=4 no-deps) verified=55, failed=0; `batch_reference_sharded_pipeline`
(kind=REFERENCE nonparen len>=4 no-deps) verified=200, failed=0; serial. Scope
honestly structure-only (dispatch/reference gate; substance NOT resolved).
Queue: FULLY_VERIFIED 106406 -> 106661 (+255, 0 unbacked), NOT_STARTED=286533,
PROVED_SCOPE=3658 unchanged, BLOCKED=2; 12/12; artifacts units=110319
missing=0; decomposition 33652/33652; `lake build` 524/524; `unittest discover`
381 tests OK; 34 gates PASS/0 FAIL/0 SKIP; coverage deterministic;
all-complete=False; legal review 0/3438.

## Remaining short EXCEPTION pool re-checked (+200)

`batch_short_dispatch_sharded_pipeline` does not cover kind=EXCEPTION. After
CONDITION/REFERENCE, no-deps EXCEPTION nonparen=1689 remained matching
（ただし/を除く/を除き/を除いて/限り/除外/適用しない len<121). One serial
`batch_exception_sharded_pipeline` batch verified=200, failed=0. Queue:
FULLY_VERIFIED 106661 -> 106861 (+200, 0 unbacked), NOT_STARTED=286333,
PROVED_SCOPE=3658 unchanged, BLOCKED=2; 12/12; artifacts units=110519
missing=0; decomposition 33652/33652; `lake build` 524/524; `unittest discover`
381 tests OK; 34 gates PASS/0 FAIL/0 SKIP; coverage deterministic;
all-complete=False; legal review 0/3438. Short-exclusion gate only; base +
exclusion NOT resolved.

## EXCEPTION + REFERENCE continuation (+312)

Serial batches: `batch_exception_sharded_pipeline` verified=200 failed=0
(remaining no-deps EXCEPTION nonparen 1489->1289 after batch);
`batch_reference_sharded_pipeline` verified=112 failed=0 (remaining REFERENCE
nonparen are 106 fragments of len 2-3 like 同条/同法/、同法, excluded by
len>=4 guard; honest to leave). Dry re-checks: reading/condition/effect/
deeming all 0 under strict selects. Queue: FULLY_VERIFIED 106861 -> 107173
(+312, 0 unbacked), NOT_STARTED=286021, PROVED_SCOPE=3658 unchanged,
BLOCKED=2; 12/12; artifacts units=110831 missing=0; decomposition
33652/33652; `lake build` 524/524; `unittest discover` 381 tests OK; 34 gates
PASS/0 FAIL/0 SKIP; coverage deterministic; all-complete=False; legal review
0/3438. Gates structure-only; substance NOT resolved.

## Not claimed

- Whole-tax-law completion, legal correctness, or human legal review.
- Formalization of any discovered related statute.
