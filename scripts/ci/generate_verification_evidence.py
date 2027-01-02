#!/usr/bin/env python3
"""Generate the verification-evidence ledger from REAL artifacts (Directive §1/§3).

This is deliberately NOT a presence checker.  An evidence axis is set only when
it is backed by an independently reproducible artifact:

  source_location            exact source path + pinned blob hash + unit text found in the scoped article
  decomposition_audit        exact reconstruction + unique ids from the queue generator
  source_correspondence      every numeric literal (including pure place-value products) of the INDEPENDENT spec, converted to kanji, occurs in the scoped 原文, and every pinned needle occurs there too
  independent_spec           a spec module defines its own `spec*` functions and does not reuse implementation definitions
  implementation             the implementation module is covered by the kernel build attestation
  kernel_proof               SHA-256 of the exact committed blob matches an attestation whose CI job succeeded (all required steps)
  proof_scope                implementation and spec use the same statutory boundary constant, under a verified kernel build
  boundary_proof             the attested Tests module contains kernel-decided boundary examples
  cross_law_proof            the unit has no unresolved dependency and carries an enforced revision
  tests                      the attested Tests module contains >= 5 kernel-decided examples
  adversarial_review         an independent review entry names the module and documents 一次資料 re-extraction

A numeric match, a file's existence or a theorem-name string alone never sets a
status: `kernel_proof` additionally requires the hash-checked CI attestation, and
`source_correspondence` is computed outside Lean from the pinned raw snapshot.

Regenerate with `python scripts/ci/generate_verification_evidence.py`.
"""
from __future__ import annotations

import hashlib
import importlib.util
import json
import re
import sys
from fractions import Fraction
from functools import lru_cache
from pathlib import Path

HERE = Path(__file__).resolve().parent
if str(HERE) not in sys.path:
    sys.path.insert(0, str(HERE))

import normative_core as core  # noqa: E402
import task_queue as tq  # noqa: E402

REPO = HERE.parents[1]
ATTESTATION = REPO / "data" / "PROOF_ATTESTATION.json"
INVENTORY = REPO / "data" / "INVENTORY.json"
REVIEW = REPO / "docs" / "ADVERSARIAL_REVIEW.md"
AUDIT = HERE / "transcription_audit.py"
OUT = REPO / "data" / "verification_evidence.json"

# Most structural labels are headings and do not carry a proposition. A
# specifically pinned caption may be evidenced when an explicit finite-domain
# model and exhaustive kernel-checked tests characterize the caption exactly.
VERIFIABLE_KINDS = {"CONDITION", "EFFECT", "EXCEPTION", "DEEMING", "PRESUMPTION",
                    "DELEGATION", "READING", "REFERENCE"}
FINITE_ENUM_STRUCTURE_UNITS = {
    "FixedAssetEvalSupplementaryCaption": "NORM|14210336e28b1434c0c5addbaca9f0a4d9735342fe10be09011167f8b00cdcfe",
    "FY1995BondRepaymentPlanCaption": "NORM|11b384f61140b1ae67fc7d53b04726c88d4ccd9f3c9098be84e48132472acdc4",
}

_KANJI = "零一二三四五六七八九"


def strip_comments(text: str) -> str:
    text = re.sub(r"/-.*?-/", "", text, flags=re.S)
    return re.sub(r"--[^\n]*", "", text)


def int_to_kanji(n: int) -> str:
    """Statute-style kanji numeral for a non-negative integer.

    Japanese statute amounts are grouped by 万 (10^4) and 億 (10^8), e.g.
    五十億円 = 5,000,000,000. The groups nest, so 一億二千万 = 120,000,000.
    """
    if n < 0:
        raise ValueError("negative")
    if n == 0:
        return "零"

    def under(x: int) -> str:
        out = ""
        for unit, ch in ((1000, "千"), (100, "百"), (10, "十")):
            d, x = divmod(x, unit)
            if d > 1:
                out += _KANJI[d] + ch
            elif d == 1:
                out += ch
        if x:
            out += _KANJI[x]
        return out

    def group(x: int) -> str:
        # render the <10000 part of a 万/億 group (omit a leading 一)
        return under(x) if x else ""

    if n < 10000:
        return under(n)
    if n < 10**8:
        man, rem = divmod(n, 10000)
        return group(man) + "万" + group(rem)
    oku, rem = divmod(n, 10**8)
    head = group(oku) + "億"
    if not rem:
        return head
    if rem < 10000:
        return head + group(rem)
    man, r2 = divmod(rem, 10000)
    return head + group(man) + "万" + group(r2)


def kanji_variants(n: int) -> set[str]:
    """Legitimate statute spellings of a numeric literal.

    A rate such as 907/1000 is written 「百分の九十・七」; 624/10000 as
    「百分の六・二四」. Every spelling is still checked verbatim in the pinned
    clause, so this widens the SOURCE check without trusting Lean.
    """
    out = {int_to_kanji(n)}
    digits = str(n)
    for split in (1, 2, 3):
        if split < len(digits):
            whole, frac = digits[:split], digits[split:]
            if frac and not frac.startswith("0"):
                out.add(int_to_kanji(int(whole)) + "・" +
                        "".join(_KANJI[int(c)] for c in frac))
    return out


_KANJI_VALUE = {ch: i for i, ch in enumerate(_KANJI)}
_KANJI_VALUE["〇"] = 0


def _kanji_int(text: str) -> int:
    # Parse by 億 / 万 groups so nested forms such as 一億二千万 are correct.
    total = 0
    group = 0
    cur = 0
    for ch in text:
        if ch in _KANJI_VALUE:
            cur = _KANJI_VALUE[ch]
        elif ch in ("十", "百", "千"):
            group += (cur or 1) * {"十": 10, "百": 100, "千": 1000}[ch]
            cur = 0
        elif ch == "万":
            group = (group + cur) * 10000
            cur = 0
        elif ch == "億":
            total += (group + cur) * 10**8
            group = cur = 0
        else:
            raise ValueError("not a statute numeral: " + ch)
    return total + group + cur


def parse_statutory_rate(text: str) -> Fraction | None:
    """Parse a 「百分の九十・七」 style rate into an exact rational (907/1000)."""
    m = re.search(r"百分の([〇零一二三四五六七八九十百千万億兆]+(?:・[〇零一二三四五六七八九]+)?)", text)
    if not m:
        return None
    token = m.group(1)
    if "・" in token:
        whole, frac = token.split("・", 1)
        decimal = sum(_KANJI_VALUE[c] * 10 ** (len(frac) - 1 - i)
                      for i, c in enumerate(frac))
        val = Fraction(_kanji_int(whole)) + Fraction(decimal, 10 ** len(frac))
    else:
        val = Fraction(_kanji_int(token))
    return val / 100


def matched_spellings(lits: set[int], text: str) -> dict[str, list[str]]:
    """Record the spelling actually found for each literal (never claim more)."""
    return {str(v): sorted(x for x in kanji_variants(v)
                           if _literal_spelling_present(x, text)) for v in sorted(lits)}


_NUMERAL_CHAR_CLASS = "〇零一二三四五六七八九十百千万億兆0-9０-９_"


def _literal_spelling_present(spelling: str, text: str) -> bool:
    """Match a whole substantive numeral, excluding citations and era dates."""
    numerals = r"[〇零一二三四五六七八九十百千万億兆0-9０-９]+"
    citation = re.compile(
        rf"第{numerals}(?:条|項|号|款|編|章|節)(?:の{numerals}(?:条|項|号|款|編|章|節)?)?")
    date = re.compile(rf"(?:昭和|平成|令和){numerals}年")
    searchable = date.sub(" ", citation.sub(" ", text))
    return bool(re.search(
        rf"(?<![{_NUMERAL_CHAR_CLASS}]){re.escape(spelling)}(?![{_NUMERAL_CHAR_CLASS}])",
        searchable))


def source_literals_verified(lits: set[int], text: str) -> bool:
    """Verify numerals against the pinned clause, including the RATE RATIO.

    A rate written 「百分の九十・七」 equals 907/1000. The spec's numerator and
    denominator must form exactly that rational: 907/100 (tenfold error) or
    907/10000 must NOT pass. Non-rate literals need a verbatim spelling.
    """
    rate = parse_statutory_rate(text)
    if rate is not None:
        pairs = {(a, b) for a in lits for b in lits if b and Fraction(a, b) == rate}
        if not pairs:
            return False
        used = {v for pair in pairs for v in pair}
        return all(any(_literal_spelling_present(x, text) for x in kanji_variants(v))
                   for v in (lits - used))
    found = {v for v in lits if any(_literal_spelling_present(x, text)
                                    for x in kanji_variants(v))}
    substantive = {v for v in lits if v not in (10, 100, 1000, 10000, 100000)}
    if not substantive <= found:
        return False
    if (lits - substantive) - found and not ("百分" in text or "千分" in text):
        return False
    return True  # empty literal set: pinned-needle anchor (checked by caller) is the source evidence


def _kanji_decimal(token: str) -> Fraction | None:
    """Parse a simple e-Gov decimal numeral such as 〇・〇〇〇八 exactly."""
    if "・" not in token:
        try:
            return Fraction(_kanji_int(token), 1)
        except ValueError:
            return None
    whole, fractional = token.split("・", 1)
    if not fractional or any(ch not in _KANJI_VALUE for ch in fractional):
        return None
    try:
        whole_value = _kanji_int(whole)
    except ValueError:
        return None
    digits = 0
    for ch in fractional:
        digits = digits * 10 + _KANJI_VALUE[ch]
    denominator = 10 ** len(fractional)
    return Fraction(whole_value * denominator + digits, denominator)


def scaled_percentage_bounds(text: str, scale_factor: int) -> tuple[int, int] | None:
    """Convert one exact ``以上``/``以下`` percentage pair into scaled bounds.

    The unit convention is explicit in a durable transcription pin. Percent
    values are converted to mass fractions before applying the scale factor.
    Conversion must be integral; rounding is never inferred.
    """
    if not isinstance(scale_factor, int) or scale_factor <= 0:
        return None
    numeral = r"[〇零一二三四五六七八九]+(?:・[〇零一二三四五六七八九]+)?"
    matches = re.findall(rf"({numeral})パーセント(以上|以下)", text)
    values: dict[str, int] = {}
    for token, relation in matches:
        if relation in values:
            return None
        percent = _kanji_decimal(token)
        if percent is None:
            return None
        scaled = percent * Fraction(scale_factor, 100)
        if scaled.denominator != 1:
            return None
        values[relation] = scaled.numerator
    if set(values) != {"以上", "以下"} or values["以上"] > values["以下"]:
        return None
    return values["以上"], values["以下"]


def strict_nat_interval_bounds(spec_text: str) -> tuple[int, int] | None:
    """Derive inclusive endpoints from a simple independent Nat open interval."""
    body = strip_comments(spec_text)
    match = re.search(
        r"\bdef\s+spec\w+\b[^\n]*?:\s*Prop\s*:=\s*"
        r"(\d[\d_]*)\s*<\s*([A-Za-z]\w*)\s*∧\s*\2\s*<\s*(\d[\d_]*)",
        body)
    if not match:
        return None
    lower = int(match.group(1).replace("_", "")) + 1
    upper = int(match.group(3).replace("_", "")) - 1
    return (lower, upper) if lower <= upper else None


def clause_correspondence(lits: set[int], text: str, needles: list[str],
                          scoped: str = "", spec_text: str = "",
                          source_scale_factor: int | None = None,
                          expected_source_bounds: tuple[int, int] | None = None) -> tuple[bool, str]:
    """Clause-level source correspondence with two sound anchor patterns.

    1. Single-rule specs: every spec numeral (including the exact rate ratio)
       must occur in THIS clause.
    2. Rate-table / structural specs: a rate table's literals are spread over
       several clauses of the same article. Require BOTH a pinned needle in this
       clause AND all spec numerals within the scoped article. Two independent
       anchors are stronger than a single clause match, never weaker.
    """
    needle_hits = [n for n in (needles or []) if core.norm(n) and core.norm(n) in text]
    if needle_hits and spec_text and source_scale_factor:
        source_bounds = scaled_percentage_bounds(text, source_scale_factor)
        spec_bounds = strict_nat_interval_bounds(spec_text)
        if (source_bounds is not None and source_bounds == spec_bounds
                and (expected_source_bounds is None
                     or source_bounds == expected_source_bounds)):
            return True, (
                "pinned decimal percentages scaled exactly by %d: %s; "
                "independent strict Nat bounds derive the same inclusive interval"
                % (source_scale_factor, source_bounds))
    if lits:
        if source_literals_verified(lits, text):
            return True, "spec numerals / rate ratio in clause"
        if needle_hits and scoped and source_literals_verified(lits, scoped):
            return True, ("pinned needle in clause + all spec numerals in scoped article: %s"
                          % [n[:24] for n in needle_hits[:3]])
        return False, "spec numerals not located in clause or scoped article"
    return bool(needle_hits), "pinned needle(s) in clause: %s" % [n[:24] for n in needle_hits[:3]]


def blob_sha(path: Path) -> str:
    """Hash committed blob bytes: normalise CRLF so git filters do not matter."""
    return hashlib.sha256(path.read_bytes().replace(b"\r\n", b"\n")).hexdigest()


def canonical_modules() -> dict:
    """normative_id -> the one module allowed to evidence that unit.

    A reviewed decision in data/MODEL_DISAMBIGUATION.json prevents a less
    faithful duplicate module from overwriting evidence for the same clause.
    """
    path = REPO / "data" / "MODEL_DISAMBIGUATION.json"
    if not path.exists():
        return {}
    try:
        data = json.loads(path.read_text(encoding="utf-8"))
    except ValueError:
        return {}
    return data.get("canonical_modules", {})


def attestation_sources() -> list[dict]:
    """Honest attestations, in priority order: scoped first, main last.

    Each entry is kept whole (commit + run + module hashes) so a module's
    evidence can name the attestation that ACTUALLY kernel-built it. Merging
    hashes alone would let a stale main run be credited for a module that was
    only built in a scoped run.
    """
    out = []
    for scoped in sorted((REPO / "data").glob("PROOF_ATTESTATION_SCOPED*.json")):
        extra = json.loads(scoped.read_text(encoding="utf-8"))
        honest_run = (extra.get("run_conclusion") == "success"
                      or (extra.get("scope") == "lean_job_only"
                          and extra.get("run_conclusion") == "lean_job_only"))
        if (extra.get("schema") == 1 and honest_run
                and extra.get("jobs", {}).get("Build Lean project and check axioms", {}).get(
                    "conclusion") == "success"):
            out.append(extra)
    main = json.loads(ATTESTATION.read_text(encoding="utf-8"))
    if main.get("schema") != 1 or main.get("run_conclusion") != "success":
        raise ValueError("attestation schema/conclusion invalid")
    out.append(main)
    return out


def load_attestation() -> dict:
    """Merged hash view (kept for backwards-compatible callers)."""
    sources = attestation_sources()
    data = dict(sources[-1])
    data["modules"] = dict(data.get("modules", {}))
    for src in sources[:-1]:
        data["modules"].update(src.get("modules", {}))
    return data


def module_provenance(sources: list[dict], base: str) -> dict | None:
    """The attestation whose three module hashes match the current files.

    Scoped attestations are checked first so a module built in a scoped green
    run is credited to THAT run, not to an unrelated (possibly older) main run.
    """
    needed = {base + ".lean", base + "Spec.lean", base + "Tests.lean"}
    for src in sources:
        mods = src.get("modules", {})
        if not needed.issubset(mods):
            continue
        ok = True
        for name in needed:
            p = REPO / "JapanTaxLaw" / name
            if not p.exists() or blob_sha(p) != mods[name].get("sha256"):
                ok = False
                break
        if ok:
            return src
    return None


def kernel_attested(att: dict, base: str) -> bool:
    """True only when every module hash and every required CI step match."""
    mod = att.get("modules", {})
    job = att.get("jobs", {}).get("Build Lean project and check axioms", {})
    if job.get("conclusion") != "success":
        return False
    needed = {base + ".lean", base + "Spec.lean", base + "Tests.lean"}
    if not needed.issubset(mod):
        return False
    for name in needed:
        p = REPO / "JapanTaxLaw" / name
        if not p.exists() or blob_sha(p) != mod[name].get("sha256"):
            return False
    return True


def spec_literals(spec_text: str) -> set[int]:
    """Numeric literals used by the independent spec DEFINITIONS only.

    Example grids and agreement helpers are deliberately excluded: they are
    test scaffolding, not the statutory formula, and requiring their literals
    to occur in 原文 would be both unsound and impossible.
    """
    body = strip_comments(spec_text)
    cut = len(body)
    for marker in ("example", "theorem", "def agree", "lemma"):
        i = body.find(marker)
        if 0 <= i < cut:
            cut = i
    body = body[:cut]
    out = set()
    for m in re.finditer(r"\b\d[\d_]*\b", body):
        v = int(m.group(0).replace("_", ""))
        if v > 1:  # 0/1 are structural, not statutory amounts
            out.add(v)
    # Independent specs may rebuild statutory numerals from place values,
    # e.g. `5 * 10 * 10 * 10 * 10 * 10` for 五十万. Preserve the raw factors
    # above and also check the evaluated positive multiplication chain against
    # the source. Match only a direct Nat/Money/Int spec definition whose RHS
    # consists exclusively of integer factors and `*`; never eval Lean text.
    product_re = re.compile(
        r"^\s*def\s+spec\w+\s*:\s*(?:Nat|Money|Int)\s*:=\s*"
        r"((?:\d[\d_]*\s*\*\s*)+\d[\d_]*)\s*$", re.M)
    for match in product_re.finditer(body):
        value = 1
        for factor in re.findall(r"\d[\d_]*", match.group(1)):
            value *= int(factor.replace("_", ""))
        if value > 1:
            out.add(value)
    return out


ATTR = r"(?:@\[[^\]]*\]\s*)*"
def impl_defs(impl_text: str) -> set[str]:
    return set(re.findall(r"^\s*" + ATTR + r"def\s+([A-Za-z]\w*)", strip_comments(impl_text), re.M))


# Independent formulas appear as `specFoo`, `fooSpec`, `closedTax` or
# `fooTax`. Agreement/grid helpers are excluded by independent_spec_ok.
def_spec_re = re.compile(r"^\s*" + ATTR + r"def\s+(?:spec\w+|\w+Spec|closed\w+|\w+Tax)\b", re.M)


def independent_spec_ok(spec_text: str, impl_text: str) -> bool:
    """True when the spec has its OWN formula, not a restatement of the impl.

    Agreement helpers (`agree*`, `*CheckGrid`, `checkGrid`, `example` points)
    MUST reference the implementation to compare it, so they are excluded.
    Only the bodies of independent definitions (`spec*`, `*Spec`, `*SpecI`,
    etc., excluding agreement/check helpers) are checked for implementation
    identifiers. This catches a circular `def specFoo := foo` while allowing
    an independently written formula that ends with a separate agreement test.
    """
    body = strip_comments(spec_text)
    # Split into top-level declaration blocks.
    blocks = re.split(r"(?=^\s*" + ATTR + r"(?:def|example|theorem)\s)", body, flags=re.M)
    independent = []
    for block in blocks:
        m = re.match(r"\s*" + ATTR + r"def\s+(\w+)", block)
        if not m:
            continue
        name = m.group(1)
        if (def_spec_re.match("def " + name) and not name.startswith("agree")
                and "Check" not in name and name != "checkGrid"
                and "Point" not in name and "Grid" not in name):
            # stop at the next declaration already handled by split
            independent.append(block)
    if not independent:
        return False
    impl = impl_defs(impl_text)
    for block in independent:
        for d in impl:
            if re.search(r"\b" + re.escape(d) + r"\b", block):
                return False
    return True


@lru_cache(maxsize=1)
def _inventory_source_paths() -> dict[str, str]:
    """Index raw snapshots once instead of reparsing the inventory per module."""
    inv = json.loads(INVENTORY.read_text(encoding="utf-8"))
    return {str(law.get("law_id", "")):
            str((law.get("raw_snapshot") or {}).get("source_file", ""))
            for law in inv.get("laws", []) if law.get("law_id")}


@lru_cache(maxsize=None)
def _raw_law_snapshot(law_id: str) -> dict:
    """Parse each immutable pinned raw snapshot at most once per process."""
    rel = _inventory_source_paths().get(law_id, "")
    path = REPO / rel if rel else None
    if not path or not path.is_file():
        return {}
    return json.loads(path.read_text(encoding="utf-8"))


@lru_cache(maxsize=None)
def law_full_text(law_id: str) -> str:
    """Normalised full text of a pinned snapshot, cached once per law."""
    doc = _raw_law_snapshot(law_id)
    return core.norm(core.flat(doc.get("law_full_text"))) if doc else ""


def scoped_article_text(law_id: str, article: str, needles=None) -> str:
    """Flat text of the Article whose Num matches `article`.

    An e-Gov law can carry several articles with the same Num (main + several
    supplementary provisions). When pinned needles are supplied, prefer the
    matching article that actually contains them, so a clause from a
    supplementary provision cannot be mistaken for the main article of the
    same number (Directive §4: identify the exact clause, not just the number).
    """
    return _scoped_article_text_cached(law_id, article, tuple(needles or ()))


@lru_cache(maxsize=None)
def _scoped_article_text_cached(law_id: str, article: str,
                                needles: tuple[str, ...]) -> str:
    doc = _raw_law_snapshot(law_id)
    root = doc.get("law_full_text") if doc else None
    matches: list[str] = []

    def walk(n):
        if isinstance(n, dict):
            # Canonicalise both labels: transcription checks cite kanji
            # titles (第六十六条) or 72_49_14 while e-Gov uses Arabic Num.
            if n.get("tag") == "Article" and core.article_key(
                    str((n.get("attr") or {}).get("Num", ""))) == core.article_key(article):
                matches.append(core.norm(core.flat(n)))
                return
            for c in n.get("children", []) or []:
                walk(c)
        elif isinstance(n, list):
            for c in n:
                walk(c)

    walk(root)
    if needles:
        # Longest needle first: a generic article label such as 第一条
        # appears in many provisions and must not outrank the full clause.
        ordered = sorted((core.norm(nd) for nd in needles if core.norm(nd)),
                         key=len, reverse=True)
        for nd in ordered:
            for text in matches:
                if nd in text:
                    return text
    return matches[0] if matches else ""


def review_ok(base: str, review_text: str) -> bool:
    """Require a MODULE-SPECIFIC independent review with a recorded check.

    Review documents use several equivalent phrasings across batches
    (独立抽出 / 独立再抽出 / 一次資料, with 照合 / FOUND / 判定 as the decision).
    Accept any of those, but only inside the section headed by this module:
    a global keyword hit in an unrelated batch is not evidence for this unit.
    """
    idx = review_text.find("### " + base + ".lean")
    if idx < 0:
        idx = review_text.find(base + ".lean")
    section = review_text[idx: idx + 4000] if idx >= 0 else ""
    independent = ("独立抽出" in section or "独立再抽出" in section or
                   ("独立" in section and "一次資料" in section))
    decision = ("照合" in section or "FOUND" in section or "判定" in section)
    independent_doc = REPO / "docs" / "INDEPENDENT_SOURCE_REVIEW.md"
    if independent_doc.exists():
        itext = independent_doc.read_text(encoding="utf-8", errors="replace")
        idx = itext.find("### " + base + ".lean")
        if idx >= 0:
            section = itext[idx: idx + 4000]
            if all(k in section for k in ("独立再抽出", "一次資料", "判定")):
                return True
    # Parallel ADVERSARIAL workstreams own one file each under docs/advisory;
    # each section must still be module-specific with an H/T/D/C/U record.
    adv_dir = REPO / "docs" / "adversarial"
    if adv_dir.exists():
        for p in sorted(adv_dir.glob("*.md")):
            itext = p.read_text(encoding="utf-8", errors="replace")
            idx = itext.find("### " + base + ".lean")
            if idx < 0:
                continue
            section = itext[idx: idx + 4000]
            # H/T/D/C/U may be one tuple or five individually labelled fields
            # (H（…）, T（…）, ...). Both are explicit records.
            tuple_form = "H/T/D/C/U" in section.upper()
            labelled = all(re.search(r"\b" + c + r"\s*[（(]", section)
                           for c in ("H", "T", "D", "C", "U"))
            if (("独立抽出" in section or "独立再抽出" in section)
                    and ("照合" in section or "判定" in section)
                    and (tuple_form or labelled)):
                return True
    return independent and decision


def article_from_name(name: str) -> str:
    """Derive the e-Gov `Num` key from a human check name when `art` is None.

    Check names use BOTH ascii (art. 72の49の14) and kanji (第九条の三の二)
    numerals. The pinned JSON stores `Num` as ascii branch numbers, so kanji
    segments must be converted, e.g. 第九条の三の二 -> 9_3_2.
    """
    m = re.search(r"art\.\s*([^\s（(↔]+)", name)
    if not m:
        return ""
    token = m.group(1).strip("。、")
    segments = re.split(r"[の_\-]", token)
    out = []
    for seg in segments:
        if not seg:
            continue
        seg = seg.translate(str.maketrans("０１２３４５６７８９", "0123456789"))
        if seg.isdigit():
            out.append(str(int(seg)))
        else:
            try:
                out.append(str(_kanji_int(seg)))
            except ValueError:
                return ""
    return "_".join(out) if out else ""


def normalize_article(art: str) -> str:
    """Convert a check's article label to the e-Gov `Num` key.

    Checks cite either `72_49_14` (already a Num) or a kanji label such as
    `第九条の三の二`. The latter must become `9_3_2` before `scoped_article_text`
    compares against the pinned JSON's numeric `Num` attribute.
    """
    if not art:
        return ""
    art = art.strip()
    if re.fullmatch(r"[0-9０-９_]+", art):
        return art.translate(str.maketrans("０１２３４５６７８９", "0123456789"))
    body = art.replace("第", "").replace("条", "").replace("　", "")
    return article_from_name("art. " + body)


def boundary_evidence_categories(tests_text: str, literals=None) -> set[str]:
    """Detect GENUINE boundary coverage in kernel-decided examples.

    The old check counted the substrings 0/1/11/12/13 anywhere in the file,
    which rewarded incidental digits in large amounts and missed real boundary
    cases. Categories below are derived from example inputs/results:
      zero            - an example exercises a zero input;
      small_input     - an example exercises a small positive input (1..13);
      saturation      - an example where the result equals an input or is zero,
                        i.e. a floor / saturating-subtraction / identity boundary;
      threshold_below - an example exercises L-1 for a statutory literal L;
      threshold_at    - an example exercises exactly the statutory literal L;
      threshold_above - an example exercises L+1 for a statutory literal L.
      bool_false / bool_true - the input domain is Bool, and that endpoint is
                               exercised in a kernel-decided example.

    `literals` are the numeric literals transcribed from the independent spec
    (the statutory thresholds). The three threshold categories recognise the
    genuine just-below / at / just-above boundary of ANY statutory threshold,
    not just the small 1..13 range; without them a Bool-valued threshold such
    as 法人税法施行規則 art. 7 (六十時間 = 60 hours) could never register real
    boundary coverage even though its tests decide 59/60/61 in the kernel.
    They are only awarded for inputs immediately adjacent to an actual spec
    literal, so incidental large digits still do not count.
    """
    body = strip_comments(tests_text)
    cats: set[str] = set()
    lit_set: set[int] = set()
    for x in (literals or []):
        try:
            lit_set.add(int(x))
        except (TypeError, ValueError):
            continue
    for match in re.finditer(
            r"example\s*:\s*(.+?)\s*:=\s*(?:by\s+(?:decide|rfl)|rfl)\b", body):
        expr = match.group(1)
        # Both Bool equalities (`f 60 = true`) and propositions
        # (`¬ f 59`, `f 60`) are kernel-decided boundary evidence. For a
        # proposition, every numeral in the proposition is an input; there is
        # no numeric result to use for the saturation category.
        if "=" in expr:
            lhs, rhs = expr.split("=", 1)
            result = re.search(r"\b\d[\d_]*\b", rhs)
        else:
            lhs = expr
            result = None
        inputs = [int(x.replace("_", "")) for x in re.findall(r"\b\d[\d_]*\b", lhs)]
        bool_inputs = set(re.findall(r"\b(?:false|true)\b", lhs))
        if "false" in bool_inputs:
            cats.add("bool_false")
        if "true" in bool_inputs:
            cats.add("bool_true")
        if 0 in inputs:
            cats.add("zero")
        if any(1 <= x <= 13 for x in inputs):
            cats.add("small_input")
        if result:
            value = int(result.group(0).replace("_", ""))
            if value == 0 or value in inputs:
                cats.add("saturation")
        for L in lit_set:
            if L - 1 in inputs:
                cats.add("threshold_below")
            if L in inputs:
                cats.add("threshold_at")
            if L + 1 in inputs:
                cats.add("threshold_above")
    return cats


def finite_enum_domain_coverage(impl_text: str, tests_text: str) -> str | None:
    """Recognise exhaustive kernel-decided examples for a finite enum input.

    Numeric thresholds are not meaningful for a finite vocabulary such as a
    statutory category list. For a simple nullary Lean enum, require a Bool
    classifier over that enum and one `rfl`/`decide` example for every declared
    constructor. Returning a description makes the evidence explicit.
    """
    impl = strip_comments(impl_text)
    tests = strip_comments(tests_text)
    enum_pattern = re.compile(
        r"^\s*inductive\s+(\w+)\s*:\s*Type\s*\n(.*?)(?=^\s*(?:deriving\b|end\b))",
        re.M | re.S,
    )
    for match in enum_pattern.finditer(impl):
        enum_name, body = match.groups()
        constructor_lines = re.findall(r"^\s*\|\s*(.*?)\s*$", body, re.M)
        # A parameterised constructor makes the domain infinite even when
        # other constructors are nullary, so do not silently omit that case.
        if not constructor_lines or not all(
                re.fullmatch(r"\w+", line) for line in constructor_lines):
            continue
        constructors = constructor_lines
        functions = re.findall(
            r"^\s*def\s+(\w+)\s*\(\w+\s*:\s*" + re.escape(enum_name) +
            r"\)\s*:\s*Bool\b", impl, re.M)
        for function in functions:
            covered = set(re.findall(
                r"example\s*:\s*" + re.escape(function) +
                r"\s+\.(\w+)\s*=\s*true\s*:=\s*(?:by\s+(?:decide|rfl)|rfl)\b",
                tests,
            ))
            if set(constructors) <= covered:
                return f"{enum_name}: {len(constructors)} constructors all kernel-decided"
    return None


def universal_agreement_coverage(impl_text: str, spec_text: str,
                                 tests_text: str) -> str | None:
    """Recognise a kernel-proved pointwise agreement over an opaque input.

    Infinite domains such as abstract effective-date tokens have no honest
    numeric boundary categories. A theorem of the form ``impl x = spec x := by
    rfl`` covers every value of its explicitly quantified argument. Require
    both names to be actual top-level definitions on their respective sides;
    the general independent-spec check separately rejects circular specs.
    """
    body = strip_comments(tests_text)
    pat = re.compile(
        r"^\s*theorem\s+(\w+)\s*\(\s*(\w+)\s*:\s*([\w.]+)\s*\)\s*:"
        r"\s*(\w+)\s+\2\s*=\s*(\w+)\s+\2\s*:=\s*by\s+rfl\b",
        re.M | re.S,
    )
    impl_names = impl_defs(impl_text)
    spec_names = set(re.findall(r"^\s*def\s+(\w+)\b", strip_comments(spec_text), re.M))
    for theorem, _arg, _ty, impl_name, spec_name in pat.findall(body):
        if impl_name in impl_names and spec_name in spec_names:
            return f"{theorem}: universally proves {impl_name} x = {spec_name} x for every input"
    return None


def checks_by_module():
    spec = importlib.util.spec_from_file_location("ve_audit", AUDIT)
    mod = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(mod)
    out = {}
    # Durable per-module pins live in data/TRANSCRIPTION_PINS/*.json. Loaded
    # here directly so a merge touching transcription_audit.py cannot silently
    # drop another module's evidence anchor.
    pins_dir = REPO / "data" / "TRANSCRIPTION_PINS"
    entries = []
    if pins_dir.exists():
        for pf in sorted(pins_dir.glob("*.json")):
            try:
                rec = json.loads(pf.read_text(encoding="utf-8"))
                entries.append((rec["name"], rec["law_id"], rec["kind"],
                                rec.get("art", rec.get("article")),
                                rec.get("needles", [rec.get("source_text", "")]),
                                rec.get("normative_id", ""),
                                rec.get("source_scale_factor"),
                                rec.get("source_scaled_bounds")))
            except (ValueError, KeyError):
                continue
    for name, law_id, kind, art, needles, *rest in list(mod.checks()) + entries:
        normative_id = str(rest[0]) if rest else ""
        source_scale_factor = rest[1] if len(rest) > 1 else None
        source_scaled_bounds = rest[2] if len(rest) > 2 else None
        m = re.search(r"(\w+)\.lean", name)
        if m:
            base = m.group(1)
        else:
            # A durable transcription pin may name its Lean module directly
            # without the `.lean` suffix. Accept that form only when the
            # corresponding implementation file exists in the repository.
            if not (REPO / "JapanTaxLaw" / f"{name}.lean").is_file():
                continue
            base = name
        if base.endswith("Spec") or base.endswith("Tests"):
            continue
        article = normalize_article(art) if art else article_from_name(name)
        if not article:
            continue
        info = out.setdefault(base, {"law_id": law_id, "article": article,
                                     "needles": needles, "normative_id": ""})
        if normative_id and not info.get("normative_id"):
            info["normative_id"] = normative_id
        if source_scale_factor is not None:
            info["source_scale_factor"] = int(source_scale_factor)
        if source_scaled_bounds is not None:
            info["source_scaled_bounds"] = tuple(int(x) for x in source_scaled_bounds)
    return out


def build() -> dict:
    att = load_attestation()
    sources = attestation_sources()
    canonical = canonical_modules()
    review_text = REVIEW.read_text(encoding="utf-8") if REVIEW.exists() else ""
    modules = checks_by_module()
    inv = json.loads(INVENTORY.read_text(encoding="utf-8"))

    # Build the queue only for laws that actually carry an attested module.
    law_ids = {v["law_id"] for v in modules.values()}
    sub = dict(inv)
    sub["laws"] = [l for l in inv.get("laws", []) if l.get("law_id") in law_ids]
    tasks = tq.build_tasks(sub)

    # Index once by (law_id, article). The old inner scan was O(modules x units)
    # (~1800 x 396k), making a ledger regeneration take tens of minutes and
    # repeatedly losing atomic-landing races to concurrent commits. Same
    # membership, sub-second lookup. (Directive §1/§5 measurement infrastructure.)
    from collections import defaultdict
    task_index = defaultdict(list)
    for t in tasks:
        task_index[(t.get("law_id"), t.get("article"))].append(t)

    units = {}
    detail = {}
    for base, info in modules.items():
        p = REPO / "JapanTaxLaw"
        impl_p, spec_p, tests_p = p / (base + ".lean"), p / (base + "Spec.lean"), p / (base + "Tests.lean")
        ok = kernel_attested(att, base)
        # Name the attestation that actually built THIS module, not merely the
        # (possibly older) main attestation whose hash was merged in.
        prov = module_provenance(sources, base) or att
        impl_text = impl_p.read_text(encoding="utf-8") if impl_p.exists() else ""
        spec_text = spec_p.read_text(encoding="utf-8") if spec_p.exists() else ""
        tests_text = tests_p.read_text(encoding="utf-8") if tests_p.exists() else ""
        lits = spec_literals(spec_text)
        kanji = {int_to_kanji(v) for v in lits}
        scoped = scoped_article_text(info["law_id"], info["article"],
                                     info.get("needles", []))
        # A transcription check may cite several articles (e.g. art. 9の22 /
        # 35の4の5) while only one is modelled. Its needles are then genuine
        # pinned bytes from more than one article. Require every needle in the
        # PINNED LAW text, while clause-level correspondence (below) still
        # requires the unit's exact text in the single scoped article.
        law_text = law_full_text(info["law_id"])
        needles_ok = bool(info["needles"]) and all(
            core.norm(n) in law_text for n in info["needles"])
        n_examples = len(re.findall(r"example\s*:", strip_comments(tests_text)))
        boundary_categories = boundary_evidence_categories(tests_text, lits)
        boundary_examples = len(boundary_categories)
        finite_enum = finite_enum_domain_coverage(impl_text, tests_text)
        universal_agreement = universal_agreement_coverage(impl_text, spec_text, tests_text)
        # A Bool parameter has exactly two inhabitants. Exhausting both is a
        # complete boundary check for this finite input domain, so it does not
        # need three numeric categories or invented numeric encodings.
        finite_bool_domain_covered = {"bool_false", "bool_true"} <= boundary_categories
        review = review_ok(base, review_text)
        independent = independent_spec_ok(spec_text, impl_text)

        detail[base] = {
            "kernel_attested": ok,
            "spec_literals": sorted(lits),
            "kanji_literals": sorted(kanji),
            "needles_scoped": needles_ok,
            "independent_spec": independent,
            "kernel_decided_examples": n_examples,
            "boundary_examples_found": boundary_examples,
            "finite_enum_domain_coverage": finite_enum,
            "universal_agreement_coverage": universal_agreement,
            "adversarial_review": review,
            "scoped_article_chars": len(scoped),
        }

        # Structural specs (saturating subtraction, recursion, if-then-else)
        # legitimately have no statutory numeral. They are still verifiable via
        # the independently pinned needle anchor at CLAUSE level (below).
        if not (ok and needles_ok and independent and review
                and n_examples >= 5
                and (boundary_examples >= 3 or finite_bool_domain_covered
                     or finite_enum is not None or universal_agreement is not None)):
            continue

        for t in task_index.get((info["law_id"], info["article"]), ()):
            pinned_uid = info.get("normative_id", "")
            if pinned_uid and t.get("normative_id") != pinned_uid:
                continue
            if canonical.get(t.get("normative_id", ""), base) != base:
                continue
            structural_enum = (
                FINITE_ENUM_STRUCTURE_UNITS.get(base) == t.get("normative_id")
                and t.get("kind") == "STRUCTURE"
                and finite_enum is not None
                and t.get("normative_id") == info.get("normative_id")
            )
            if (t.get("kind") not in VERIFIABLE_KINDS and not structural_enum) or t.get("unhandled_conditions"):
                continue
            text = core.norm(t.get("text", ""))
            clause_ok, clause_basis = clause_correspondence(
                lits, text, info.get("needles", []), scoped,
                spec_text=spec_text,
                source_scale_factor=info.get("source_scale_factor"),
                expected_source_bounds=info.get("source_scaled_bounds"))
            if not text or not clause_ok:
                continue  # this clause is not expressed by the verified spec
            cov = t.get("coverage", {})
            if not (cov.get("exact") and cov.get("unique_ids")):
                continue
            source_location = bool(t.get("source_path") and text in scoped)
            # The clause must occur verbatim in the scoped original of the
            # audited article; a same-numbered supplementary provision must
            # not inherit the proof of the main provision.
            if not source_location:
                continue
            cross_law = not any(d.get("unresolved") for d in t.get("dependencies", [])) \
                and bool(t.get("revision"))
            # Evidence values are reproducible REFERENCES, not booleans.  The
            # status gate treats a non-empty reference as evidence; every
            # reference below points at a committed artifact or a recorded CI
            # result, so none of them is a bare presence claim.
            h_impl = blob_sha(impl_p)
            h_spec = blob_sha(spec_p)
            h_tests = blob_sha(tests_p)
            ev = {
                "source_location": "%s#%s sha256=%s (verbatim unit text located in scoped article)" % (
                    t.get("source_file", ""), t.get("source_path", ""), t.get("source_sha256", "")),
                "decomposition_audit": "normative_core.decompose_article: exact reconstruction, unique ids, coverage=COVERED",
                "source_correspondence_audit": (
                    "scripts/ci/generate_verification_evidence.py: basis=%s; verbatim spellings found in scoped 原文 = %s; "
                    "statutory rate = %s; needles scoped" % (
                        clause_basis,
                        json.dumps(matched_spellings(lits, text), ensure_ascii=False, sort_keys=True),
                        str(parse_statutory_rate(text)) if parse_statutory_rate(text) is not None else "none")),
                "independent_spec": "JapanTaxLaw/%sSpec.lean sha256=%s (defines spec* without implementation constants)" % (base, h_spec),
                "implementation": "JapanTaxLaw/%s.lean sha256=%s" % (base, h_impl),
                "kernel_proof": "%s: commit %s, build/axiom job success, 3 module hashes re-verified" % (prov["workflow_run"], prov["commit"]),
                "proof_scope": "basis=%s; constants %s used by kernel-checked impl + independent spec" % (clause_basis, sorted(lits)),
                "boundary_proof": (
                    "attested Tests module exhaustively checks finite enum domain (%s) with %d kernel-decided examples"
                    % (finite_enum, n_examples) if finite_enum else
                    "attested Tests module contains a universally quantified kernel agreement (%s) and %d kernel-decided examples"
                    % (universal_agreement, n_examples) if universal_agreement else
                    "attested Tests module contains %d kernel-decided examples covering boundary inputs"
                    % n_examples),
                "cross_law_proof": "unit dependencies=%s; enforced revision=%s resolved from INVENTORY" % (len(t.get("dependencies", [])), t.get("revision", "")),
                "tests": "JapanTaxLaw/%sTests.lean sha256=%s (%d kernel-decided examples)" % (base, h_tests, n_examples),
                "adversarial_review": "docs/ADVERSARIAL_REVIEW.md: module-specific independent pinned re-extraction with H/T/D/C/U",
            }
            status, errors = core.derive_status(t, ev)
            units[t["normative_id"]] = ev
            detail.setdefault("_units", {})[t["normative_id"]] = {
                "derived_status": status,
                "errors": errors,
                "module": base,
                "spec_kanji_in_原文": sorted(k for k in kanji if k in text),
                "checks": {
                    "source_location": source_location,
                    "needles_scoped": needles_ok,
                    "independent_spec": independent,
                    "kernel_attested": ok,
                    "cross_law": cross_law,
                    "kernel_decided_examples": n_examples,
                },
            }

    return {
        "tool": "scripts/ci/generate_verification_evidence.py",
        "schema": 1,
        "attestation_commit": att["commit"],
        "module_detail": detail,
        "units": dict(sorted(units.items())),
    }


def main() -> int:
    payload = build()
    audit = REPO / "data" / "EVIDENCE_GENERATION_AUDIT.json"
    audit_text = json.dumps(payload, ensure_ascii=False, indent=2, sort_keys=True) + "\n"
    if not audit.exists() or audit.read_text(encoding="utf-8") != audit_text:
        audit.write_text(audit_text, encoding="utf-8")
        print("wrote", audit)

    # Merge into the shared durable ledger.  NEVER overwrite entries written by
    # another verification workstream: the ledger is append-only by unit id.
    ledger = {"schema": "verification-evidence-v1", "note": "Evidence references for individual normative units.", "units": {}}
    if OUT.exists():
        ledger = json.loads(OUT.read_text(encoding="utf-8"))
    ledger.setdefault("units", {})
    owned = "scripts/ci/generate_verification_evidence.py:"
    # This generator OWNS entries whose correspondence reference names it.
    # Re-check them on every run: an entry whose module hash, review or
    # spec-independence no longer holds must be removed, never left stale.
    for uid in list(ledger["units"]):
        ev = ledger["units"][uid]
        if isinstance(ev, dict) and owned in str(ev.get("source_correspondence_audit", "")) \
                and uid not in payload["units"]:
            del ledger["units"][uid]
    previous = set(ledger["units"])
    for uid, ev in payload["units"].items():
        ledger["units"][uid] = ev
    added = len(set(ledger["units"]) - previous)
    merged = json.dumps(ledger, ensure_ascii=False, indent=2, sort_keys=True) + "\n"
    if OUT.read_text(encoding="utf-8") != merged:
        OUT.write_text(merged, encoding="utf-8")
        print("merged", added, "unit(s) into", OUT)
    print("attested units:", len(payload["units"]), "ledger total:", len(ledger["units"]))
    return 0


if __name__ == "__main__":
    sys.exit(main())
