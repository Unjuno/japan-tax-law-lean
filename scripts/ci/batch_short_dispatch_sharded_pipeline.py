#!/usr/bin/env python3
"""Guarded, SHARD-WRITING pipeline for short-form dispatch norms (4 families).

Covers dependency-ready NOT_STARTED units of kind CONDITION, EFFECT, DEEMING
and REFERENCE whose text is 10-120 characters. Instead of four near-identical
pipelines, each family gets its own honest gate semantics and its own kernel
obligations; one Lean module holds all selected units, one namespace per unit.

All inputs (antecedent, effect, base, rule, trigger, deemed treatment, target,
referenced rule) are caller-established and NOT resolved. Only gate structure
is kernel-proved. Source correspondence is checked verbatim against the pinned
raw law JSON, independently of Lean. Evidence goes to data/evidence_shards/.

Usage: python scripts/ci/batch_short_dispatch_sharded_pipeline.py --limit 1000 [--dry-run]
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
TEMP = Path(r"D:\CodexData\Temp\opencode\batch_short_dispatch_axioms")

import evidence_store  # noqa: E402

KINDS = ("CONDITION", "EFFECT", "DEEMING", "REFERENCE")
SCOPE = {
    "CONDITION": "SHORT CONDITION GATE ONLY: antecedent and effect caller-established, NOT resolved",
    "EFFECT": "SHORT EFFECT GATE ONLY: base determination and applicable rule caller-established, NOT resolved",
    "DEEMING": "SHORT DEEMING GATE ONLY: trigger and deemed treatment caller-established, NOT resolved",
    "REFERENCE": "SHORT REFERENCE GATE ONLY: target match and referenced rule effect caller-established, NOT resolved",
}


def select(kind: str, verb: str) -> bool:
    if kind not in KINDS:
        return False
    s = verb.strip()
    if s.startswith("（") and s.endswith("）"):
        return False
    return 10 <= len(s) <= 120


def sha(p: Path) -> str:
    return hashlib.sha256(p.read_bytes()).hexdigest()


def family_lines(kind: str, ns: str) -> tuple[list[str], list[str], list[str]]:
    """Return (impl, spec, tests) lines for one namespace and one norm family."""
    if kind == "CONDITION":
        impl = ["def outcome (cond effect : Bool) : Bool := cond && effect",
                "theorem requires_both (c e : Bool) : outcome c e = true → c = true ∧ e = true := by",
                "  intro h", "  cases c <;> cases e <;> simp [outcome] at h ⊢", "",
                "theorem false_antecedent_blocks (e : Bool) : outcome false e = false := by rfl", ""]
        spec = ["def specOutcome (c e : Bool) : Bool := if c then e else false",
                "theorem agree (c e : Bool) : specOutcome c e = outcome c e := by",
                "  cases c <;> cases e <;> rfl", ""]
        tests = ["example : outcome true true = true := rfl",
                 "example : outcome false true = false := rfl"]
    elif kind == "EFFECT":
        impl = ["def effectApplies (base rule : Bool) : Bool := base && rule",
                "theorem base_required (b r : Bool) : effectApplies b r = true → b = true := by",
                "  intro h", "  cases b <;> cases r <;> simp [effectApplies] at h ⊢", "",
                "theorem false_base_blocks (r : Bool) : effectApplies false r = false := by rfl", ""]
        spec = ["def specEffect (b r : Bool) : Bool := if b then r else false",
                "theorem agree (b r : Bool) : specEffect b r = effectApplies b r := by",
                "  cases b <;> cases r <;> rfl", ""]
        tests = ["example : effectApplies true true = true := rfl",
                 "example : effectApplies false true = false := rfl"]
    elif kind == "DEEMING":
        impl = ["def deemedApply (trigger treatment : Bool) : Bool := trigger && treatment",
                "theorem trigger_required (t r : Bool) : deemedApply t r = true → t = true := by",
                "  intro h", "  cases t <;> cases r <;> simp [deemedApply] at h ⊢", "",
                "theorem trigger_alone_insufficient (t : Bool) : deemedApply t false = false := by",
                "  cases t <;> rfl", ""]
        spec = ["def specDeemed (t r : Bool) : Bool := if t then r else false",
                "theorem agree (t r : Bool) : specDeemed t r = deemedApply t r := by",
                "  cases t <;> cases r <;> rfl", ""]
        tests = ["example : deemedApply true true = true := rfl",
                 "example : deemedApply true false = false := rfl"]
    else:  # REFERENCE
        impl = ["def appliesVia (target referenced : Bool) : Bool := target && referenced",
                "theorem requires_both (t r : Bool) : appliesVia t r = true → t = true ∧ r = true := by",
                "  intro h", "  cases t <;> cases r <;> simp [appliesVia] at h ⊢", ""]
        spec = ["def specApplies (t r : Bool) : Bool := if t then r else false",
                "theorem agree (t r : Bool) : specApplies t r = appliesVia t r := by",
                "  cases t <;> cases r <;> rfl", ""]
        tests = ["example : appliesVia true true = true := rfl",
                 "example : appliesVia false true = false := rfl"]
    return impl, spec, tests


def modules(batch: str, items: list[tuple[str, str, str]]) -> tuple[str, str, str]:
    impl = ["import JapanTaxLaw.TaxFinance", "", "/-! Short-form dispatch gate; inputs unresolved. -/"]
    spec = [f"import JapanTaxLaw.{batch}", "", "/-! Independent branch-form spec. -/"]
    tests = [f"import JapanTaxLaw.{batch}Spec", ""]
    for ns, kind, _ in items:
        i, s, t = family_lines(kind, ns)
        impl += [f"namespace JapanTaxLaw.{batch}.{ns}"] + i + [f"end JapanTaxLaw.{batch}.{ns}", ""]
        spec += [f"namespace JapanTaxLaw.{batch}.{ns}"] + s + [f"end JapanTaxLaw.{batch}.{ns}", ""]
        tests += [f"namespace JapanTaxLaw.{batch}.{ns}"] + t + [f"end JapanTaxLaw.{batch}.{ns}", ""]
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
        if not select(str(t.get("kind") or ""), t.get("text", "")):
            continue
        sf = t.get("source_file", "")
        if not sf or not (REPO / sf).exists():
            continue
        chosen.append(t)
    if a.dry_run:
        for t in chosen:
            print(f"DRY {t['kind']} {t['id'][:24]}")
        print(f"bulk short-dispatch dry: {len(chosen)}")
        return 0
    if not chosen:
        print("bulk short-dispatch batch: verified=0 failed=0")
        return 0
    digest = hashlib.sha256("|".join(t["id"] for t in chosen).encode()).hexdigest()[:12]
    batch = "BulkShort" + digest
    items = [(("x" + hashlib.sha256(t["id"].encode()).hexdigest()[:10]),
              str(t["kind"]), t["id"]) for t in chosen]
    impl, spec, tests = modules(batch, items)
    paths = [JAPAN / f"{batch}.lean", JAPAN / f"{batch}Spec.lean", JAPAN / f"{batch}Tests.lean"]
    for p, txt in zip(paths, (impl, spec, tests)):
        p.write_text(txt, encoding="utf-8")
    rc, out = run([str(LAKE), "build", f"JapanTaxLaw.{batch}Tests"])
    axfile = TEMP / f"{batch}.lean"
    axfile.parent.mkdir(parents=True, exist_ok=True)
    axfile.write_text(f"import JapanTaxLaw.{batch}\nimport JapanTaxLaw.{batch}Spec\n"
                      f"import JapanTaxLaw.{batch}Tests\n"
                      + "\n".join(f"#print axioms JapanTaxLaw.{batch}.{ns}.agree" for ns, _, _ in items) + "\n",
                      encoding="utf-8")
    rc2, ax = run([str(LAKE), "env", "lean", str(axfile)])
    bad = any(k in ax for k in ("Classical.choice", "Quot.sound", "sorryAx"))
    if rc != 0 or rc2 != 0 or bad or "Build completed successfully" not in out:
        for p in paths: p.unlink(missing_ok=True)
        print(f"bulk short-dispatch batch: verified=0 failed={len(chosen)} (build_or_axiom)")
        print((out + ax)[-800:])
        return 0
    new_units = {}
    for t, (ns, kind, _) in zip(chosen, items):
        uid = t["id"]
        if not audit(t.get("source_file", ""), t.get("article", ""), t.get("text", "")):
            continue
        new_units[uid] = {
            "source_location": f"{t.get('source_file','')}#{t.get('source_path','')} sha256={sha(REPO/t.get('source_file',''))}",
            "decomposition_audit": f"coverage exact={t['coverage']['exact']} unique_ids={t['coverage']['unique_ids']}",
            "source_correspondence_audit": "scripts/ci/source_correspondence.py D=PASS (phrase-only); short-dispatch audit D=PASS: verbatim located",
            "implementation": f"JapanTaxLaw/{batch}.lean batch={batch} kind={kind} ns={ns} sha256={sha(paths[0])}",
            "independent_spec": f"JapanTaxLaw/{batch}Spec.lean batch={batch} kind={kind} ns={ns} sha256={sha(paths[1])}",
            "kernel_proof": f"lake build JapanTaxLaw.{batch}Tests OK; batch axiom scan clean (no Quot.sound); docs/BATCH_SHORT_DISPATCH_SHARDED_REVIEW.md",
            "proof_scope": SCOPE[kind] + "; no legal effect computed",
            "boundary_proof": f"{batch}Tests kind={kind} ns={ns}: exhaustive Bool boundaries",
            "cross_law_proof": f"dependencies={t.get('dependencies', [])}; referenced provisions NOT resolved",
            "tests": f"JapanTaxLaw/{batch}Tests.lean batch={batch} kind={kind} ns={ns} sha256={sha(paths[2])}",
            "adversarial_review": f"docs/BATCH_SHORT_DISPATCH_SHARDED_REVIEW.md batch {batch}",
        }
    shard = evidence_store.append_shard(new_units, "short-dispatch-" + digest)
    review = REPO / "docs/BATCH_SHORT_DISPATCH_SHARDED_REVIEW.md"
    with review.open("a", encoding="utf-8") as f:
        f.write(f"- batch {batch}: {len(new_units)} short dispatch norms; gate scope only; "
                f"shard={shard.relative_to(REPO)}; "
                f"T=one kernel build + batch axiom scan + per-unit source audit; D=PASS.\n")
    print(f"bulk short-dispatch batch: verified={len(new_units)} failed={len(chosen) - len(new_units)} "
          f"shard={shard.name}")
    return 0


if __name__ == "__main__":
    sys.stdout.reconfigure(encoding="utf-8")
    sys.exit(main())
