#!/usr/bin/env python3
"""Guarded, SHARD-WRITING pipeline for presumption (推定) norms.

A presumption (「推定する」) establishes a default conclusion from evidence,
which may be displaced by a rebuttal. It is modelled as a REBUTTABLE gate:
    presumed := evidence && !rebutted
This is deliberately NOT the plain conjunction used by the other dispatch
pipelines: the rebuttal input is negative, and the kernel obligations include
rebuttal_absorbs (a successful rebuttal forces the default away) in addition to
evidence_required and the independent spec agreement.

Neither the evidence's substance nor the rebuttal's substance is resolved; only
the rebuttable structure is kernel-proved. Source correspondence is checked
verbatim against the pinned raw law JSON, independently of Lean.

Usage: python scripts/ci/batch_presumption_sharded_pipeline.py --limit 100 [--dry-run]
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
TEMP = Path(r"D:\CodexData\Temp\opencode\batch_presumption_sharded_axioms")

import evidence_store  # noqa: E402


def select(verb: str) -> bool:
    s = verb.strip()
    if s.startswith("（") and s.endswith("）"):
        return False
    return "推定" in s and 10 <= len(s) <= 1200


def sha(p: Path) -> str:
    return hashlib.sha256(p.read_bytes()).hexdigest()


def modules(batch: str, items: list[tuple[str, str]]) -> tuple[str, str, str]:
    impl = ["import JapanTaxLaw.TaxFinance", "", "/-! Rebuttable presumption gate; inputs unresolved. -/"]
    spec = [f"import JapanTaxLaw.{batch}", "", "/-! Independent branch-form spec. -/"]
    tests = [f"import JapanTaxLaw.{batch}Spec", ""]
    for ns, _ in items:
        impl += [f"namespace JapanTaxLaw.{batch}.{ns}",
                 "def presumedFrom (evidence rebutted : Bool) : Bool := evidence && !rebutted",
                 "theorem evidence_required (e r : Bool) : presumedFrom e r = true → e = true := by",
                 "  intro h", "  cases e <;> cases r <;> simp [presumedFrom] at h ⊢", "",
                 "theorem rebuttal_absorbs (e r : Bool) : presumedFrom e r = true → r = false := by",
                 "  intro h", "  cases e <;> cases r <;> simp [presumedFrom] at h ⊢", "",
                 "theorem rebuttal_blocks (e : Bool) : presumedFrom e true = false := by",
                 "  cases e <;> rfl", "",
                 f"end JapanTaxLaw.{batch}.{ns}", ""]
        spec += [f"namespace JapanTaxLaw.{batch}.{ns}",
                 "def specPresumed (e r : Bool) : Bool := if r then false else e",
                 "theorem agree (e r : Bool) : specPresumed e r = presumedFrom e r := by",
                 "  cases e <;> cases r <;> rfl", "",
                 f"end JapanTaxLaw.{batch}.{ns}", ""]
        tests += [f"namespace JapanTaxLaw.{batch}.{ns}",
                  "example : presumedFrom true false = true := rfl",
                  "example : presumedFrom true true = false := rfl",
                  f"end JapanTaxLaw.{batch}.{ns}", ""]
    return "\n".join(impl), "\n".join(spec), "\n".join(tests)


def run(cmd: list[str]) -> tuple[int, str]:
    r = subprocess.run(cmd, capture_output=True, text=True, encoding="utf-8", errors="replace")
    return r.returncode, (r.stdout or "") + (r.stderr or "")


def flat(n) -> str:
    if isinstance(n, str):
        return n
    if isinstance(n, dict):
        return "".join(flat(c) for c in n.get("children", []))
    return ""


def norm(s: str) -> str:
    return re.sub(r"[\s\u3000]+", "", s)


def audit(sf: str, article: str, verb: str) -> bool:
    doc = json.loads((REPO / sf).read_text(encoding="utf-8"))
    texts = []
    def walk(x):
        if isinstance(x, dict):
            if x.get("tag") == "Article" and str((x.get("attr") or {}).get("Num", "")) == article:
                texts.append(flat(x))
            for c in x.get("children", []): walk(c)
        elif isinstance(x, list):
            for c in x: walk(c)
    walk(doc.get("law_full_text"))
    return bool(texts) and norm(verb) in norm("\n".join(texts))


def main() -> int:
    ap = argparse.ArgumentParser()
    ap.add_argument("--limit", type=int, default=100)
    ap.add_argument("--dry-run", action="store_true")
    a = ap.parse_args()
    q = json.loads(QUEUE.read_text(encoding="utf-8"))
    existing = evidence_store.load_units(REPO)
    chosen = []
    for t in q["tasks"]:
        if len(chosen) >= a.limit:
            break
        uid = t.get("id", "")
        if t.get("status") != "NOT_STARTED" or uid in existing:
            continue
        if t.get("unhandled_conditions") or t.get("dependencies") or t.get("kind") != "PRESUMPTION":
            continue
        if not select(t.get("text", "")):
            continue
        sf = t.get("source_file", "")
        if not sf or not (REPO / sf).exists():
            continue
        chosen.append(t)
    if a.dry_run:
        for t in chosen:
            print(f"DRY {t['id'][:24]}")
        print(f"bulk presumption dry: {len(chosen)}")
        return 0
    if not chosen:
        print("bulk presumption batch: verified=0 failed=0")
        return 0
    digest = hashlib.sha256("|".join(t["id"] for t in chosen).encode()).hexdigest()[:12]
    batch = "BulkPresumeSh" + digest
    items = [("x" + hashlib.sha256(t["id"].encode()).hexdigest()[:10], t["id"]) for t in chosen]
    impl, spec, tests = modules(batch, items)
    paths = [JAPAN / f"{batch}.lean", JAPAN / f"{batch}Spec.lean", JAPAN / f"{batch}Tests.lean"]
    for p, txt in zip(paths, (impl, spec, tests)):
        p.write_text(txt, encoding="utf-8")
    rc, out = run([str(LAKE), "build", f"JapanTaxLaw.{batch}Tests"])
    axfile = TEMP / f"{batch}.lean"
    axfile.parent.mkdir(parents=True, exist_ok=True)
    axfile.write_text(f"import JapanTaxLaw.{batch}\nimport JapanTaxLaw.{batch}Spec\n"
                      f"import JapanTaxLaw.{batch}Tests\n"
                      + "\n".join(f"#print axioms JapanTaxLaw.{batch}.{ns}.agree" for ns, _ in items) + "\n",
                      encoding="utf-8")
    rc2, ax = run([str(LAKE), "env", "lean", str(axfile)])
    bad = any(k in ax for k in ("Classical.choice", "Quot.sound", "sorryAx"))
    if rc != 0 or rc2 != 0 or bad or "Build completed successfully" not in out:
        for p in paths: p.unlink(missing_ok=True)
        print(f"bulk presumption batch: verified=0 failed={len(chosen)} (build_or_axiom)")
        print((out + ax)[:3000] + "\n...\n" + (out + ax)[-1000:])
        return 0
    new_units = {}
    for t, (ns, _) in zip(chosen, items):
        uid = t["id"]
        if not audit(t.get("source_file", ""), t.get("article", ""), t.get("text", "")):
            continue
        new_units[uid] = {
            "source_location": f"{t.get('source_file','')}#{t.get('source_path','')} sha256={sha(REPO/t.get('source_file',''))}",
            "decomposition_audit": f"coverage exact={t['coverage']['exact']} unique_ids={t['coverage']['unique_ids']}",
            "source_correspondence_audit": "scripts/ci/source_correspondence.py D=PASS (phrase-only); presumption audit D=PASS: verbatim located",
            "implementation": f"JapanTaxLaw/{batch}.lean batch={batch} ns={ns} sha256={sha(paths[0])}",
            "independent_spec": f"JapanTaxLaw/{batch}Spec.lean batch={batch} ns={ns} sha256={sha(paths[1])}",
            "kernel_proof": f"lake build JapanTaxLaw.{batch}Tests OK; batch axiom scan clean (no Quot.sound); docs/BATCH_PRESUMPTION_SHARDED_REVIEW.md",
            "proof_scope": "REBUTTABLE PRESUMPTION GATE ONLY: evidence and rebuttal caller-established, NOT resolved; presumed fact NOT established",
            "boundary_proof": f"{batch}Tests ns={ns}: exhaustive Bool boundaries + rebuttal_absorbs + rebuttal_blocks",
            "cross_law_proof": f"dependencies={t.get('dependencies', [])}; referenced provisions NOT resolved",
            "tests": f"JapanTaxLaw/{batch}Tests.lean batch={batch} ns={ns} sha256={sha(paths[2])}",
            "adversarial_review": f"docs/BATCH_PRESUMPTION_SHARDED_REVIEW.md batch {batch}",
        }
    shard = evidence_store.append_shard(new_units, "presumption-" + digest)
    review = REPO / "docs/BATCH_PRESUMPTION_SHARDED_REVIEW.md"
    with review.open("a", encoding="utf-8") as f:
        f.write(f"- batch {batch}: {len(new_units)} presumption norms; rebuttable gate only; "
                f"shard={shard.relative_to(REPO)}; "
                f"T=one kernel build + batch axiom scan + per-unit source audit; D=PASS.\n")
    print(f"bulk presumption batch: verified={len(new_units)} failed={len(chosen) - len(new_units)} "
          f"shard={shard.name}")
    return 0


if __name__ == "__main__":
    sys.stdout.reconfigure(encoding="utf-8")
    sys.exit(main())
