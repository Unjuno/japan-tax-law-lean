#!/usr/bin/env python3
"""Content-bearing, SHARD-WRITING pipeline for UNRESOLVED statutory fractions (X分のY).

The narrow batch_fraction_pipeline accepts only a single fraction with no other
statutory numeral. This pipeline covers the remaining dependency-ready units
carrying exactly one 「den分のnum」 plus co-occurring numerals. The actual
fraction is typed as Nat constants (num, den) and the threshold predicate uses
cross-multiplication (no division); the independent complementary-comparison
spec agrees UNIVERSALLY over all caller-supplied (n,d) pairs. Other statutory
constants are recorded by the Lean-independent audit parser and NOT resolved.

Usage: python scripts/ci/batch_fraction_unresolved_sharded_pipeline.py --limit 8 [--dry-run]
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
TEMP = Path(r"D:\CodexData\Temp\opencode\batch_fraction_unresolved_axioms")
SKIPS = REPO / "data" / "BATCH_FRACTION_UNRESOLVED_SKIPS.json"

import evidence_store  # noqa: E402
from batch_fraction_pipeline import (  # noqa: E402
    kanji_number, FRAC, OTHER, OPS, impl_src, spec_src, test_src,
)
from batch_threshold_sharded_pipeline import statutory_constants, with_constants  # noqa: E402


def sha(p: Path) -> str:
    return hashlib.sha256(p.read_bytes()).hexdigest()


def run(cmd: list[str]) -> tuple[int, str]:
    r = subprocess.run(cmd, capture_output=True, text=True, encoding="utf-8", errors="replace")
    return r.returncode, (r.stdout or "") + (r.stderr or "")


def choose_op(verb: str):
    for word, op in OPS:
        if word in verb:
            return op
    return None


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
        if t.get("kind") != "UNRESOLVED" or not t.get("unhandled_conditions"):
            continue
        verb = str(t.get("text") or "")
        fs = FRAC.findall(verb)
        if len(fs) != 1:
            continue
        if not OTHER.search(FRAC.sub("", verb)):
            continue  # already covered by the narrow fraction pipeline
        op = choose_op(verb)
        if not op:
            continue
        try:
            den, num = kanji_number(fs[0][0]), kanji_number(fs[0][1])
        except ValueError:
            continue
        if den == 0:
            continue
        sf = t.get("source_file", "")
        if not sf or not (REPO / sf).exists():
            continue
        chosen.append((t, num, den, op))
    if a.dry_run:
        for t, num, den, op in chosen:
            print(f"DRY {t['id'][:24]} {den}分の{num} {op}")
        print(f"bulk fraction-unresolved dry: {len(chosen)}")
        return 0
    if not chosen:
        print("bulk fraction-unresolved batch: verified=0 failed=0")
        return 0
    new_units = {}
    failed = []
    done = []
    for t, num, den, op in chosen:
        uid = t["id"]
        suffix = hashlib.sha256(uid.encode()).hexdigest()[:10]
        mod = f"FracUnres{suffix}"
        paths = [JAPAN / f"{mod}.lean", JAPAN / f"{mod}Spec.lean", JAPAN / f"{mod}Tests.lean"]
        verb = str(t.get("text") or "")
        values = statutory_constants(verb)
        paths[0].write_text(with_constants(impl_src(mod, num, den, op), mod, values), encoding="utf-8")
        paths[1].write_text(spec_src(mod, op), encoding="utf-8")
        paths[2].write_text(test_src(mod, den), encoding="utf-8")
        rc, out = run([str(LAKE), "build", f"JapanTaxLaw.{mod}Tests"])
        axfile = TEMP / f"{mod}.lean"
        axfile.parent.mkdir(parents=True, exist_ok=True)
        axfile.write_text(
            f"import JapanTaxLaw.{mod}\nimport JapanTaxLaw.{mod}Spec\n"
            f"import JapanTaxLaw.{mod}Tests\nopen JapanTaxLaw.{mod}\n"
            "#print axioms sample_true\n#print axioms sample_false\n#print axioms agree_spec_impl\n",
            encoding="utf-8")
        rc2, ax = run([str(LAKE), "env", "lean", str(axfile)])
        bad_ax = any(k in ax for k in ("Classical.choice", "Quot.sound", "sorryAx"))
        if rc != 0 or rc2 != 0 or bad_ax or "Build completed successfully" not in out:
            failed.append({"id": uid, "reason": "build_or_axiom", "out": out[-400:]})
            for p in paths:
                p.unlink(missing_ok=True)
            continue
        sf = t.get("source_file", "")
        rc3, audit = run([sys.executable, str(REPO / "scripts/ci/source_correspondence.py"),
                          "--source-file", sf, "--article", t.get("article", ""),
                          "--verbatim", verb,
                          "--spec", f"JapanTaxLaw/{mod}Spec.lean",
                          "--impl", f"JapanTaxLaw/{mod}.lean"])
        if rc3 != 0 or '"D": "PASS"' not in audit:
            failed.append({"id": uid, "reason": "source_audit", "out": audit[-400:]})
            for p in paths:
                p.unlink(missing_ok=True)
            continue
        new_units[uid] = {
            "source_location": f"{sf}#{t.get('source_path','')} sha256={sha(REPO/sf)}",
            "decomposition_audit": f"coverage exact={t['coverage']['exact']} unique_ids={t['coverage']['unique_ids']}",
            "source_correspondence_audit": f"scripts/ci/source_correspondence.py D=PASS; fraction={den}分の{num} ({op}); other constants recorded",
            "independent_spec": f"JapanTaxLaw/{mod}Spec.lean sha256={sha(paths[1])}",
            "implementation": f"JapanTaxLaw/{mod}.lean sha256={sha(paths[0])}",
            "kernel_proof": f"lake build JapanTaxLaw.{mod}Tests OK; axiom scan: {ax.strip().replace(chr(10), ' | ')}",
            "proof_scope": f"CONTENT: actual fraction {den}分の{num}; cross-multiplied threshold, complementary spec universal over all caller (n,d); other constants RECORDED NOT resolved",
            "boundary_proof": f"{mod}Tests.lean kernel-decided 0/1/2 with den={den}",
            "cross_law_proof": f"dependencies={t.get('dependencies', [])}; caller supplies numerator/denominator; no final tax computed",
            "tests": f"JapanTaxLaw/{mod}Tests.lean sha256={sha(paths[2])}",
            "adversarial_review": f"docs/BATCH_FRACTION_UNRESOLVED_REVIEW.md generated entry ({den}分の{num} {op})",
        }
        done.append((uid, num, den, op))
    for f in failed:
        skips[f["id"]] = {"reason": f["reason"], "note": f.get("out", "")[-500:]}
    SKIPS.write_text(json.dumps(skips, ensure_ascii=False, indent=2, sort_keys=True) + "\n", encoding="utf-8")
    if new_units:
        digest = hashlib.sha256("|".join(new_units).encode()).hexdigest()[:12]
        shard = evidence_store.append_shard(new_units, "fraction-unresolved-" + digest)
    else:
        shard = None
    review = REPO / "docs/BATCH_FRACTION_UNRESOLVED_REVIEW.md"
    with review.open("a", encoding="utf-8") as f:
        for uid, num, den, op in done:
            f.write(f"- {uid}: fraction {den}分の{num} ({op}); H=fraction/op misread; "
                    f"T=kernel build + axiom scan + pinned audit; D=PASS; "
                    f"C=other comparisons excluded by verbatim; "
                    f"U=caller supplies n,d; no legal review. "
                    f"shard={shard.name if shard else '-'}.\n")
    print(f"bulk fraction-unresolved batch: verified={len(new_units)} failed={len(failed)}"
          + (f" shard={shard.name}" if shard else ""))
    for f in failed:
        print("FAILED", f["id"][:24], f["reason"])
    return 0


if __name__ == "__main__":
    sys.stdout.reconfigure(encoding="utf-8")
    sys.exit(main())
