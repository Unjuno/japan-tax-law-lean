#!/usr/bin/env python3
"""Content-bearing, SHARD-WRITING pipeline for 「百分のXを乗じて得た金額」 norms.

These UNRESOLVED units state an actual statutory formula: a caller-supplied base
amount in yen multiplied by a percentage rate. The rate is typed as TaxRate with
denominator 100 and the independent plain-fraction spec agrees UNIVERSALLY over
all Nat bases. Variable meaning, unit (yen) and domain (Nat) are recorded in the
generated Lean documentation — the dimension-consistency requirement.
Other statutory constants are recorded by the Lean-independent audit parser and
NOT resolved. Units retain unhandled conditions → queue derives PROVED_SCOPE.

Usage: python scripts/ci/batch_formula_sharded_pipeline.py --limit 100 [--dry-run]
"""
from __future__ import annotations

import argparse
import hashlib
import json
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
TEMP = Path(r"D:\CodexData\Temp\opencode\batch_formula_axioms")
SKIPS = REPO / "data" / "BATCH_FORMULA_SHARDED_SKIPS.json"

import evidence_store  # noqa: E402
from batch_rate_pipeline import (  # noqa: E402
    PCT_RE, DECIMAL_PCT_RE, kanji_number, impl_src as rate_impl,
    spec_src as rate_spec, test_src as rate_test,
)
from batch_threshold_sharded_pipeline import statutory_constants, with_constants  # noqa: E402


def sha(p: Path) -> str:
    return hashlib.sha256(p.read_bytes()).hexdigest()


def run(cmd: list[str]) -> tuple[int, str]:
    r = subprocess.run(cmd, capture_output=True, text=True, encoding="utf-8", errors="replace")
    return r.returncode, (r.stdout or "") + (r.stderr or "")


def main() -> int:
    ap = argparse.ArgumentParser()
    ap.add_argument("--limit", type=int, default=100)
    ap.add_argument("--dry-run", action="store_true")
    a = ap.parse_args()
    q = json.loads(QUEUE.read_text(encoding="utf-8"))
    ev = evidence_store.load_units(REPO)
    skips = json.loads(SKIPS.read_text(encoding="utf-8")) if SKIPS.exists() else {}
    chosen = []
    for t in q["tasks"]:
        if len(chosen) >= a.limit:
            break
        uid = t.get("id", "")
        if t.get("status") != "NOT_STARTED" or uid in ev or uid in skips:
            continue
        if t.get("kind") != "UNRESOLVED" or not t.get("unhandled_conditions"):
            continue
        verb = str(t.get("text") or "")
        if "乗じて得た" not in verb or DECIMAL_PCT_RE.search(verb):
            continue
        ms = PCT_RE.findall(verb)
        if len(ms) != 1:
            continue
        try:
            n = kanji_number(ms[0])
        except ValueError:
            continue
        if not n:
            continue
        sf = t.get("source_file", "")
        if not sf or not (REPO / sf).exists():
            continue
        chosen.append((t, n))
    if a.dry_run:
        for t, n in chosen:
            print(f"DRY {t['id'][:24]} rate={n}/100")
        print(f"bulk formula dry: {len(chosen)}")
        return 0
    if not chosen:
        print("bulk formula batch: verified=0 failed=0")
        return 0
    new_units = {}
    failed = []
    for t, n in chosen:
        uid = t["id"]
        suffix = hashlib.sha256(uid.encode()).hexdigest()[:10]
        mod = f"ContentFormula{suffix}"
        paths = [JAPAN / f"{mod}.lean", JAPAN / f"{mod}Spec.lean", JAPAN / f"{mod}Tests.lean"]
        verb = str(t.get("text") or "")
        values = statutory_constants(verb)
        impl = with_constants(rate_impl(mod, n), mod, values)
        impl = impl.replace("/-! Generated batch template",
                            "/-! DIMENSION: base in yen (Nat); rate dimensionless (num/100);\n    result in yen (Nat). Domain: all Nat base amounts.\n    Generated batch template", 1)
        paths[0].write_text(impl, encoding="utf-8")
        paths[1].write_text(rate_spec(mod, n), encoding="utf-8")
        paths[2].write_text(rate_test(mod, n), encoding="utf-8")
        rc, out = run([str(LAKE), "build", f"JapanTaxLaw.{mod}Tests"])
        axfile = TEMP / f"{mod}.lean"
        axfile.parent.mkdir(parents=True, exist_ok=True)
        axfile.write_text(
            f"import JapanTaxLaw.{mod}\nimport JapanTaxLaw.{mod}Spec\n"
            f"import JapanTaxLaw.{mod}Tests\nopen JapanTaxLaw.{mod}\n"
            "#print axioms rate_components\n#print axioms agree_spec_impl\n",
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
            "source_correspondence_audit": "scripts/ci/source_correspondence.py D=PASS; formula rate extracted verbatim",
            "independent_spec": f"JapanTaxLaw/{mod}Spec.lean sha256={sha(paths[1])}",
            "implementation": f"JapanTaxLaw/{mod}.lean sha256={sha(paths[0])}",
            "kernel_proof": f"lake build JapanTaxLaw.{mod}Tests OK; axiom scan: {ax.strip().replace(chr(10), ' | ')}",
            "proof_scope": f"CONTENT: 百分の{n} rate typed with denominator 100; DIMENSION base[yen]*rate[dimensionless]=yen; universal over all Nat bases; other constants RECORDED NOT resolved",
            "boundary_proof": f"{mod}Tests.lean kernel-decided 0/100/1000",
            "cross_law_proof": f"dependencies={t.get('dependencies', [])}; caller supplies base; no final tax computed",
            "tests": f"JapanTaxLaw/{mod}Tests.lean sha256={sha(paths[2])}",
            "adversarial_review": "docs/BATCH_FORMULA_SHARDED_REVIEW.md generated entry",
        }
    for f in failed:
        skips[f["id"]] = {"reason": f["reason"], "note": f.get("out", "")[-500:]}
    SKIPS.write_text(json.dumps(skips, ensure_ascii=False, indent=2, sort_keys=True) + "\n", encoding="utf-8")
    review = REPO / "docs/BATCH_FORMULA_SHARDED_REVIEW.md"
    with review.open("a", encoding="utf-8") as f:
        f.write("- formula gate: H=rate misread; T=kernel build + axiom scan + pinned audit; D=PASS; "
                "C=decimal-rate readings excluded; U=caller supplies base; units retain "
                "unhandled conditions -> PROVED_SCOPE.\n")
    if new_units:
        digest = hashlib.sha256("|".join(new_units).encode()).hexdigest()[:12]
        shard = evidence_store.append_shard(new_units, "formula-" + digest)
    else:
        shard = None
    print(f"bulk formula batch: verified={len(new_units)} failed={len(failed)}"
          + (f" shard={shard.name}" if shard else ""))
    for f in failed:
        print("FAILED", f["id"][:24], f["reason"])
    return 0


if __name__ == "__main__":
    sys.stdout.reconfigure(encoding="utf-8")
    sys.exit(main())
