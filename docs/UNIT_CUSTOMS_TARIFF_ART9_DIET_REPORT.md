# Normative unit: 関税定率法 art.9(14) (国会報告義務の発動区分)

Status record with measured values. No legal-correctness claim.

- normative_id: `NORM|307b355ac1dde3fe173a21994c772a5fcdcfdd3e95ad49a572ee43dea45eff0d`
- law/revision: `143AC0000000054` / `143AC0000000054_20260601_508AC0000000005`
- enforcement: 2026-06-01
- source path: `LawBody[1]/MainProvision/MainProvision[19]/Article:9/Article#9/Paragraph#14/ParagraphSentence/Sentence#1`
- verbatim unit: 「第一項、第三項又は第四項の規定による措置をとつたときは、内閣は、遅滞なく、その内容を国会に報告しなければならない。」 (REFERENCE)
- dependencies: none; unhandled_conditions: none; coverage: exact / COVERED (4135 chars)

## Independent original-text audit (H/T/D/C/U)

- **H**: H1 the Diet-report duty is triggered only by measures under paragraphs
  1, 3 or 4.
- **T**: recursive walk of the pinned JSON `Sentence` node; the verbatim
  sentence occurs exactly once in `Article:9`; independent extraction of
  「一」「三」「四」 → 1, 3, 4; `clause_correspondence` accepts `{3,4}`.
- **D**: D1 PASS (impl list `[1,3,4]` and spec literals 1/3/4 agree); D2 PASS
  at paragraphs 0/1/2/3/4/5, all kernel-decided.
- **C**: C1 「遅滞なく」 is a promptness requirement, not a fixed numeric
  deadline; no day count is invented. 「第一項、第三項又は第四項」 is a
  disjunction of triggers, not a conjunction.
- **U**: U1 the content of the measures, the report procedure and other
  paragraphs are outside this unit and remain NOT MODELLED. Human legal review
  is pending (`LEGAL_REVIEW_PENDING`).

CONFIRMED 0 / BY-DESIGN 2 / UNRESOLVED 1. Zero confirmed findings is not
evidence of absence of defects. Mechanical independent re-extraction, not
human legal review.
