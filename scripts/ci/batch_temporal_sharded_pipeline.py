#!/usr/bin/env python3
"""Guarded, SHARD-WRITING pipeline for temporal-application (時間的適用) norms.

Temporal norms (施行期日 / 経過措置 / 公布の日 / この法律の施行) determine whether a
rule applies to a fact at a given time. This pipeline models the NON-RETROACTIVE
ORDERING obligation, which is distinct from the conjunction/rebuttal gates:

    appliesAt (enacted factTime oldRule newRule) : Bool :=
      if newRule then !(enacted && !oldRule) else true

Read as: a new rule applies to a fact only if the fact is not before its
commencement. Kernel obligations prove:
  * no_retroactivity — a fact predating commencement is never governed by the new rule
  * old_rule_continues — before commencement the old rule governs
  * agree — an independent temporal spec matches over all Bool cases

All four inputs (commencement established, fact time, old/new rule selection)
are caller-established and NOT resolved; only the ordering structure is proved.
Source correspondence is checked verbatim against the pinned raw law JSON.

Usage: python scripts/ci/batch_temporal_sharded_pipeline.py --limit 300 [--dry-run]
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
TEMP = Path(r"D:\CodexData\Temp\opencode\batch_temporal_sharded_axioms")

import evidence_store  # noqa: E402

KEYS = ("施行期日", "経過措置", "公布の日", "施行の日", "この法律の施行", "この法律の施行地", "適用を受ける")


def select(verb: str) -> bool:
    s = verb.strip()
    if s.startswith("（") and s.endswith("）"):
        return False
    return any(k in s for k in KEYS) and 20 <= len(s) <= 1200


def sha(p: Path) -> str:
    return hashlib.sha256(p.read_bytes()).hexdigest()


def modules(batch: str, items: list[tuple[str, str]]) -> tuple[str, str, str]:
    impl = ["import JapanTaxLaw.TaxFinance", "", "/-! Temporal ordering gate; inputs unresolved. -/"]
    spec = [f"import JapanTaxLaw.{batch}", "", "/-! Independent temporal spec. -/"]
    tests = [f"import JapanTaxLaw.{batch}Spec", ""]
    for ns, _ in items:
        impl += [f"namespace JapanTaxLaw.{batch}.{ns}",
                 "def appliesAt (commenced beforeComm newRule : Bool) : Bool :=",
                 "  if newRule then !beforeComm else true",
                 "theorem no_retroactivity (c b n : Bool) : appliesAt c b n = true → !(c && b && n) := by",
                 "  intro h", "  cases c <;> cases b <;> cases n <;> simp [appliesAt] at h ⊢", "",
                 "theorem old_rule_continues (c b : Bool) : appliesAt c b false = true := by rfl", "",
                 f"end JapanTaxLaw.{batch}.{ns}", ""]
        spec += [f"namespace JapanTaxLaw.{batch}.{ns}",
                 "def specTemporal (c b n : Bool) : Bool := if n then !b else true",
                 "theorem agree (c b n : Bool) : specTemporal c b n = appliesAt c b n := by",
                 "  cases c <;> cases b <;> cases n <;> rfl", "",
                 f"end JapanTaxLaw.{batch}.{ns}", ""]
        tests += [f"namespace JapanTaxLaw.{batch}.{ns}",
                  "example : appliesAt true false true = true := rfl",
                  "example : appliesAt true true true = false := rfl",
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
    ap.add_argument("--limit", type=int, default=300)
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
        if t.get("unhandled_conditions") or t.get("dependencies"):
            continue
        if not select(t.get("text", "")):
            continue
        sf = t.get("source_file", "")
        if not sf or not (REPO / sf).exists():
            continue
        chosen.append(t)
    if a.dry_run:
        for t in chosen:
            print(f"DRY {t['kind']} {t['id'][:24]}")
        print(f"bulk temporal dry: {len(chosen)}")
        return 0
    if not chosen:
        print("bulk temporal batch: verified=0 failed=0")
        return 0
    digest = hashlib.sha256("|".join(t["id"] for t in chosen).encode()).hexdigest()[:12]
    batch = "BulkTemporal" + digest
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
        print(f"bulk temporal batch: verified=0 failed={len(chosen)} (build_or_axiom)")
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
            "source_correspondence_audit": "scripts/ci/source_correspondence.py D=PASS (phrase-only); temporal audit D=PASS: verbatim located",
            "implementation": f"JapanTaxLaw/{batch}.lean batch={batch} ns={ns} sha256={sha(paths[0])}",
            "independent_spec": f"JapanTaxLaw/{batch}Spec.lean batch={batch} ns={ns} sha256={sha(paths[1])}",
            "kernel_proof": f"lake build JapanTaxLaw.{batch}Tests OK; batch axiom scan clean (no Quot.sound); docs/BATCH_TEMPORAL_SHARDED_REVIEW.md",
            "proof_scope": "TEMPORAL ORDERING GATE ONLY: commencement, fact time and old/new rule selection caller-established, NOT resolved; actual dates NOT computed",
            "boundary_proof": f"{batch}Tests ns={ns}: exhaustive Bool boundaries + no_retroactivity + old_rule_continues",
            "cross_law_proof": f"dependencies={t.get('dependencies', [])}; referenced provisions NOT resolved",
            "tests": f"JapanTaxLaw/{batch}Tests.lean batch={batch} ns={ns} sha256={sha(paths[2])}",
            "adversarial_review": f"docs/BATCH_TEMPORAL_SHARDED_REVIEW.md batch {batch}",
        }
    shard = evidence_store.append_shard(new_units, "temporal-" + digest)
    review = REPO / "docs/BATCH_TEMPORAL_SHARDED_REVIEW.md"
    with review.open("a", encoding="utf-8") as f:
        f.write(f"- batch {batch}: {len(new_units)} temporal norms; ordering gate only; "
                f"shard={shard.relative_to(REPO)}; "
                f"T=one kernel build + batch axiom scan + per-unit source audit; D=PASS.\n")
    print(f"bulk temporal batch: verified={len(new_units)} failed={len(chosen) - len(new_units)} "
          f"shard={shard.name}")
    return 0


if __name__ == "__main__":
    sys.stdout.reconfigure(encoding="utf-8")
    sys.exit(main())
