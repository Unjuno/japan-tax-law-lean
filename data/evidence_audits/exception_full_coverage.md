# FULL-COVERAGE adversarial review — ただし書 exceptions (5,020 units)

Auditor: independent general subagent (session ses_dd7d13027ffe4foM2Gnv4DaChO).
Read-only, non-sampled audit of all 5,020 units in `exception_units.json`.
Script: `fullcov_exception_source_fidelity.py`. Not legal advice; not a
completeness claim.

## Verdict: FAIL for 1,160/5,020; PASS for the remaining 3,860

| Check | Result |
|---|---|
| SHA pin (unit = task = on-disk = INVENTORY), unique IDs | 5,020/5,020 |
| 「ただし」/「但し」 verbatim in fragment and full text | 5,020/5,020 |
| Fragment contiguous via `make_full_text_reader(task)` | 5,020/5,020 |
| No 読替え marker inside fragment | 5,020/5,020 |
| Lean family intact; zero forbidden tokens; independent complement spec | PASS |
| **Exception direction** | **3,860/5,020** |

Direction categories: EXCEPTION 3,860; CROSS_REFERENCE_NOUN 1,141;
DEFINITION_SCOPE_NOTE 19. Full 1,160-ID list:
`D:\CodexData\Temp\opencode\goal208\exception_flagged_ids.txt`.

The 1,141 CROSS_REFERENCE_NOUN units begin 「ただし書／但書」 as a *noun*
("proviso clause") inside cross-references such as 「第X条ただし書の規定を
準用する」, with no exception effect. The 19 DEFINITION_SCOPE_NOTE units are
HS/tariff scope-definition notes. All were excluded.

## H/T/D/C/U
- H = 「ただし、…」 creates an exception to a general rule.
- T = full-coverage SHA, verbatim phrase, parsed-text contiguity, fragment
  markers, direction classification from fragment plus full provision, Lean scan.
- D = PASS for 3,860 units; 1,160 flagged as non-exception contexts.
- C = flagged units are noun phrases or scope notes, not exceptions. The
  condition's factual determination and both rules are caller-established; no
  legal review.
- U = none for accepted units within the pinned clause.

Flagged units are BLOCKED with `ADVERSARIAL_EXCEPTION_FLAG` and receive no
adversarial axis. The 3,860 accepted units receive `ADVERSARIAL_REVIEW` and
`FULLY_VERIFIED` by reuse of the kernel-proved `ExceptionOverride` model.
