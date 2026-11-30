# Normative unit: 相続税法 art.1の3(1)(2) (非日本国籍・例外)

Status record with measured values. No legal-correctness claim.

- normative_id: `NORM|875db4b3ee244ec39c6d1c082f2b31e0dd89d754e909fbb6bc89cdb596f5e2ca`
- law/revision: `325AC0000000073` / `325AC0000000073_20260401_506AC0000000008`
- enforcement: 2026-04-01
- source path: `LawBody[3]/MainProvision/MainProvision[0]/Article:1_3/Article#1_3/Paragraph#1/Item#2/Subitem1#2/Subitem1Sentence/Sentence#1`
- verbatim unit: 「日本国籍を有しない個人（当該相続又は遺贈に係る被相続人が外国人被相続人又は非居住被相続人である場合を除く。）」 (EXCEPTION)
- dependencies: none; unhandled_conditions: none; coverage: exact / COVERED (2201 chars)

## Independent original-text audit (H/T/D/C/U)

- **H**: H1 the exception targets persons without Japanese nationality, but
  excludes cases where the decedent is a foreign or non-resident decedent.
- **T**: recursive walk of the pinned JSON `Subitem1Sentence` node; the verbatim
  unit occurs exactly once in `Article:1の3`; pinned needle is scoped and the
  clause-level needle anchor is used (no statutory numeral in this clause).
- **D**: D1 PASS (impl and spec agree on all four flag combinations); D2 PASS
  at (nationality, decedentForeign) = (T,T), (T,F), (F,T), (F,F), all
  kernel-decided.
- **C**: C1 「場合を除く」 is a genuine exception: a foreign/non-resident
  decedent removes the case from this subitem even for a non-national.
- **U**: U1 the definition of the person, other subitems, tax consequences and
  other paragraphs are outside this unit and remain NOT MODELLED. Human legal
  review is pending (`LEGAL_REVIEW_PENDING`).

CONFIRMED 0 / BY-DESIGN 1 / UNRESOLVED 1. Zero confirmed findings is not
evidence of absence of defects. Mechanical independent re-extraction, not
human legal review.
