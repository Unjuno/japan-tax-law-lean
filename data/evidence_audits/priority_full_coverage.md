# FULL-COVERAGE adversarial review — priority-ordered sequential application (45 units)

Auditor: independent general subagent (session ses_dd6f42bb1ffelFA4khHrNMbcOu).
Read-only, non-sampled audit of all 45 units in `priority_final.json`.
Script: `adversarial_priority_source_fidelity.py`. Not legal advice; not a
completeness claim.

## Verdict: FAIL for 4/45; PASS for the remaining 41

SHA pins, unique IDs, verbatim まず/順次 cue in fragment and normalized full
text, parsed-text contiguity, no 読替え marker inside fragment, and the Lean
family (`exhaust`, independent `specExhaust`, `exhaust_agrees`,
`exhaust_sum_le`, zero forbidden tokens) passed 45/45. The まず adverb check
passed 45/45 (0 なまず false positives after collector filtering).

Direction passed 41/45. The four flagged units are inside 読替え contexts
(地方税法施行令附則第3条/第7条): the ordered rule is quoted substitution text,
not a standalone enactment. They are BLOCKED with `ADVERSARIAL_PRIORITY_FLAG`
and receive no adversarial axis. The other 41 are promoted.

## H/T/D/C/U
- H = 「まず…次に…」/「順次」 enacts ordered allocation of a limited budget.
- T = full-coverage SHA, verbatim cue, contiguity, direction classification
  from fragment plus pinned full provision, 読替え context check, Lean scan.
- D = PASS 41/45; 4 flagged as quoted substitution text.
- C = budget and ordered claim list are caller-established; no legal review.
- U = none for accepted units within the pinned clause.
