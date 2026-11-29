# Evidence ledger sharding (infrastructure, §1/§6)

Date: 2026-11-30.

`data/verification_evidence.json` reached 99.03 MB, essentially at GitHub's
100 MB hard file limit. It was split into 16 shards under
`data/evidence_shards/shard_<0-f>.json` (~6 MB each), keyed by the first hex
character of the normative id. The legacy single file was removed.

- Records before: 312,794 across 112,455 units.
- After migration: merged shards contain exactly the same 312,794 records and
  112,455 units (asserted byte-for-byte at the parsed-JSON level).
- `task_state.load_evidence()` merges shards when present and falls back to the
  legacy file; `save_evidence()` writes shards once the shard directory exists.
  Both preserve append-only merge semantics.
- `completion_gate_adversary.rule_evidence_ledger()` reads shards relative to
  its root argument, with legacy-file fallback, so its unit tests still pass.

No records, axes, identifiers or status derivation changed — only storage
layout. The audit scripts under `data/evidence_audits/` that hardcode the
legacy path are historical and are not part of the gate suite.
