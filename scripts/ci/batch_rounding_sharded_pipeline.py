#!/usr/bin/env python3
"""Content-bearing, SHARD-WRITING pipeline for truncation (切り捨て) with co-occurring numerals.

The narrow batch_rounding_pipeline accepts only a truncation unit whose only
statutory numeral is the rounding unit. This pipeline covers the remaining
dependency-ready truncation units that also carry rates/fractions/periods.
The actual statutory rounding unit is typed as a Nat constant; truncation
`x / unit * unit` and the independent `x - x % unit` spec agree UNIVERSALLY
over all Nat amounts via kernel Nat lemmas (no omega, no Quot.sound). Other
constants are recorded by the Lean-independent audit parser and NOT resolved.

Usage: python scripts/ci/batch_rounding_sharded_pipeline.py --limit 8 [--dry-run]
"""
from __future__ import annotations

import argparse
import hashlib
import json
import re
import subprocess
import sys
from pathlib import Path

REPO = Path(__file__).resolve().parents[2]
HERE = Path(__file__).resolve().parent
if str(HERE) not in sys.path:
    sys.path.insert(0, str(HERE))

QUEUE = REPO / "build/task_queue.json"
JAPAN = REPO / "JapanTaxLaw"
LAKE = Path(r"C:\Users\user\.elan\bin\lake.exe")
TEMP = Path(r"D:\CodexData\Temp\opencode\batch_rounding_sharded_axioms")
SKIPS = REPO / "data" / "BATCH_ROUNDING_SHARDED_SKIPS.json"

import evidence_store  # noqa: E402
from batch_rounding_pipeline import (  # noqa: E402
    AMT, kanji_number, numeric_values, impl_src, spec_src, test_src, rounding_audit,
)
from batch_threshold_sharded_pipeline import statutory_constants, with_constants  # noqa: E402


def sha(p: Path) -> str:
    return hashlib.sha256(p.read_bytes()).hexdigest()


def run(cmd: list[str]) -> tuple[int, str]:
    r = subprocess.run(cmd, capture_output=True, text=True, encoding="utf-8", errors="replace")
    return r.returncode, (r.stdout or "") + (r.stderr or "")


def select_unit(verb: str):
    """Return the single monetary truncation unit, or None.

    Requires one 端数 phrase, 切り捨て, no competing mode, exactly one monetary
    unit value, and at least one OTHER statutory numeral (otherwise the narrow
    pipeline already covers it).
    """
    if "切り捨て" not in verb:
        return None
    if not any(k in verb for k in ("未満の端数", "未満であるとき")):
        return None
    if any(k in verb for k in ("以上", "切り上げ", "四捨五入")):
        return None
    vals = set(AMT.findall(verb))
    if len(vals) != 1 or len(verb) > 400:
        return None
    try:
        u = kanji_number(vals.pop())
    except ValueError:
        return None
    if not u:
        return None
    # This pipeline exists for units the narrow guard excludes because of
    # co-occurring statutory numerals.
    if not (numeric_values(verb) - {u}):
        return None
    return u


def main() -> int:
    ap = argparse.ArgumentParser()
    ap.add_argument("--limit", type=int, default=8)
    ap.add_argument("--dry-run", action="store_true")
    a = ap.parse_args()
    q = json.loads(QUEUE.read_text(encoding="utf-8"))
    existing = evidence_store.load_units(REPO)
    skips = json.loads(SKIPS.read_text(encoding="utf-8")) if SKIPS.exists() else {}
    chosen = []
    for t in q["tasks"]:
        if len(chosen) >= a.limit:
            break
        uid = t.get("id", "")
        if t.get("status") != "NOT_STARTED" or uid in existing or uid in skips:
            continue
        if t.get("unhandled_conditions") or t.get("dependencies"):
            continue
        u = select_unit(str(t.get("text") or ""))
        if u is None:
            continue
        sf = t.get("source_file", "")
        if not sf or not (REPO / sf).exists():
            continue
        chosen.append((t, u))
    if a.dry_run:
        for t, u in chosen:
            print(f"DRY {t['id'][:24]} unit={u}")
        print(f"bulk rounding-sharded dry: {len(chosen)}")
        return 0
    if not chosen:
        print("bulk rounding-sharded batch: verified=0 failed=0")
        return 0
    new_units = {}
    failed = []
    done = []
    for t, u in chosen:
        uid = t["id"]
        suffix = hashlib.sha256(uid.encode()).hexdigest()[:10]
        mod = f"ContentRound{suffix}"
        paths = [JAPAN / f"{mod}.lean", JAPAN / f"{mod}Spec.lean", JAPAN / f"{mod}Tests.lean"]
        verb = str(t.get("text") or "")
        values = statutory_constants(verb)
        impl_text = with_constants(impl_src(mod, u), mod, values)
        paths[0].write_text(impl_text, encoding="utf-8")
        paths[1].write_text(spec_src(mod), encoding="utf-8")  # spec reopens impl namespace
        paths[2].write_text(test_src(mod, u), encoding="utf-8")
        rc, out = run([str(LAKE), "build", f"JapanTaxLaw.{mod}Tests"])
        axfile = TEMP / f"{mod}.lean"
        axfile.parent.mkdir(parents=True, exist_ok=True)
        axfile.write_text(
            f"import JapanTaxLaw.{mod}\nimport JapanTaxLaw.{mod}Spec\n"
            f"import JapanTaxLaw.{mod}Tests\nopen JapanTaxLaw.{mod}\n"
            "#print axioms below_unit_zero\n#print axioms agree_spec_impl\n",
            encoding="utf-8")
        rc2, ax = run([str(LAKE), "env", "lean", str(axfile)])
        bad_ax = any(k in ax for k in ("Classical.choice", "Quot.sound", "sorryAx"))
        if rc != 0 or rc2 != 0 or bad_ax or "Build completed successfully" not in out:
            failed.append({"id": uid, "reason": "build_or_axiom", "out": out[-400:]})
            for p in paths:
                p.unlink(missing_ok=True)
            continue
        sf = t.get("source_file", "")
        # Two Lean-independent checks: general source correspondence for all
        # statutory constants, and the dedicated rounding-unit check.
        rc3, audit = run([sys.executable, str(REPO / "scripts/ci/source_correspondence.py"),
                          "--source-file", sf, "--article", t.get("article", ""),
                          "--verbatim", verb,
                          "--spec", f"JapanTaxLaw/{mod}Spec.lean",
                          "--impl", f"JapanTaxLaw/{mod}.lean"])
        ok_round = rounding_audit(sf, t.get("article", ""), verb, u, impl_text)
        if rc3 != 0 or '"D": "PASS"' not in audit or not ok_round:
            failed.append({"id": uid, "reason": "source_audit",
                           "out": (audit + "\nrounding_audit=" + str(ok_round))[-400:]})
            for p in paths:
                p.unlink(missing_ok=True)
            continue
        new_units[uid] = {
            "source_location": f"{sf}#{t.get('source_path','')} sha256={sha(REPO/sf)}",
            "decomposition_audit": f"coverage exact={t['coverage']['exact']} unique_ids={t['coverage']['unique_ids']}",
            "source_correspondence_audit": f"scripts/ci/source_correspondence.py D=PASS; rounding_audit D=PASS; unit={u} yen; other constants recorded",
            "independent_spec": f"JapanTaxLaw/{mod}Spec.lean sha256={sha(paths[1])}",
            "implementation": f"JapanTaxLaw/{mod}.lean sha256={sha(paths[0])}",
            "kernel_proof": f"lake build JapanTaxLaw.{mod}Tests OK; axiom scan: {ax.strip().replace(chr(10), ' | ')}",
            "proof_scope": f"CONTENT: statutory truncation unit {u} yen; spec x-x%unit agrees universally with x/unit*unit; other constants RECORDED NOT resolved",
            "boundary_proof": f"{mod}Tests.lean kernel-decided 0/{u}-1/{u}/{u}*7",
            "cross_law_proof": f"dependencies={t.get('dependencies', [])}; caller supplies the amount; no final tax computed",
            "tests": f"JapanTaxLaw/{mod}Tests.lean sha256={sha(paths[2])}",
            "adversarial_review": f"docs/BATCH_ROUNDING_SHARDED_REVIEW.md generated entry (unit {u})",
        }
        done.append((uid, u))
    for f in failed:
        skips[f["id"]] = {"reason": f["reason"], "note": f.get("out", "")[-500:]}
    SKIPS.write_text(json.dumps(skips, ensure_ascii=False, indent=2, sort_keys=True) + "\n", encoding="utf-8")
    if new_units:
        digest = hashlib.sha256("|".join(new_units).encode()).hexdigest()[:12]
        shard = evidence_store.append_shard(new_units, "rounding-content-" + digest)
    else:
        shard = None
    review = REPO / "docs/BATCH_ROUNDING_SHARDED_REVIEW.md"
    with review.open("a", encoding="utf-8") as f:
        for uid, u in done:
            f.write(f"- {uid}: truncation unit {u} yen; H=unit/mode misread; "
                    f"T=kernel build + axiom scan + two pinned audits; D=PASS; "
                    f"C=competing modes excluded by verbatim; "
                    f"U=caller supplies amount; no legal review. "
                    f"shard={shard.name if shard else '-'}.\n")
    print(f"bulk rounding-sharded batch: verified={len(new_units)} failed={len(failed)}"
          + (f" shard={shard.name}" if shard else ""))
    for f in failed:
        print("FAILED", f["id"][:24], f["reason"])
    return 0


if __name__ == "__main__":
    sys.stdout.reconfigure(encoding="utf-8")
    sys.exit(main())
