# Normative unit: 関税定率法 art.7(3)(2) (九十日前から指定前日までの期間)

Status record with measured values. No legal-correctness claim.

- normative_id: `NORM|f5ccfdb5354c661246311b42bd0f9bcf37f687394e4581b092827b8edb93460f`
- law/revision: `143AC0000000054` / `143AC0000000054_20260601_508AC0000000005`
- enforcement: 2026-06-01
- source path: `LawBody[1]/MainProvision/MainProvision[16]/Article:7/Article#7/Paragraph#3/Item#2/ItemSentence/Column#2/Sentence#1`
- verbatim unit: 「暫定措置がとられた日の九十日前の日と当該約束の違反があつた日とのいずれか遅い日以後第一項の規定による指定がされた日の前日までの期間」 (REFERENCE)
- dependencies: none; unhandled_conditions: none; coverage: exact / COVERED (5989 chars)

## Independent original-text audit (H/T/D/C/U)

- **H**: H1 the period starts at the later of (provisional day − 90 days) and
  the violation day; it ends before the designation day (exclusive upper).
- **T**: recursive walk of the pinned JSON `Sentence` node; the verbatim
  sentence occurs exactly once in `Article:7`; independent extraction of
  「九十」 → 90; `clause_correspondence` accepts `{90}` and rejects `{89}`, `{91}`.
- **D**: D1 PASS (impl `lookbackDays = 90`, spec `specLookback = 90`); D2 PASS
  at starts 9/10, end 99/100 for provisional 100 / violation 50 / designation
  100, plus saturated offsets at 89/90/91 days, all kernel-decided.
- **C**: C1 「いずれか遅い日」 selects the later date; 「指定がされた日の前日まで」
  excludes the designation day. Alternative readings would move the boundaries.
- **U**: U1 the provisional measure, violation determination and other
  paragraphs are outside this unit and remain NOT MODELLED. Human legal review
  is pending (`LEGAL_REVIEW_PENDING`).

CONFIRMED 0 / BY-DESIGN 2 / UNRESOLVED 1. Zero confirmed findings is not
evidence of absence of defects. Mechanical independent re-extraction, not
human legal review.
