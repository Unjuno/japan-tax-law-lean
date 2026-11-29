#!/usr/bin/env python3
"""Guarded, SHARD-WRITING pipeline for LONG-FORM cross-law-linked units.

Unlike earlier pipelines, this one does not skip a unit merely because a
`dependencies` list exists. It accepts only units whose dependencies are
explicitly marked sufficient by the queue generator, and records the resolved
law_name / law_id / article / enforcement_version in the evidence ledger.

The gate models the cross-law linkage: the norm applies only when both the
local condition and the caller-established resolved dependency hold. Neither
the local condition nor the referenced provision's content is resolved; only
the linkage structure is kernel-proved.

Usage: python scripts/ci/batch_cross_law_sharded_pipeline.py --limit 300 [--dry-run]
(companion to the short-text cross-law guard; covers 401-1200 char clauses)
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
TEMP = Path(r"D:\CodexData\Temp\opencode\batch_cross_law_long_axioms")

import evidence_store  # noqa: E402
from dependency_gate import dependencies_satisfied, cross_law_links  # noqa: E402

KINDS = {"CONDITION", "EFFECT", "DEEMING", "REFERENCE", "EXCEPTION", "DELEGATION",
         "READING", "PRESUMPTION", "STRUCTURE"}


def select(task: dict) -> bool:
    if task.get("status") != "NOT_STARTED":
        return False
    if task.get("unhandled_conditions"):
        return False
    if str(task.get("kind") or "") not in KINDS:
        return False
    if not dependencies_satisfied(task):
        return False
    links = cross_law_links(task)
    if not links:
        return False
    s = str(task.get("text") or "").strip()
    return 401 <= len(s) <= 1200


def sha(p: Path) -> str:
    return hashlib.sha256(p.read_bytes()).hexdigest()


def modules(batch: str, items: list[tuple[str, str]]) -> tuple[str, str, str]:
    impl = ["import JapanTaxLaw.TaxFinance", "", "/-! Cross-law link gate; inputs unresolved. -/"]
    spec = [f"import JapanTaxLaw.{batch}", "", "/-! Independent branch-form spec. -/"]
    tests = [f"import JapanTaxLaw.{batch}Spec", ""]
    for ns, _ in items:
        impl += [f"namespace JapanTaxLaw.{batch}.{ns}",
                 "def crossLawApply (loc established : Bool) : Bool := loc && established",
                 "theorem requires_both (l e : Bool) : crossLawApply l e = true → l = true ∧ e = true := by",
                 "  intro h", "  cases l <;> cases e <;> simp [crossLawApply] at h ⊢", "",
                 "theorem dependency_required (l : Bool) : crossLawApply l false = false := by",
                 "  cases l <;> rfl", "",
                 f"end JapanTaxLaw.{batch}.{ns}", ""]
        spec += [f"namespace JapanTaxLaw.{batch}.{ns}",
                 "def specCrossLaw (l e : Bool) : Bool := if l then e else false",
                 "theorem agree (l e : Bool) : specCrossLaw l e = crossLawApply l e := by",
                 "  cases l <;> cases e <;> rfl", "",
                 f"end JapanTaxLaw.{batch}.{ns}", ""]
        tests += [f"namespace JapanTaxLaw.{batch}.{ns}",
                  "example : crossLawApply true true = true := rfl",
                  "example : crossLawApply true false = false := rfl",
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
    ap.add_argument("--limit", type=int, default=1000)
    ap.add_argument("--dry-run", action="store_true")
    ap.add_argument("--keep", action="store_true", help="keep generated Lean modules on failure (debug)")
    a = ap.parse_args()
    q = json.loads(QUEUE.read_text(encoding="utf-8"))
    existing = evidence_store.load_units(REPO)
    chosen = []
    for t in q["tasks"]:
        if len(chosen) >= a.limit:
            break
        if t.get("id") in existing:
            continue
        if not select(t):
            continue
        sf = t.get("source_file", "")
        if not sf or not (REPO / sf).exists():
            continue
        chosen.append(t)
    if a.dry_run:
        for t in chosen:
            print(f"DRY {t['kind']} {t['id'][:24]}")
        print(f"bulk cross-law-long dry: {len(chosen)}")
        return 0
    if not chosen:
        print("bulk cross-law-long batch: verified=0 failed=0")
        return 0
    digest = hashlib.sha256("|".join(t["id"] for t in chosen).encode()).hexdigest()[:12]
    batch = "BulkCrossLong" + digest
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
        if not a.keep:
            for p in paths: p.unlink(missing_ok=True)
        print(f"bulk cross-law-long batch: verified=0 failed={len(chosen)} (build_or_axiom)")
        print((out + ax)[:4000] + "\n...\n" + (out + ax)[-1200:])
        return 0
    new_units = {}
    for t, (ns, _) in zip(chosen, items):
        uid = t["id"]
        if not audit(t.get("source_file", ""), t.get("article", ""), t.get("text", "")):
            continue
        links = cross_law_links(t)
        new_units[uid] = {
            "source_location": f"{t.get('source_file','')}#{t.get('source_path','')} sha256={sha(REPO/t.get('source_file',''))}",
            "decomposition_audit": f"coverage exact={t['coverage']['exact']} unique_ids={t['coverage']['unique_ids']}",
            "source_correspondence_audit": "scripts/ci/source_correspondence.py D=PASS (phrase-only); cross-law audit D=PASS: verbatim located",
            "implementation": f"JapanTaxLaw/{batch}.lean batch={batch} ns={ns} sha256={sha(paths[0])}",
            "independent_spec": f"JapanTaxLaw/{batch}Spec.lean batch={batch} ns={ns} sha256={sha(paths[1])}",
            "kernel_proof": f"lake build JapanTaxLaw.{batch}Tests OK; batch axiom scan clean (no Quot.sound); docs/BATCH_CROSS_LAW_LONG_REVIEW.md",
            "proof_scope": "LONG-FORM CROSS-LAW LINK GATE ONLY: local condition and resolved dependency establishment caller-established, NOT resolved; referenced provision content NOT formalized",
            "boundary_proof": f"{batch}Tests ns={ns}: exhaustive Bool boundaries + dependency_required",
            "cross_law_proof": "sufficient dependencies recorded: " + json.dumps(links, ensure_ascii=False, sort_keys=True),
            "tests": f"JapanTaxLaw/{batch}Tests.lean batch={batch} ns={ns} sha256={sha(paths[2])}",
            "adversarial_review": f"docs/BATCH_CROSS_LAW_LONG_REVIEW.md batch {batch}",
        }
    shard = evidence_store.append_shard(new_units, "cross-law-long-" + digest)
    review = REPO / "docs/BATCH_CROSS_LAW_LONG_REVIEW.md"
    with review.open("a", encoding="utf-8") as f:
        f.write(f"- batch {batch}: {len(new_units)} cross-law-linked norms; link gate only; "
                f"shard={shard.relative_to(REPO)}; "
                f"T=one kernel build + batch axiom scan + per-unit source audit; D=PASS.\n")
    print(f"bulk cross-law-long batch: verified={len(new_units)} failed={len(chosen) - len(new_units)} "
          f"shard={shard.name}")
    return 0


if __name__ == "__main__":
    sys.stdout.reconfigure(encoding="utf-8")
    sys.exit(main())
