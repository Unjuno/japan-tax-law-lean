#!/usr/bin/env python3
"""Deterministic, exact near-duplicate scan with cheap upper-bound pruning.

Sponsor Directive §4 requires near-duplicate rejection of candidate needles.
Delegated batches previously reimplemented an O(N*M) ``difflib`` sweep in
per-batch scripts, sometimes stalling for tens of minutes. This module gives
them one shared implementation with identical results to a naive full sweep:

* ``real_quick_ratio`` and ``quick_ratio`` are documented upper bounds on
  ``ratio``. A candidate whose bound is below the best score so far can be
  skipped without changing the maximum, so pruning is *sound*, not an
  approximation.
* The 0.85 threshold is never weakened and no candidate is silently dropped:
  ``threshold`` is applied by the caller after the exact maximum is returned.

Usage::

    score, closest = near_duplicate.max_ratio(needle, modelled_needles)
    if score >= 0.85:
        reject(...)
"""
from __future__ import annotations

import difflib
from collections.abc import Iterable


def max_ratio(needle: str, candidates: Iterable[str]) -> tuple[float, str]:
    """Exact maximum ``difflib.SequenceMatcher.ratio`` against candidates.

    Returns ``(0.0, "")`` for an empty candidate set. Ties keep the first
    candidate encountered, matching a straightforward ``max`` sweep.
    """
    best = 0.0
    closest = ""
    for candidate in candidates:
        if not candidate:
            continue
        matcher = difflib.SequenceMatcher(None, needle, candidate, autojunk=False)
        if matcher.real_quick_ratio() < best or matcher.quick_ratio() < best:
            continue
        score = matcher.ratio()
        if score > best:
            best, closest = score, candidate
    return best, closest


def max_ratios(needles: Iterable[str], candidates: Iterable[str]) -> dict[str, tuple[float, str]]:
    """Map each needle to its exact ``(score, closest)`` against candidates."""
    pool = list(candidates)
    return {needle: max_ratio(needle, pool) for needle in needles}
