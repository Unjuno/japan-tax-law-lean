# Normative unit: 関税定率法 art.9(9) (調査終了後の還付例外)

Status record with measured values. No legal-correctness claim.

- normative_id: `NORM|9c2dfc103753fd8caa5266f31762022270587e30b043841dd96199cbad73ef21`
- law/revision: `143AC0000000054` / `143AC0000000054_20260601_508AC0000000005`
- enforcement: 2026-06-01
- source path: `LawBody[1]/MainProvision/MainProvision[19]/Article:9/Article#9/Paragraph#9/ParagraphSentence/Sentence#1`
- verbatim unit: 「政府は、第六項の調査が終了したときは、第一項の規定による措置をとる場合を除き、前項の規定により課された関税を速やかに還付しなければならない。」 (EXCEPTION)
- dependencies: none; unhandled_conditions: none; coverage: exact / COVERED (4135 chars)

## Independent original-text audit (H/T/D/C/U)

- **H**: H1 refund is required when the paragraph-6 investigation has ended,
  except when a paragraph-1 measure was taken.
- **T**: recursive walk of the pinned JSON `Sentence` node; the verbatim
  sentence occurs exactly once in `Article:9`; independent extraction of
  「第六項」 → 6 and 「第一項」 → 1; `clause_correspondence` accepts `{6}`.
- **D**: D1 PASS (impl paragraphs 6/1 match spec literals); D2 PASS at
  paragraphs 5/6/7 and all four (investigation, measure) flag combinations,
  all kernel-decided.
- **C**: C1 「場合を除き」 is a genuine exception: a paragraph-1 measure
  suppresses the refund duty even when the investigation ended. Alternative
  readings that ignore the exception were rejected.
- **U**: U1 the investigation procedure, the measures, the refund amount and
  other paragraphs are outside this unit and remain NOT MODELLED. Human legal
  review is pending (`LEGAL_REVIEW_PENDING`).

CONFIRMED 0 / BY-DESIGN 1 / UNRESOLVED 1. Zero confirmed findings is not
evidence of absence of defects. Mechanical independent re-extraction, not
human legal review.
