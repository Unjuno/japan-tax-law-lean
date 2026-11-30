# Normative unit: 関税定率法 附則 art.1 (平成元年四月一日施行)

Status record with measured values. No legal-correctness claim.

- normative_id: `NORM|c1eba0f628630c68c7f8946b94e9d3f7072b2686ad40ae64ab46e7bd1da7af6c`
- law/revision: `143AC0000000054` / `143AC0000000054_20260601_508AC0000000005`
- source path: `LawBody[48]/SupplProvision/SupplProvision[1]/Article:1/Article#1/Paragraph#1/ParagraphSentence/Sentence#1`
- verbatim unit: 「この法律は、平成元年四月一日から施行する。」 (REFERENCE, enforcement date)
- dependencies: none; unhandled_conditions: none; coverage: exact / COVERED (30 chars)

## Independent original-text audit (H/T/D/C/U)

- **H**: H1 the enforcement date is 1989-04-01 (Heisei 1 = 1989, April = 4,
  day = 1) and the comparison is inclusive at that date.
- **T**: recursive walk of the pinned JSON `Sentence` node; the verbatim
  sentence occurs exactly once in the supplementary provision; independent
  kanji→Arabic conversion 元 → 1, 四 → 4, 一 → 1; Heisei→Seireki `1988 + 1 = 1989`.
- **D**: D1 PASS (impl `enforcementKey = 19890401`; spec restates month 4 and
  compares components); D2 PASS at 1988-12-31 / 1989-03-31 / 1989-04-01 /
  1989-04-02 / 1990-01-01, all kernel-decided.
- **C**: C1 「から施行する」 is inclusive at 1989-04-01; an exclusive reading
  would move the boundary to 1989-04-02. The verbatim 「から」 was used.
- **U**: U1 other supplementary provisions and the tariff schedule are outside
  this unit and remain NOT MODELLED. Human legal review is pending
  (`LEGAL_REVIEW_PENDING`).

CONFIRMED 0 / BY-DESIGN 1 / UNRESOLVED 1. Zero confirmed findings is not
evidence of absence of defects. Mechanical independent re-extraction, not
human legal review.