#!/usr/bin/env python3
"""Content-bearing, SHARD-WRITING pipeline for single monetary thresholds.

Unlike the boolean dispatch gates, this pipeline formalizes an actual statutory
NUMERAL extracted verbatim from the article: 「…N円以下」 (inclusive) or 「…N円を
超える」 (strict). It generates a typed Nat predicate parameterized by the real
statutory amount, proves the independent spec agrees UNIVERSALLY over all Nat
amounts (not a finite grid), and checks source correspondence independently of
Lean. Evidence is appended to a shard; the frozen main ledger is not grown.

This is a content-bearing formalization, not a gate. The caller still supplies
the amount in yen; no tax computation is performed.

Usage: python scripts/ci/batch_threshold_sharded_pipeline.py --limit 8 [--dry-run]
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
TEMP = Path(r"D:\CodexData\Temp\opencode\batch_threshold_sharded_axioms")
SKIPS = REPO / "data" / "BATCH_THRESHOLD_SHARDED_SKIPS.json"

import evidence_store  # noqa: E402
from batch_threshold_pipeline import (  # noqa: E402
    kanji_number, LE_RE, GT_RE, impl_src, spec_src, test_src,
)
from source_correspondence import AMOUNT_RE, kanji_number as audit_kanji  # noqa: E402


def statutory_constants(verb: str) -> list[int]:
    """All numeric constants the Lean-independent source audit expects to see.

    Mirrors scripts/ci/source_correspondence.py: amounts, percentage numerators
    (plus implied denominator 100), fractions and period counts. These are
    recorded as a documented constant vector; ONLY the threshold predicate is
    formalized here. Rates/periods remain explicitly NOT resolved.
    """
    values = {audit_kanji(m.group(1)) for m in AMOUNT_RE.finditer(verb)}
    pct = {audit_kanji(m.group(1)) for m in
           re.finditer(r"百分の([〇零一二三四五六七八九十百千]+)", verb)}
    for frac in re.finditer(r"([〇零一二三四五六七八九十百千]+)分の([〇零一二三四五六七八九十百千]+)", verb):
        values.update((audit_kanji(frac.group(1)), audit_kanji(frac.group(2))))
    for m in re.finditer(r"([〇零一二三四五六七八九十百千]+)(?:年|月|日|回)(?:以下|以内|未満|を超える)", verb):
        values.add(audit_kanji(m.group(1)))
    if pct:
        values.add(100)
    return sorted(values)


def with_constants(text: str, mod: str, values: list[int]) -> str:
    """Append a documented constant vector before the namespace's end line."""
    marker = f"end JapanTaxLaw.{mod}"
    decl = ("/-! Statutory constants re-extracted from the pinned verbatim by the\n"
            "    Lean-independent source audit. Only the threshold predicate above is\n"
            "    formalized; rates/fractions/periods are RECORDED, NOT resolved. -/\n"
            f"def statutoryConstants : List Nat := {values}\n\n")
    return text.replace(marker, decl + marker, 1)


def sha(p: Path) -> str:
    return hashlib.sha256(p.read_bytes()).hexdigest()


def run(cmd: list[str]) -> tuple[int, str]:
    r = subprocess.run(cmd, capture_output=True, text=True, encoding="utf-8", errors="replace")
    return r.returncode, (r.stdout or "") + (r.stderr or "")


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
        if t.get("unhandled_conditions") or t.get("dependencies"):
            continue
        verb = str(t.get("text") or "")
        le, gt = LE_RE.findall(verb), GT_RE.findall(verb)
        if (bool(le) == bool(gt)) or (le and len(le) != 1) or (gt and len(gt) != 1):
            continue
        if "を超え" in verb and "以下" in verb:  # ranges need a dedicated model
            continue
        try:
            n = kanji_number((le or gt)[0])
        except ValueError:
            continue
        sf = t.get("source_file", "")
        if not sf or not (REPO / sf).exists():
            continue
        chosen.append((t, "le" if le else "gt", n))
    if a.dry_run:
        for t, op, n in chosen:
            print(f"DRY {t['id'][:24]} {op} {n}")
        print(f"bulk threshold-sharded dry: {len(chosen)}")
        return 0
    if not chosen:
        print("bulk threshold-sharded batch: verified=0 failed=0")
        return 0
    new_units = {}
    failed = []
    done_mods = []
    for t, op, n in chosen:
        uid = t["id"]
        suffix = hashlib.sha256(uid.encode()).hexdigest()[:10]
        mod = f"ContentTh{op.upper()}{suffix}"
        paths = [JAPAN / f"{mod}.lean", JAPAN / f"{mod}Spec.lean", JAPAN / f"{mod}Tests.lean"]
        verb = str(t.get("text") or "")
        values = statutory_constants(verb)
        paths[0].write_text(with_constants(impl_src(mod, n, op), mod, values), encoding="utf-8")
        # The spec imports and reopens the impl namespace, so declaring the
        # constant vector there would duplicate the name. The Lean-independent
        # audit reads spec+impl text, so impl alone carries the constants.
        paths[1].write_text(spec_src(mod, op), encoding="utf-8")
        paths[2].write_text(test_src(mod, n), encoding="utf-8")
        rc, out = run([str(LAKE), "build", f"JapanTaxLaw.{mod}Tests"])
        axfile = TEMP / f"{mod}.lean"
        axfile.parent.mkdir(parents=True, exist_ok=True)
        axfile.write_text(
            f"import JapanTaxLaw.{mod}\nimport JapanTaxLaw.{mod}Spec\n"
            f"import JapanTaxLaw.{mod}Tests\nopen JapanTaxLaw.{mod}\n"
            "#print axioms at_limit\n#print axioms beyond_limit\n#print axioms agree_spec_impl\n",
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
                          "--verbatim", str(t.get("text") or ""),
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
            "source_correspondence_audit": f"scripts/ci/source_correspondence.py D=PASS; threshold={n} yen; op={op}",
            "independent_spec": f"JapanTaxLaw/{mod}Spec.lean sha256={sha(paths[1])}",
            "implementation": f"JapanTaxLaw/{mod}.lean sha256={sha(paths[0])}",
            "kernel_proof": f"lake build JapanTaxLaw.{mod}Tests OK; axiom scan: {ax.strip().replace(chr(10), ' | ')}",
            "proof_scope": f"CONTENT: statutory numeral {n} yen extracted verbatim; agree_spec_impl universal over all Nat; {op} threshold only",
            "boundary_proof": f"{mod}Tests.lean kernel-decided 0/{n}/{n+1}",
            "cross_law_proof": f"dependencies={t.get('dependencies', [])}; caller supplies the amount; no tax computed",
            "tests": f"JapanTaxLaw/{mod}Tests.lean sha256={sha(paths[2])}",
            "adversarial_review": f"docs/BATCH_THRESHOLD_SHARDED_REVIEW.md generated entry ({op} {n})",
        }
        done_mods.append((uid, op, n))
    for f in failed:
        skips[f["id"]] = {"reason": f["reason"], "note": f.get("out", "")[-500:]}
    SKIPS.write_text(json.dumps(skips, ensure_ascii=False, indent=2, sort_keys=True) + "\n", encoding="utf-8")
    if new_units:
        digest = hashlib.sha256("|".join(new_units).encode()).hexdigest()[:12]
        shard = evidence_store.append_shard(new_units, "threshold-content-" + digest)
    else:
        shard = None
    review = REPO / "docs/BATCH_THRESHOLD_SHARDED_REVIEW.md"
    with review.open("a", encoding="utf-8") as f:
        for uid, op, n in done_mods:
            f.write(f"- {uid}: statutory {n} yen ({op}); H=numeral misread; "
                    f"T=kernel build + axiom scan + pinned audit; D=PASS; "
                    f"C=other readings excluded by verbatim; "
                    f"U=caller supplies the amount; no legal review. "
                    f"shard={shard.name if shard else '-'}.\n")
    print(f"bulk threshold-sharded batch: verified={len(new_units)} failed={len(failed)}"
          + (f" shard={shard.name}" if shard else ""))
    for f in failed:
        print("FAILED", f["id"][:24], f["reason"])
    return 0


if __name__ == "__main__":
    sys.stdout.reconfigure(encoding="utf-8")
    sys.exit(main())
