# FULL-COVERAGE adversarial review — 期間内（〜以内）(477 units)

Auditor: independent general subagent (session ses_dd600eca6ffes64DCEGw47uc7N).
Read-only, non-sampled audit of all 477 units in `dead_units.json`.
Script: `fullcov_deadline_source_fidelity.py`. Not legal advice; not a
completeness claim.

## Verdict: FAIL for 9/477; PASS for the remaining 468

SHA pin chain (INVENTORY + task + on-disk), 「以内」 verbatim, parsed-text
contiguity, no 読替え marker in fragment, and the Lean family (`within`,
`overdue`, `specWithin`, `within_agrees`, `within_complement`,
`deadline_boundary`, zero forbidden proof tokens) passed 477/477. Direction
passed 468/477.

The 9 flagged units are not substantive bounded-period rules:
- 3 `READ_SUBSTITUTION`: the 「N年以内」 period is quoted inside a 読替え
  replacement clause; the collector screened only the fragment, so these
  escaped the fragment-level filter.
- 6 `DEFINITION_OF_TERM`: 以内 appears only inside a defined-term label such as
  「前三年以内の譲渡」という or 「一年以内事業年度等」という, with no substantive
  deadline.

They are BLOCKED with `ADVERSARIAL_DEADLINE_FLAG`; the 468 genuine bounded
periods with an action or condition are promoted.

## H/T/D/C/U
- H = 「N年/月/日以内に…」 is the predicate `elapsed ≤ N`; missing the deadline
  is its complement `N < elapsed`.
- T = full-coverage SHA, verbatim token, contiguity, direction classification
  from fragment plus pinned full provision (including 読替え context), Lean
  spec-independence scan.
- D = PASS 468/477; 9 flagged as read-substitution or defined-term labels.
- C = period computation and the limit are caller-established; no legal review.
- U = none for accepted units within the pinned clause.
