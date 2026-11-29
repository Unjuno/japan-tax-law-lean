#!/usr/bin/env python3
"""Dependency-sufficiency predicate for queue selection.

The early bulk pipelines treated ANY non-empty `dependencies` list as a blocker.
The queue records BOTH insufficient pointers (resolution starting with
'unresolved', sufficient=False) and genuinely resolved cross-law links
(law_id + article + sufficient=True). Skipping the latter is over-conservative
and hides dependency-ready work.

This module defines the single predicate used by dependency-aware pipelines.
It never treats a bare 15-digit id or a theorem-name string as resolution:
resolution must be explicitly marked sufficient by the queue generator.
"""
from __future__ import annotations

from typing import Any


def is_sufficient(dep: Any) -> bool:
    if not isinstance(dep, dict):
        return False
    if dep.get("unresolved") or dep.get("sufficient") is False:
        return False
    if str(dep.get("resolution", "")).startswith("unresolved"):
        return False
    return dep.get("sufficient") is True


def dependencies_satisfied(task: dict) -> bool:
    """True iff every recorded dependency is explicitly sufficient."""
    return all(is_sufficient(d) for d in (task.get("dependencies") or []))


def cross_law_links(task: dict) -> list[dict]:
    """Resolved law_article / enforcement_version links for evidence recording."""
    out = []
    for d in (task.get("dependencies") or []):
        if not is_sufficient(d):
            continue
        out.append({
            "type": d.get("type", ""),
            "law_name": d.get("law_name", ""),
            "law_id": d.get("law_id", ""),
            "article": d.get("article", ""),
            "enforcement_version": d.get("enforcement_version", ""),
            "resolution": d.get("resolution", ""),
        })
    return out
