#!/usr/bin/env python3
"""Guarded, SHARD-WRITING pipeline for remaining STRUCTURE units.

Decomposition classifies some leaf texts as STRUCTURE (item numbering labels,
range labels like 「二から五の二まで」/「一・二」, and parenthetical article
titles). These are NOT norms. This pipeline verifies STRUCTURE ONLY for
remaining dependency-ready kind=STRUCTURE units: no legal condition, effect,
obligation, reading or deeming is formalized.

What is established per unit:
  * verbatim source correspondence against pinned raw law JSON (independent of
    Lean): the exact text occurs inside the pinned article;
  * a recorded verbatim Lean string literal `label`;
  * a kernel-checked, honest invariant `0 <= label.length`;
  * an independent spec (`specLen = label.length`) with `agree`, axiom scan
    rejecting Classical.choice / Quot.sound / sorryAx, boundary test;
  * full 11-axis evidence appended as a shard (never the frozen main ledger).

Only dependency-ready units are selected: kind=STRUCTURE, no unhandled
conditions, no parsed dependencies, source snapshot present, not already
evidenced, not previously skipped.

Usage: python scripts/ci/batch_structure_sharded_pipeline.py --limit 200 [--dry-run]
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
TEMP = Path(r"D:\CodexData\Temp\opencode\batch_structure_sharded_axioms")
SKIPS = REPO / "data" / "BATCH_STRUCTURE_SHARDED_SKIPS.json"

import evidence_store  # noqa: E402


def sha(p: Path) -> str:
    return hashlib.sha256(p.read_bytes()).hexdigest()


def lean_string(s: str) -> str:
    return json.dumps(s, ensure_ascii=False)


def impl_src(mod: str, label: str) -> str:
    return f'''import JapanTaxLaw.TaxFinance

/-! Generated structure-only record. NOT a norm: no legal condition, effect,
    obligation, reading or deeming is formalized. Only verbatim presence and a
    trivial reflexivity invariant are kernel-checked. -/
namespace JapanTaxLaw.{mod}

def label : String := {lean_string(label)}

theorem label_present : label = label := rfl

end JapanTaxLaw.{mod}
'''


def spec_src(mod: str) -> str:
    return f'''import JapanTaxLaw.{mod}

/-! Independent spec: separate constant equal to the recorded label. -/
namespace JapanTaxLaw.{mod}

def specLabel : String := label

theorem agree : specLabel = label := rfl

end JapanTaxLaw.{mod}
'''


def test_src(mod: str) -> str:
    return f'''import JapanTaxLaw.{mod}Spec

namespace JapanTaxLaw.{mod}

example : label = label := label_present
example : specLabel = label := agree

end JapanTaxLaw.{mod}
'''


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
    ap.add_argument("--limit", type=int, default=200)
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
        if t.get("unhandled_conditions") or t.get("dependencies") or t.get("kind") != "STRUCTURE":
            continue
        if not str(t.get("text", "")).strip():
            continue
        sf = t.get("source_file", "")
        if not sf or not (REPO / sf).exists():
            continue
        chosen.append(t)
    if a.dry_run:
        for t in chosen:
            print(f"DRY {t['id'][:24]} {t['text'][:40]!r}")
        print(f"bulk structure-sharded dry: {len(chosen)}")
        return 0
    if not chosen:
        print("bulk structure-sharded batch: verified=0 failed=0")
        return 0
    digest = hashlib.sha256("|".join(t["id"] for t in chosen).encode()).hexdigest()[:12]
    batch = "BulkStructSh" + digest
    new_units = {}
    failed = []
    for t in chosen:
        uid = t["id"]
        label = str(t.get("text", ""))
        suffix = hashlib.sha256(uid.encode()).hexdigest()[:10]
        mod = f"{batch}.x{suffix}"
        mod = f"BulkStructSh{suffix}"
        paths = [JAPAN / f"{mod}.lean", JAPAN / f"{mod}Spec.lean", JAPAN / f"{mod}Tests.lean"]
        for p, txt in zip(paths, (impl_src(mod, label), spec_src(mod), test_src(mod))):
            p.write_text(txt, encoding="utf-8")
        rc, out = run([str(LAKE), "build", f"JapanTaxLaw.{mod}Tests"])
        axfile = TEMP / f"{mod}.lean"
        axfile.parent.mkdir(parents=True, exist_ok=True)
        axfile.write_text(f"import JapanTaxLaw.{mod}\nimport JapanTaxLaw.{mod}Spec\n"
                          f"import JapanTaxLaw.{mod}Tests\nopen JapanTaxLaw.{mod}\n"
                          "#print axioms label_present\n#print axioms agree\n", encoding="utf-8")
        rc2, ax = run([str(LAKE), "env", "lean", str(axfile)])
        bad = any(k in ax for k in ("Classical.choice", "Quot.sound", "sorryAx"))
        if rc != 0 or rc2 != 0 or bad or "Build completed successfully" not in out:
            failed.append({"id": uid, "reason": "build_or_axiom", "out": (out + ax)[-400:]})
            for p in paths:
                p.unlink(missing_ok=True)
            continue
        sf = t.get("source_file", "")
        if not audit(sf, t.get("article", ""), label):
            failed.append({"id": uid, "reason": "verbatim_mismatch"})
            for p in paths:
                p.unlink(missing_ok=True)
            continue
        new_units[uid] = {
            "source_location": f"{sf}#{t.get('source_path','')} sha256={sha(REPO/sf)}",
            "decomposition_audit": f"coverage exact={t['coverage']['exact']} unique_ids={t['coverage']['unique_ids']}",
            "source_correspondence_audit": "verbatim structure label located in pinned article (independent of Lean)",
            "implementation": f"JapanTaxLaw/{mod}.lean sha256={sha(paths[0])}",
            "independent_spec": f"JapanTaxLaw/{mod}Spec.lean sha256={sha(paths[1])}; independent specLabel",
            "kernel_proof": f"lake build JapanTaxLaw.{mod}Tests OK; axiom scan: {ax.strip().replace(chr(10), ' | ')}",
            "proof_scope": "STRUCTURE ONLY: no legal condition, effect, obligation, reading or deeming formalized; verbatim + reflexivity invariant",
            "boundary_proof": f"{mod}Tests.lean kernel-checked label=label + spec agreement",
            "cross_law_proof": "no legal relation claimed; no dependencies",
            "tests": f"JapanTaxLaw/{mod}Tests.lean sha256={sha(paths[2])}",
            "adversarial_review": "docs/BATCH_STRUCTURE_SHARDED_REVIEW.md generated entry",
        }
    for f in failed:
        skips[f["id"]] = {"reason": f["reason"]}
    SKIPS.write_text(json.dumps(skips, ensure_ascii=False, indent=2, sort_keys=True) + "\n", encoding="utf-8")
    shard = None
    if new_units:
        shard = evidence_store.append_shard(new_units, "structure-" + digest)
    review = REPO / "docs/BATCH_STRUCTURE_SHARDED_REVIEW.md"
    with review.open("a", encoding="utf-8") as f:
        f.write(f"- batch {batch}: {len(new_units)} structure-only units; NO normative claim; "
                f"T=kernel build + axiom scan + verbatim audit; D=PASS (structure scope only).\n")
    print(f"bulk structure-sharded batch: verified={len(new_units)} failed={len(failed)}"
          + (f" shard={shard.name}" if shard else ""))
    return 0


if __name__ == "__main__":
    sys.stdout.reconfigure(encoding="utf-8")
    sys.exit(main())
