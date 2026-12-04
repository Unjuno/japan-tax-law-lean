# Codex continuation record — 2026-12-04

This record preserves the inspected baseline and resumable technical state. It
is not a completion or legal-correctness claim.

## Baseline and workspace

- Repository: `Unjuno/japan-tax-law-lean`
- Fetched `origin/main`: `3df4bd022b6e3e5b3657befc4583ba35d592b0fd`
  (`Formalize approval-date recorded cell`, PR #1125; 2026-12-04).
- The provided workspace had no checkout or prior local files. A shallow clone
  of `main` was created at `/workspace/japan-tax-law-lean`; the checkout was
  clean before this continuation's documentation and ledger updates.
- Remote lists 1,213 branches. At least the ten newest open PRs were inspected.
  PR #1126 is based on this `main` SHA; PR #1121 is an open gift-tax regression
  candidate based on an older SHA. Other old branches and PRs were not deleted
  or closed because unique evidence transfer and complete diff review were not
  established. No remote agent process state is exposed by this workspace.

## Verification observed

- GitHub Actions run `47257337623` for baseline `3df4bd0` completed successfully
  (`Lean & Audit verification`, run 4641). This is the current-main CI evidence,
  not a local build result or evidence for later changes.
- Local `python scripts/ci/run_python_gates.py`: 59 gates ran, 0 skipped, all
  present gates passed. This ran on the baseline with the initial single-agent
  policy edits, before the coordinator/selector wording update and this record.
- `python scripts/ci/check_no_sorry.py`: no forbidden placeholders in tracked
  Lean sources.
- Local queue invariants: 17/17 passed; merged artifact guard: 3,270 protected
  artifacts intact; evidence references: 7,000/7,000 resolved for 1,418
  evidence-backed units.
- Structural sweep: 325 source snapshots parsed and audited, 2 unresolved
  inventory records retained, 3,438 structural candidates, 0 verified anomaly.
  These candidates are unconfirmed and are not findings of legal defects.
- The environment has no `lake` or Lean executable. No local Lean build or
  axiom probe was run. The successful GitHub workflow on the baseline supplies
  the available Lean build evidence for that SHA.

## Measured scope and resumable work

- Queue snapshot remains 396,854 normative units: 1,418 `FULLY_VERIFIED`,
  395,434 `NOT_STARTED`, 2 `BLOCKED`; human legal review remains pending.
- Generated progress history and evidence-reference audit were refreshed from
  the current main and committed evidence. The queue/state and scope-map
  regenerations were semantically identical to committed content; their
  line-ending-only changes were discarded.
- The three verification lanes remain in scope and are worked sequentially by
  one agent. FORMALIZE / PROVE / CHALLENGE / VERIFY are evidence stages, not
  separate agent assignments. The claims ledger has three RELEASED entries and
  no ACTIVE claim. Existing claim records and branches are preserved until
  provenance and unique artifacts are checked.
- Next priority: independently rederive the interaction among Inheritance Tax
  Act arts. 21-5 and 21-7 and Special Measures Act arts. 70-2-4 and 70-2-5 from
  the pinned 2026-04-01/2026-11-01 source snapshots; compare the limited models
  in `GiftTax.lean` and `SpecialGiftRate.lean`; then review PR #1121's actual
  diff on current `main`, including its CI and exact proof scope. Do not infer
  full cross-law treatment from the existing rate-table theorem. No legal
  defect has been concluded.

## Resume steps

1. Fetch `origin/main` and recheck the base SHA, worktree, `AGENTS.md`, claims,
   open PRs, and the generated ledgers.
2. Reuse the pinned raw law JSON and existing GiftTax/SpecialGiftRate modules;
   do not recreate them. Resolve the stated cross-law priority with exact source
   coordinates and preserve unresolved application facts as such.
3. Recheck branch/PR artifact overlap and verification evidence before any
   integration or cleanup. Run the required CI on the resulting commit.
