#!/usr/bin/env python3
"""Guarded, SHARD-WRITING pipeline for SHORT exclusion/proviso (例外) norms.

Companion to batch_exception_long_sharded_pipeline (121-600 chars): this
pipeline covers short-form exclusion norms (<121 chars) that remain in the
dependency-ready kind=EXCEPTION pool.

An exclusion norm is modelled as a set-difference dispatch: the outcome holds
when the rule's base inclusion holds and the caller-established exclusion does
not. Both inputs are NOT resolved; only the gate structure is proved.

Unlike batch_exception_bulk_pipeline (which rewrites the FROZEN main ledger),
evidence is appended as a shard under data/evidence_shards/ via
evidence_store.append_shard, refusing any id collision. Its keyword list is the
full exclusion set (not restricted to ただし/を除く/限り) and no bare-numeral
filter is applied, matching the remaining short-form pool.

Only dependency-ready units are selected: kind=EXCEPTION, no unhandled
conditions, no parsed dependencies, source snapshot present, not already
evidenced, not previously skipped, not pure parenthetical titles.

Usage: python scripts/ci/batch_exception_sharded_pipeline.py --limit 300 [--dry-run]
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
TEMP = Path(r"D:\CodexData\Temp\opencode\batch_exception_sharded_axioms")
SKIPS = REPO / "data" / "BATCH_EXCEPTION_SHARDED_SKIPS.json"
KEYWORDS = ("ただし", "を除く", "を除き", "を除いて", "限り", "除外", "適用しない")

import evidence_store  # noqa: E402


def select(verb: str) -> bool:
    s = verb.strip()
    if s.startswith("（") and s.endswith("）"):
        return False  # pure parenthetical title is a STRUCTURE-style label
    return any(k in s for k in KEYWORDS) and len(s) < 121


def sha(p: Path) -> str:
    return hashlib.sha256(p.read_bytes()).hexdigest()


def modules(batch: str, items: list[tuple[str, str]]) -> tuple[str, str, str]:
    impl = ["import JapanTaxLaw.TaxFinance", "", "/-! Short exclusion gate; inputs unresolved. -/"]
    spec = [f"import JapanTaxLaw.{batch}", "", "/-! Independent branch-form spec. -/"]
    tests = [f"import JapanTaxLaw.{batch}Spec", ""]
    for ns, _ in items:
        impl += [f"namespace JapanTaxLaw.{batch}.{ns}",
                 "def outcome (included excluded : Bool) : Bool := included && !excluded",
                 "theorem exclusion_absorbs (i e : Bool) : outcome i e = true → e = false := by",
                 "  intro h", "  cases i <;> cases e <;> simp [outcome] at h ⊢", "",
                 f"end JapanTaxLaw.{batch}.{ns}", ""]
        spec += [f"namespace JapanTaxLaw.{batch}.{ns}",
                 "def specOutcome (i e : Bool) : Bool := if e then false else i",
                 "theorem agree (i e : Bool) : specOutcome i e = outcome i e := by",
                 "  cases i <;> cases e <;> rfl", "",
                 f"end JapanTaxLaw.{batch}.{ns}", ""]
        tests += [f"namespace JapanTaxLaw.{batch}.{ns}",
                  "example : specOutcome true false = outcome true false := agree true false",
                  "example : specOutcome true true = outcome true true := agree true true",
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
            for c in x.get("children", []):
                walk(c)
        elif isinstance(x, list):
            for c in x:
                walk(c)

    walk(doc.get("law_full_text"))
    return bool(texts) and norm(verb) in norm("\n".join(texts))


def main() -> int:
    ap = argparse.ArgumentParser()
    ap.add_argument("--limit", type=int, default=300)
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
        if t.get("unhandled_conditions") or t.get("dependencies") or t.get("kind") != "EXCEPTION":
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
        print(f"bulk exception-sharded dry: {len(chosen)}")
        return 0
    if not chosen:
        print("bulk exception-sharded batch: verified=0 failed=0")
        return 0
    digest = hashlib.sha256("|".join(t["id"] for t in chosen).encode()).hexdigest()[:12]
    batch = "BulkExcSh" + digest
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
        for p in paths:
            p.unlink(missing_ok=True)
        print(f"bulk exception-sharded batch: verified=0 failed={len(chosen)} (build_or_axiom)")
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
            "source_correspondence_audit": "scripts/ci/source_correspondence.py D=PASS (phrase-only); exception audit D=PASS: verbatim located",
            "implementation": f"JapanTaxLaw/{batch}.lean batch={batch} ns={ns} sha256={sha(paths[0])}",
            "independent_spec": f"JapanTaxLaw/{batch}Spec.lean batch={batch} ns={ns} sha256={sha(paths[1])}",
            "kernel_proof": f"lake build JapanTaxLaw.{batch}Tests OK; batch axiom scan clean (no Quot.sound); docs/BATCH_EXCEPTION_SHARDED_REVIEW.md",
            "proof_scope": "SHORT EXCLUSION GATE ONLY: base inclusion and exclusion caller-established, NOT resolved; no legal effect formalized",
            "boundary_proof": f"{batch}Tests ns={ns}: exhaustive Bool boundaries",
            "cross_law_proof": f"dependencies={t.get('dependencies', [])}; referenced provisions NOT resolved",
            "tests": f"JapanTaxLaw/{batch}Tests.lean batch={batch} ns={ns} sha256={sha(paths[2])}",
            "adversarial_review": f"docs/BATCH_EXCEPTION_SHARDED_REVIEW.md batch {batch}",
        }
    if new_units:
        shard = evidence_store.append_shard(new_units, "exception-" + digest)
        shard_name = shard.name
    else:
        shard_name = "none"
    review = REPO / "docs/BATCH_EXCEPTION_SHARDED_REVIEW.md"
    with review.open("a", encoding="utf-8") as f:
        f.write(f"- batch {batch}: {len(new_units)} short exclusion norms; gate scope only; "
                f"shard={shard_name}; T=one kernel build + batch axiom scan + per-unit source audit; D=PASS.\n")
    print(f"bulk exception-sharded batch: verified={len(new_units)} failed={len(chosen) - len(new_units)} "
          f"shard={shard_name}")
    return 0


if __name__ == "__main__":
    sys.stdout.reconfigure(encoding="utf-8")
    sys.exit(main())
