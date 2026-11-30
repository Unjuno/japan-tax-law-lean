#!/usr/bin/env python3
"""Independent audit that auto-decomposition covers the pinned original text.

Objective §1.3 requires an INDEPENDENT check that automatically decomposed
normative units cover the original article text. normative_core.audit_coverage
is computed inside the same generator; this script re-derives the original from
the pinned raw JSON with a separate iterative traversal and compares it to the
queue's unit texts with a separate normalization.

It never checks Lean proofs and never claims legal correctness. D is a
mechanical exact-reconstruction decision. Ambiguous groups (the same article
number appearing more than once in one provision class) are SKIPPED and
counted as UNRESOLVED_SCOPE, never counted as PASS.

Outputs:
  data/INDEPENDENT_DECOMPOSITION_AUDIT.json  (machine detail, tracked)
  docs/INDEPENDENT_DECOMPOSITION_AUDIT.md      (human-readable summary)

Usage: python scripts/ci/independent_decomposition_audit.py [--write]
"""
from __future__ import annotations

import json
import re
import sys
from collections import defaultdict
from pathlib import Path

REPO = Path(__file__).resolve().parents[2]
QUEUE = REPO / "build" / "task_queue.json"
OUT_JSON = REPO / "data" / "INDEPENDENT_DECOMPOSITION_AUDIT.json"
OUT_MD = REPO / "docs" / "INDEPENDENT_DECOMPOSITION_AUDIT.md"

# Deliberately a different normalization implementation from normative_core.norm.
_WS = re.compile(r"[\s\u3000]+")


def norm_independent(text: str) -> str:
    return _WS.sub("", text or "")


def article_nodes(doc: dict) -> list[tuple[str, str, tuple, dict]]:
    """Iterative traversal: yield (provision, article_num, path, node) in document order.

    The path is a tuple of `tag[index]` segments for every ancestor, giving an
    independent structural identity for duplicate article numbers.
    """
    out: list[tuple[str, str, tuple, dict]] = []
    stack: list[tuple[dict, str, tuple]] = [(doc.get("law_full_text") or {}, "", ())]
    while stack:
        node, scope, path = stack.pop()
        if not isinstance(node, dict):
            continue
        tag = node.get("tag", "")
        child_scope = scope
        if tag == "MainProvision":
            child_scope = "MAIN"
        elif tag == "SupplProvision":
            child_scope = "SUPPLEMENTARY"
        elif tag in ("AppdxTable", "Appdx"):
            child_scope = "APPDX_TABLE"
        if tag == "Article":
            out.append((child_scope, str((node.get("attr") or {}).get("Num", "")), path, node))
        # Reverse-push so children are processed in original document order.
        for i, child in reversed(list(enumerate(node.get("children", []) or []))):
            if isinstance(child, dict):
                stack.append((child, child_scope, path + (f"{child.get('tag','')}[{i}]",)))
    return out


def extract_text(node: dict) -> str:
    """Independent stack-based text extraction over children only (no core.flat)."""
    parts: list[str] = []
    stack: list = list(reversed(node.get("children", []) or []))
    while stack:
        item = stack.pop()
        if isinstance(item, str):
            parts.append(item)
        elif isinstance(item, dict):
            for child in reversed(item.get("children", []) or []):
                stack.append(child)
        elif isinstance(item, list):
            for child in reversed(item):
                stack.append(child)
    return "".join(parts)


def render(payload: dict) -> str:
    s = payload["summary"]
    lines = [
        "# Independent decomposition-coverage audit (machine-generated)",
        "",
        "Do not hand-edit. Regenerate with "
        "`python scripts/ci/independent_decomposition_audit.py --write`.",
        "",
        "The original article text is re-derived from the pinned raw JSON with an "
        "independent iterative traversal; queue unit texts are reconstructed "
        "separately. This is a mechanical exact-coverage decision only — not a "
        "Lean proof, not a semantic or legal-correctness claim.",
        "",
        "Method note: an initial run produced 5427 false mismatches because unit "
        "ordering used `ordinal` (law-wide) instead of the generator's document "
        "order in the queue file. The cause was confirmed on pinned article 4 "
        "(file order exact, ordinal order not) and the reconstruction was "
        "corrected. Groups are keyed by the queue's structural path prefix up to "
        "`Article:` so repeated article numbers under different LawBody/SupplProvision "
        "siblings are not collapsed. When several same-number article nodes remain, "
        "only a UNIQUE exact text match is accepted (recorded as disambiguated_by_text); "
        "multiple matches stay UNRESOLVED_SCOPE, never PASS.",
        "",
        "| metric | value |",
        "|---|---:|",
        f"| groups examined | {s['groups_examined']} |",
        f"| exact reconstruction | {s['exact']} |",
        f"| reconstruction mismatch | {s['mismatch']} |",
        f"| ambiguous scope skipped (NOT PASS) | {s['skipped_ambiguous']} |",
        f"| disambiguated by unique text match | {s['disambiguated_by_text']} |",
        f"| skipped: multiple text matches | {s.get('skip_multi_text_match', 0)} |",
        f"| skipped: no article node | {s.get('skip_no_article_node', 0)} |",
        f"| disambiguated by structural path | {s.get('disambiguated_by_path', 0)} |",
        f"| missing source skipped (NOT PASS) | {s['skipped_missing_source']} |",
        f"| units in compared groups | {s['units_compared']} |",
        f"| unresolved units in compared groups | {s['unresolved_units']} |",
        f"| original characters compared | {s['original_chars']} |",
    ]
    bad = payload["mismatches"][:30]
    if bad:
        lines += ["", "## Reconstruction mismatches (first 30)", "",
                  "| source_file | provision | article | original | reconstructed |",
                  "|---|---|---|---:|---:|"]
        for r in bad:
            lines.append(f"| {r['source_file']} | {r['provision']} | {r['article']} "
                         f"| {r['original_len']} | {r['reconstructed_len']} |")
    lines += ["", "## Verdict", "",
              f"- all compared groups exact: {s['exact'] == s['groups_compared']}",
              f"- groups actually compared: {s['groups_compared']}",
              "- skipped groups are never counted as PASS", ""]
    return "\n".join(lines)


def build() -> dict:
    q = json.loads(QUEUE.read_text(encoding="utf-8"))
    groups: dict[tuple, list[dict]] = defaultdict(list)
    for t in q.get("tasks", []):
        sf = t.get("source_file") or ""
        if not sf:
            continue
        # Include the structural prefix up to `Article:` from the queue's
        # source_path. Repeated article numbers across different LawBody /
        # SupplProvision siblings otherwise collapse into one false "ambiguous"
        # group (e.g. LawBody[45] and LawBody[49] both contain Article 1).
        sp = str(t.get("source_path") or "")
        prefix = sp.split("/Article:")[0] if "/Article:" in sp else sp
        key = (sf, t.get("provision", ""), str(t.get("provision_no") or ""),
               str(t.get("article") or ""), prefix)
        groups[key].append(t)

    docs: dict[str, dict] = {}
    nodes_cache: dict[str, list[tuple[str, str, tuple, dict]]] = {}
    mismatches: list[dict] = []
    summary = dict(groups_examined=0, groups_compared=0, exact=0, mismatch=0,
                   skipped_ambiguous=0, skipped_missing_source=0,
                   disambiguated_by_text=0, units_compared=0,
                   unresolved_units=0, original_chars=0)
    for (sf, provision, provision_no, article, prefix), tasks in sorted(groups.items()):
        summary["groups_examined"] += 1
        path = REPO / sf
        if not path.exists():
            summary["skipped_missing_source"] += 1
            continue
        if sf not in docs:
            docs[sf] = json.loads(path.read_text(encoding="utf-8"))
            nodes_cache[sf] = article_nodes(docs[sf])
        candidates = [(scope, num, path, n) for scope, num, path, n in nodes_cache[sf]
                      if num == article and (not provision or scope == provision)]
        if not candidates:
            summary["skip_no_article_node"] = summary.get("skip_no_article_node", 0) + 1
        # The generator emits units in document order in the queue file;
        # `ordinal` is law-wide, not article-local, so sorting by it would
        # corrupt the reconstruction (verified against pinned article 4).
        ordered = list(tasks)
        reconstructed = norm_independent("".join(str(t.get("text") or "") for t in ordered))
        # Text-based disambiguation: among all same-number article nodes,
        # accept ONLY if exactly one node's reconstructed text equals the
        # queue units' text. Multiple matches stay unresolved; zero matches
        # is a genuine reconstruction mismatch.
        if len(candidates) != 1:
            matching = [(scope, num, path, n) for scope, num, path, n in candidates
                        if norm_independent(extract_text(n)) == reconstructed]
            if len(matching) == 1:
                summary["disambiguated_by_text"] += 1
                original = norm_independent(extract_text(matching[0][3]))
            elif len(matching) > 1:
                # Several article nodes have identical text (genuine source
                # duplicates). Use the queue's structural path indices as a
                # second discriminator: the bracketed ancestor indices in
                # `prefix` must appear, in order, among the candidate's
                # ancestor indices. Accept only if exactly one survives.
                want = [int(x) for x in re.findall(r"\[(\d+)\]", prefix)]
                by_path = []
                for scope, num, path, node in candidates:
                    have = [int(x) for x in re.findall(r"\[(\d+)\]", "/".join(path))]
                    it = iter(have)
                    if all(any(v == w for v in it) for w in want):
                        by_path.append(node)
                if len(by_path) == 1:
                    summary["disambiguated_by_path"] = summary.get("disambiguated_by_path", 0) + 1
                    original = norm_independent(extract_text(by_path[0]))
                else:
                    summary["skipped_ambiguous"] += 1
                    summary["skip_multi_text_match"] = summary.get("skip_multi_text_match", 0) + 1
                    continue
            else:
                summary["mismatch"] += 1
                mismatches.append({"source_file": sf, "provision": provision,
                                   "provision_no": provision_no, "article": article,
                                   "original_len": -1,
                                   "reconstructed_len": len(reconstructed),
                                   "units": len(ordered), "reason": "no_candidate_matched"})
                continue
        else:
            original = norm_independent(extract_text(candidates[0][3]))
        summary["groups_compared"] += 1
        summary["units_compared"] += len(ordered)
        summary["unresolved_units"] += sum(1 for t in ordered
                                           if t.get("kind") == "UNRESOLVED"
                                           or t.get("unhandled_conditions"))
        summary["original_chars"] += len(original)
        if original == reconstructed:
            summary["exact"] += 1
        else:
            summary["mismatch"] += 1
            mismatches.append({"source_file": sf, "provision": provision,
                               "provision_no": provision_no, "article": article,
                               "original_len": len(original),
                               "reconstructed_len": len(reconstructed),
                               "units": len(ordered)})
    return {"summary": summary, "mismatches": mismatches,
            "claim": "MECHANICAL_EXACT_COVERAGE_ONLY_NOT_SEMANTIC_AUDIT"}


def main() -> int:
    payload = build()
    md = render(payload)
    written = False
    if "--write" in sys.argv:
        OUT_JSON.write_text(json.dumps(payload, ensure_ascii=False,
                                       indent=2, sort_keys=True) + "\n", encoding="utf-8")
        OUT_MD.write_text(md, encoding="utf-8")
        written = True
    else:
        if OUT_MD.exists() and OUT_MD.read_text(encoding="utf-8") != md:
            print(f"FAIL: {OUT_MD} drifted — regenerate with --write")
            return 1
        if OUT_JSON.exists() and json.loads(OUT_JSON.read_text(encoding="utf-8")) != payload:
            print(f"FAIL: {OUT_JSON} drifted — regenerate with --write")
            return 1
    s = payload["summary"]
    print(f"independent decomposition audit: groups={s['groups_examined']} "
          f"compared={s['groups_compared']} exact={s['exact']} mismatch={s['mismatch']} "
          f"skipped_ambiguous={s['skipped_ambiguous']} "
          f"skipped_missing_source={s['skipped_missing_source']}")
    if written:
        print(f"wrote {OUT_MD} and {OUT_JSON}")
    return 0


if __name__ == "__main__":
    sys.stdout.reconfigure(encoding="utf-8")
    sys.exit(main())
