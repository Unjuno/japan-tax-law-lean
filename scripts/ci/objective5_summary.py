#!/usr/bin/env python3
"""Objective §5 separate coverage counts, derived only from durable ledgers.

Never derives completion from names, file existence or numbers that merely
match. Passing this script only means the summary was regenerated; it does NOT
claim that all target obligations are complete.
"""
from __future__ import annotations

import json
import sys
from pathlib import Path

REPO = Path(__file__).resolve().parents[2]
sys.path.insert(0, str(REPO / "scripts" / "ci"))
import task_state as st  # noqa: E402

QUEUE = REPO / "build" / "task_queue.json"
OUT = REPO / "docs" / "OBJECTIVE5_SUMMARY.md"


def main() -> int:
    q = json.loads(QUEUE.read_text(encoding="utf-8"))
    tasks = q["tasks"]
    ev = st.load_evidence()["records"]
    state = st.load_state()["units"]

    def has(uid: str, axis: str) -> bool:
        return any(r.get("axis") == axis for r in ev.get(uid, []))

    counts = {
        "all_target_version_units": len(tasks),
        "decomposed_classified_units": sum(
            1 for t in tasks if (t.get("norm_type") or "UNCLASSIFIED") != "UNCLASSIFIED"
        ),
        "source_acquired_units": sum(1 for t in tasks if has(t["normative_id"], "SOURCE_LOCATION")),
        "partial_units": sum(1 for t in tasks if t.get("status") == "PARTIAL"),
        "fully_verified_units": sum(1 for t in tasks if t.get("status") == "FULLY_VERIFIED"),
        "proved_scope_units": sum(1 for t in tasks if t.get("status") == "PROVED_SCOPE"),
        "blocked_units": sum(1 for t in tasks if t.get("status") == "BLOCKED"),
        "source_fidelity_audited_units": sum(
            1 for t in tasks
            if has(t["normative_id"], "SOURCE_CORRESPONDENCE_AUDIT")
            or has(t["normative_id"], "ADVERSARIAL_REVIEW")
        ),
        "independent_adversarial_units": sum(
            1 for t in tasks if has(t["normative_id"], "ADVERSARIAL_REVIEW")
        ),
        "human_legal_reviewed_units": sum(
            1 for t in tasks if has(t["normative_id"], "LEGAL_REVIEW")
        ),
        "units_with_unresolved_conditions": sum(
            1 for t in tasks if t.get("unresolved_conditions")
        ),
        "unresolved_condition_instances": sum(
            len(t.get("unresolved_conditions") or []) for t in tasks
        ),
        "units_with_owner": sum(1 for u in state.values() if u.get("owner")),
    }
    lines = [
        "# Objective §5 — separate coverage counts",
        "",
        "Machine-generated: `python scripts/ci/objective5_summary.py`.",
        "Derived from `build/task_queue.json`, the sharded evidence ledger and",
        "`data/task_state.json` only. These are separate coverage measures;",
        "regenerating this file is NOT a completion claim.",
        "",
        "| measure | count |",
        "|---|---:|",
    ]
    lines += [f"| {k} | {v} |" for k, v in counts.items()]
    lines += [
        "",
        "Completion requires all target-version norms decomposed, formalized,",
        "kernel-proved and source-audited; the counts above are reported separately",
        "and no completion verdict is derived from them.",
        "",
    ]
    OUT.write_text("\n".join(lines), encoding="utf-8")
    print("objective5 summary:", json.dumps(counts, sort_keys=True))
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
