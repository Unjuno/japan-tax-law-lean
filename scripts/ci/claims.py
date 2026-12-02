#!/usr/bin/env python3
"""Durable atomic claims for Sponsor Directive §3.

Claim records live in data/CLAIMS.json and are protected by an OS file lock.
A claim binds one normative id / artifact path set to one owner, role, base
SHA, deadline and generation. Acquisition is atomic; expired owners cannot
write after reassignment, and automatic reassignment is refused when existing
artifacts or evidence are found.

Usage:
  python scripts/ci/claims.py acquire NORM_ID --owner AGENT --role FORMALIZE \
      --base-sha HEAD --deadline 2026-12-01T12:00:00Z --artifact JapanTaxLaw/X.lean
  python scripts/ci/claims.py list
  python scripts/ci/claims.py release NORM_ID --owner AGENT
  python scripts/ci/claims.py reap
"""
from __future__ import annotations

import argparse
import contextlib
import datetime as dt
import json
import os
import sys
import tempfile
from pathlib import Path

REPO = Path(__file__).resolve().parents[2]
LEDGER = REPO / "data" / "CLAIMS.json"
LOCK = REPO / "build" / ".CLAIMS.lock"
SCHEMA = 1


def _utc_now() -> str:
    return dt.datetime.now(dt.timezone.utc).replace(microsecond=0).isoformat()


def _parse(value: str) -> dt.datetime:
    d = dt.datetime.fromisoformat(value.replace("Z", "+00:00"))
    if d.tzinfo is None:
        d = d.replace(tzinfo=dt.timezone.utc)
    return d


@contextlib.contextmanager
def _locked():
    """OS-level advisory lock, atomic across agents and platforms."""
    LEDGER.parent.mkdir(parents=True, exist_ok=True)
    LOCK.parent.mkdir(parents=True, exist_ok=True)
    fh = LOCK.open("a+b")
    try:
        if os.name == "nt":
            import msvcrt
            fh.seek(0)
            if fh.read(1) == b"":
                fh.write(b"\0")
                fh.flush()
            fh.seek(0)
            msvcrt.locking(fh.fileno(), msvcrt.LK_LOCK, 1)
        else:
            import fcntl
            fcntl.flock(fh.fileno(), fcntl.LOCK_EX)
        yield
    finally:
        try:
            if os.name == "nt":
                import msvcrt
                fh.seek(0)
                msvcrt.locking(fh.fileno(), msvcrt.LK_UNLCK, 1)
            else:
                import fcntl
                fcntl.flock(fh.fileno(), fcntl.LOCK_UN)
        finally:
            fh.close()


def _load() -> dict:
    if not LEDGER.exists():
        return {"schema": SCHEMA, "generation": 0, "claims": {}}
    data = json.loads(LEDGER.read_text(encoding="utf-8"))
    if data.get("schema") != SCHEMA:
        raise ValueError("unsupported claims schema")
    data.setdefault("generation", 0)
    data.setdefault("claims", {})
    return data


def _save(data: dict) -> None:
    """Atomic replace: readers never observe a partially written ledger."""
    fd, tmp = tempfile.mkstemp(prefix=".claims-", suffix=".json", dir=LEDGER.parent)
    try:
        with os.fdopen(fd, "w", encoding="utf-8", newline="") as f:
            json.dump(data, f, ensure_ascii=False, indent=2, sort_keys=True)
            f.write("\n")
            f.flush()
            os.fsync(f.fileno())
        os.replace(tmp, LEDGER)
    finally:
        if os.path.exists(tmp):
            os.unlink(tmp)


def active_claims(path: Path | None = None) -> dict[str, dict]:
    """Return non-released, non-expired claims (selection view)."""
    path = path or LEDGER
    if not path.exists():
        return {}
    data = json.loads(path.read_text(encoding="utf-8"))
    now = dt.datetime.now(dt.timezone.utc)
    out = {}
    for uid, rec in data.get("claims", {}).items():
        if rec.get("status") != "ACTIVE":
            continue
        if _parse(rec["deadline"]) <= now:
            continue
        out[uid] = rec
    return out


def _artifact_check(rec: dict) -> list[str]:
    found = []
    for rel in rec.get("artifact_paths", []):
        p = REPO / rel
        if p.exists() and p.stat().st_size:
            found.append(rel)
    return found


def acquire(uid: str, owner: str, role: str, base_sha: str, deadline: str,
            artifacts: list[str]) -> dict:
    with _locked():
        data = _load()
        now = _utc_now()
        old = data["claims"].get(uid)
        if old and old.get("status") == "ACTIVE":
            if old.get("owner") == owner and _parse(old["deadline"]) > _parse(now):
                return {"ok": False, "reason": "ALREADY_OWNED", "claim": old}
            if _parse(old["deadline"]) > _parse(now):
                return {"ok": False, "reason": "ACTIVE_OTHER_OWNER", "claim": old}
            found = _artifact_check(old)
            if found:
                old["status"] = "STALE_ARTIFACT_PRESENT"
                old["expired_artifacts"] = found
                data["generation"] += 1
                _save(data)
                return {"ok": False, "reason": "STALE_ARTIFACT_PRESENT",
                        "artifacts": found, "claim": old}
        generation = int((old or {}).get("generation", -1)) + 1
        rec = {
            "owner": owner, "role": role, "base_sha": base_sha,
            "deadline": deadline, "generation": generation,
            "artifact_paths": artifacts, "status": "ACTIVE",
            "created_at": now, "previous_owner": (old or {}).get("owner"),
            "previous_generation": (old or {}).get("generation"),
        }
        data["claims"][uid] = rec
        data["generation"] += 1
        _save(data)
        return {"ok": True, "claim": rec}


def release(uid: str, owner: str) -> dict:
    with _locked():
        data = _load()
        rec = data["claims"].get(uid)
        if not rec or rec.get("status") != "ACTIVE":
            return {"ok": False, "reason": "NO_ACTIVE_CLAIM"}
        if rec.get("owner") != owner:
            return {"ok": False, "reason": "NOT_OWNER", "claim": rec}
        rec["status"] = "RELEASED"
        rec["released_at"] = _utc_now()
        rec["generation"] += 1
        data["generation"] += 1
        _save(data)
        return {"ok": True, "claim": rec}


def list_claims() -> dict:
    with _locked():
        return _load()


def check() -> dict:
    """Schema/integrity gate. Expiry is reported, never silently rewritten."""
    with _locked():
        data = _load()
        errors = []
        allowed = {"ACTIVE", "RELEASED", "STALE_ARTIFACT_PRESENT"}
        for uid, rec in data.get("claims", {}).items():
            for key in ("owner", "role", "base_sha", "deadline", "generation",
                        "artifact_paths", "status"):
                if key not in rec:
                    errors.append(f"{uid}: missing {key}")
            if rec.get("status") not in allowed:
                errors.append(f"{uid}: invalid status {rec.get('status')}")
            if not isinstance(rec.get("generation"), int) or rec.get("generation", -1) < 0:
                errors.append(f"{uid}: invalid generation")
        now = _utc_now()
        expired = sum(1 for r in data.get("claims", {}).values()
                      if r.get("status") == "ACTIVE" and _parse(r["deadline"]) <= _parse(now))
        return {"ok": not errors, "errors": errors,
                "claims_total": len(data.get("claims", {})),
                "expired_active": expired, "ledger_generation": data.get("generation", 0)}


def reap() -> dict:
    """Report expired claims; never silently deletes evidence or reassigns."""
    with _locked():
        data = _load()
        now = _utc_now()
        report = []
        for uid, rec in data["claims"].items():
            if rec.get("status") == "ACTIVE" and _parse(rec["deadline"]) <= _parse(now):
                report.append({"normative_id": uid, "owner": rec.get("owner"),
                               "deadline": rec["deadline"],
                               "artifacts_present": _artifact_check(rec),
                               "action": "REVIEW_BEFORE_REASSIGN"})
        return {"expired": report, "expired_count": len(report)}


def main(argv: list[str] | None = None) -> int:
    ap = argparse.ArgumentParser(description=__doc__)
    sub = ap.add_subparsers(dest="cmd", required=True)
    a = sub.add_parser("acquire")
    a.add_argument("normative_id")
    a.add_argument("--owner", required=True)
    a.add_argument("--role", required=True,
                   choices=["FORMALIZE", "PROVE", "CHALLENGE", "VERIFY", "INTEGRATE"])
    a.add_argument("--base-sha", required=True)
    a.add_argument("--deadline", required=True)
    a.add_argument("--artifact", action="append", default=[])
    sub.add_parser("list")
    sub.add_parser("check")
    r = sub.add_parser("release")
    r.add_argument("normative_id")
    r.add_argument("--owner", required=True)
    sub.add_parser("reap")
    args = ap.parse_args(argv)
    if args.cmd == "acquire":
        out = acquire(args.normative_id, args.owner, args.role, args.base_sha,
                      args.deadline, args.artifact)
    elif args.cmd == "release":
        out = release(args.normative_id, args.owner)
    elif args.cmd == "list":
        out = list_claims()
    elif args.cmd == "check":
        out = check()
    else:
        out = reap()
    print(json.dumps(out, ensure_ascii=False, indent=2, sort_keys=True))
    return 0 if out.get("ok", True) else 1


if __name__ == "__main__":
    raise SystemExit(main())
