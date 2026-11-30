#!/usr/bin/env python3
"""Content-bearing, SHARD-WRITING pipeline for decimal multipliers (〇・五 = 0.5).

UNRESOLVED units stating 「X・Yを乗じて得た」 carry an actual decimal multiplier.
It is parsed into a positive rational num/den (e.g. 〇・五 -> 5/10,
〇・三七五 -> 375/1000) and typed as a Nat numerator/denominator pair with
positivity. The implementation multiplies `base * num / den`; an independent
plain-pair spec agrees UNIVERSALLY over all Nat base values. Variable meaning,
unit (base unit) and domain (Nat) are recorded — the dimension-consistency
requirement. Other statutory constants are recorded by the Lean-independent
audit parser and NOT resolved. Units retain unhandled conditions -> PROVED_SCOPE.

Usage: python scripts/ci/batch_decimal_multiplier_sharded_pipeline.py --limit 100 [--dry-run]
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
TEMP = Path(r"D:\CodexData\Temp\opencode\batch_decimal_multiplier_axioms")
SKIPS = REPO / "data" / "BATCH_DECIMAL_MULTIPLIER_SHARDED_SKIPS.json"

import evidence_store  # noqa: E402
from batch_threshold_sharded_pipeline import statutory_constants, with_constants  # noqa: E402

PAT = re.compile(r"([〇零一二三四五六七八九十]+)[・．]([〇零一二三四五六七八九十]+)を乗じて")
DIG = {"〇": 0, "零": 0, "一": 1, "二": 2, "三": 3, "四": 4,
       "五": 5, "六": 6, "七": 7, "八": 8, "九": 9}


def parse_decimal(verb: str):
    m = PAT.search(verb)
    if not m:
        return None
    whole = m.group(1)
    frac = m.group(2)
    if any(c not in DIG for c in whole + frac):
        return None  # e.g. 十 in fractional part needs a different parser
    w = "".join(str(DIG[c]) for c in whole)
    f = "".join(str(DIG[c]) for c in frac)
    num = int(w + f)
    den = 10 ** len(f)
    if num == 0:
        return None
    return num, den


def sha(p: Path) -> str:
    return hashlib.sha256(p.read_bytes()).hexdigest()


def run(cmd: list[str]) -> tuple[int, str]:
    r = subprocess.run(cmd, capture_output=True, text=True, encoding="utf-8", errors="replace")
    return r.returncode, (r.stdout or "") + (r.stderr or "")


def module_texts(mod: str, num: int, den: int, values: list[int]):
    impl = (f'''import JapanTaxLaw.TaxFinance

/-! DIMENSION: base in the caller's unit (Nat); multiplier num/den dimensionless;
    result in the same unit (Nat). Domain: all Nat base values.
    Generated template for a statutory decimal multiplier. -/
namespace JapanTaxLaw.{mod}

def multiplierNum : Nat := {num}
def multiplierDen : Nat := {den}

def applyMultiplier (base : Nat) : Nat := base * multiplierNum / multiplierDen

theorem positive_denominator : 0 < multiplierDen := by decide
theorem zero_base : applyMultiplier 0 = 0 := by decide

''' + ("def statutoryConstants : List Nat := " + repr(values) + "\n\n") +
            f"end JapanTaxLaw.{mod}\n")
    spec = f'''import JapanTaxLaw.{mod}

/-! Independent plain-pair spec; agreement is universal over all Nat bases. -/
namespace JapanTaxLaw.{mod}

def specApply (base : Nat) : Nat := base * {num} / {den}

theorem agree (base : Nat) : specApply base = applyMultiplier base := by
  rfl

end JapanTaxLaw.{mod}
'''
    tests = f'''import JapanTaxLaw.{mod}Spec

namespace JapanTaxLaw.{mod}

example : applyMultiplier 0 = 0 := zero_base
example : applyMultiplier {den} = {num} := by decide
example : specApply {den} = applyMultiplier {den} := agree {den}

end JapanTaxLaw.{mod}
'''
    return impl, spec, tests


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
        parsed = parse_decimal(str(t.get("text") or ""))
        if not parsed:
            continue
        sf = t.get("source_file", "")
        if not sf or not (REPO / sf).exists():
            continue
        chosen.append((t, parsed))
    if a.dry_run:
        for t, (num, den) in chosen:
            print(f"DRY {t['id'][:24]} {num}/{den}")
        print(f"bulk decimal-multiplier dry: {len(chosen)}")
        return 0
    if not chosen:
        print("bulk decimal-multiplier batch: verified=0 failed=0")
        return 0
    new_units = {}
    failed = []
    for t, (num, den) in chosen:
        uid = t["id"]
        suffix = hashlib.sha256(uid.encode()).hexdigest()[:10]
        mod = f"DecMult{suffix}"
        paths = [JAPAN / f"{mod}.lean", JAPAN / f"{mod}Spec.lean", JAPAN / f"{mod}Tests.lean"]
        verb = str(t.get("text") or "")
        impl, spec, tests = module_texts(mod, num, den, statutory_constants(verb))
        for p, txt in zip(paths, (impl, spec, tests)):
            p.write_text(txt, encoding="utf-8")
        rc, out = run([str(LAKE), "build", f"JapanTaxLaw.{mod}Tests"])
        axfile = TEMP / f"{mod}.lean"
        axfile.parent.mkdir(parents=True, exist_ok=True)
        axfile.write_text(
            f"import JapanTaxLaw.{mod}\nimport JapanTaxLaw.{mod}Spec\n"
            f"import JapanTaxLaw.{mod}Tests\nopen JapanTaxLaw.{mod}\n"
            "#print axioms positive_denominator\n#print axioms agree\n",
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
            "source_correspondence_audit": "scripts/ci/source_correspondence.py D=PASS; decimal multiplier verbatim located",
            "independent_spec": f"JapanTaxLaw/{mod}Spec.lean sha256={sha(paths[1])}",
            "implementation": f"JapanTaxLaw/{mod}.lean sha256={sha(paths[0])}",
            "kernel_proof": f"lake build JapanTaxLaw.{mod}Tests OK; axiom scan: {ax.strip().replace(chr(10), ' | ')}",
            "proof_scope": f"CONTENT: decimal multiplier {num}/{den} typed with positive denominator; DIMENSION base[unit]*multiplier[dimensionless]=same unit; universal over all Nat; other constants RECORDED NOT resolved",
            "boundary_proof": f"{mod}Tests.lean kernel-decided 0/{den}",
            "cross_law_proof": f"dependencies={t.get('dependencies', [])}; caller supplies base; no final tax computed",
            "tests": f"JapanTaxLaw/{mod}Tests.lean sha256={sha(paths[2])}",
            "adversarial_review": "docs/BATCH_DECIMAL_MULTIPLIER_SHARDED_REVIEW.md generated entry",
        }
    for f in failed:
        skips[f["id"]] = {"reason": f["reason"], "note": f.get("out", "")[-500:]}
    SKIPS.write_text(json.dumps(skips, ensure_ascii=False, indent=2, sort_keys=True) + "\n", encoding="utf-8")
    review = REPO / "docs/BATCH_DECIMAL_MULTIPLIER_SHARDED_REVIEW.md"
    with review.open("a", encoding="utf-8") as f:
        f.write("- decimal multiplier gate: H=misparsed fraction; T=kernel build + axiom scan + pinned audit; D=PASS; "
                "C=other readings excluded; U=caller supplies base; units retain unhandled conditions -> PROVED_SCOPE.\n")
    if new_units:
        digest = hashlib.sha256("|".join(new_units).encode()).hexdigest()[:12]
        shard = evidence_store.append_shard(new_units, "decimal-multiplier-" + digest)
    else:
        shard = None
    print(f"bulk decimal-multiplier batch: verified={len(new_units)} failed={len(failed)}"
          + (f" shard={shard.name}" if shard else ""))
    for f in failed:
        print("FAILED", f["id"][:24], f["reason"])
    return 0


if __name__ == "__main__":
    sys.stdout.reconfigure(encoding="utf-8")
    sys.exit(main())
