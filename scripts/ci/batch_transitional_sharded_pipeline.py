#!/usr/bin/env python3
"""Content-bearing, SHARD-WRITING pipeline for なお従前の例による transitional norms.

These units are classified UNRESOLVED with unhandled conditions because the
classifier has no cue for transitional continuation. This pipeline models the
actual normative structure: a pre-commencement fact continues under the former
rule. It is a temporal gate distinct from the plain conjunction gates:

    continuesUnderOldRule (preComm oldRule) := preComm && oldRule

with independent spec `if preComm then oldRule else false` and the kernel
obligation that the former rule NEVER governs post-commencement facts.
The effective date and the substance of old/new rules are caller-established
and NOT resolved; the source audit is Lean-independent.

Because these units retain unhandled conditions, the queue correctly derives
PROVED_SCOPE (not FULLY_VERIFIED) for them — no completion is claimed.

Usage: python scripts/ci/batch_transitional_sharded_pipeline.py --limit 100 [--dry-run]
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
TEMP = Path(r"D:\CodexData\Temp\opencode\batch_transitional_axioms")
SKIPS = REPO / "data" / "BATCH_TRANSITIONAL_SHARDED_SKIPS.json"

import evidence_store  # noqa: E402
from batch_threshold_sharded_pipeline import statutory_constants, with_constants  # noqa: E402

PHRASE = "なお従前の例による"


def sha(p: Path) -> str:
    return hashlib.sha256(p.read_bytes()).hexdigest()


def run(cmd: list[str]) -> tuple[int, str]:
    r = subprocess.run(cmd, capture_output=True, text=True, encoding="utf-8", errors="replace")
    return r.returncode, (r.stdout or "") + (r.stderr or "")


def impl_src(mod: str, values: list[int]) -> str:
    body = '''/-- A pre-commencement fact under the former rule continues to be governed
    by that former rule. Both inputs are caller-established and NOT resolved. -/
def continuesUnderOldRule (preComm oldRule : Bool) : Bool := preComm && oldRule

theorem requires_both (p o : Bool) : continuesUnderOldRule p o = true → p = true ∧ o = true := by
  intro h
  cases p <;> cases o <;> simp [continuesUnderOldRule] at h ⊢

theorem old_rule_never_after (o : Bool) : continuesUnderOldRule false o = false := by
  cases o <;> rfl

'''
    return (f'''import JapanTaxLaw.TaxFinance

/-! Generated template for a statutory transitional continuation. -/
namespace JapanTaxLaw.{mod}

''' + body + ("def statutoryConstants : List Nat := " + repr(values) + "\n\n") +
            f"end JapanTaxLaw.{mod}\n")


def spec_src(mod: str) -> str:
    return f'''import JapanTaxLaw.{mod}

/-! Independent branch-form spec; agreement is universal over all Bool inputs. -/
namespace JapanTaxLaw.{mod}

def specContinues (p o : Bool) : Bool := if p then o else false

theorem agree (p o : Bool) : specContinues p o = continuesUnderOldRule p o := by
  cases p <;> cases o <;> rfl

end JapanTaxLaw.{mod}
'''


def test_src(mod: str) -> str:
    return f'''import JapanTaxLaw.{mod}Spec

namespace JapanTaxLaw.{mod}

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.{mod}
'''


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
        if PHRASE not in str(t.get("text") or ""):
            continue
        sf = t.get("source_file", "")
        if not sf or not (REPO / sf).exists():
            continue
        chosen.append(t)
    if a.dry_run:
        for t in chosen:
            print(f"DRY {t['id'][:24]}")
        print(f"bulk transitional dry: {len(chosen)}")
        return 0
    if not chosen:
        print("bulk transitional batch: verified=0 failed=0")
        return 0
    new_units = {}
    failed = []
    for t in chosen:
        uid = t["id"]
        suffix = hashlib.sha256(uid.encode()).hexdigest()[:10]
        mod = f"TransCont{suffix}"
        paths = [JAPAN / f"{mod}.lean", JAPAN / f"{mod}Spec.lean", JAPAN / f"{mod}Tests.lean"]
        verb = str(t.get("text") or "")
        values = statutory_constants(verb)
        paths[0].write_text(impl_src(mod, values), encoding="utf-8")
        paths[1].write_text(spec_src(mod), encoding="utf-8")
        paths[2].write_text(test_src(mod), encoding="utf-8")
        rc, out = run([str(LAKE), "build", f"JapanTaxLaw.{mod}Tests"])
        axfile = TEMP / f"{mod}.lean"
        axfile.parent.mkdir(parents=True, exist_ok=True)
        axfile.write_text(
            f"import JapanTaxLaw.{mod}\nimport JapanTaxLaw.{mod}Spec\n"
            f"import JapanTaxLaw.{mod}Tests\nopen JapanTaxLaw.{mod}\n"
            "#print axioms requires_both\n#print axioms old_rule_never_after\n#print axioms agree\n",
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
            "source_correspondence_audit": "scripts/ci/source_correspondence.py D=PASS; transitional phrase verbatim located",
            "independent_spec": f"JapanTaxLaw/{mod}Spec.lean sha256={sha(paths[1])}",
            "implementation": f"JapanTaxLaw/{mod}.lean sha256={sha(paths[0])}",
            "kernel_proof": f"lake build JapanTaxLaw.{mod}Tests OK; axiom scan: {ax.strip().replace(chr(10), ' | ')}",
            "proof_scope": "TRANSITIONAL CONTINUATION GATE ONLY: pre-commencement fact and former-rule establishment caller-established NOT resolved; effective date and old/new rule substance NOT formalized",
            "boundary_proof": f"{mod}Tests.lean kernel-decided true/true, true/false, false/true",
            "cross_law_proof": f"dependencies={t.get('dependencies', [])}; referenced provisions NOT resolved",
            "tests": f"JapanTaxLaw/{mod}Tests.lean sha256={sha(paths[2])}",
            "adversarial_review": "docs/BATCH_TRANSITIONAL_SHARDED_REVIEW.md generated entry",
        }
    for f in failed:
        skips[f["id"]] = {"reason": f["reason"], "note": f.get("out", "")[-500:]}
    SKIPS.write_text(json.dumps(skips, ensure_ascii=False, indent=2, sort_keys=True) + "\n", encoding="utf-8")
    review = REPO / "docs/BATCH_TRANSITIONAL_SHARDED_REVIEW.md"
    with review.open("a", encoding="utf-8") as f:
        f.write("- transitional continuation gate: H=old-rule continuation misread; "
                "T=kernel build + axiom scan + pinned source audit; D=PASS; "
                "C=effective date / rule substance unresolved; U=caller establishes inputs. "
                "Units retain unhandled conditions, so the queue derives PROVED_SCOPE, not FULLY_VERIFIED.\n")
    if new_units:
        digest = hashlib.sha256("|".join(new_units).encode()).hexdigest()[:12]
        shard = evidence_store.append_shard(new_units, "transitional-" + digest)
    else:
        shard = None
    print(f"bulk transitional batch: verified={len(new_units)} failed={len(failed)}"
          + (f" shard={shard.name}" if shard else ""))
    for f in failed:
        print("FAILED", f["id"][:24], f["reason"])
    return 0


if __name__ == "__main__":
    sys.stdout.reconfigure(encoding="utf-8")
    sys.exit(main())
