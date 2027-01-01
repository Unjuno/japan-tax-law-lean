# Unit review — 関税定率法 第一条第一項（目的）REFERENCE

Normative unit id: `NORM|434331d3b8b6d97e7b0c124830e8e4933e64ef118e5b641db55eee3c0b9d68d1`

Pinned law: 関税定率法, law id `143AC0000000054`, revision
`143AC0000000054_20260601_508AC0000000005`; raw snapshot SHA-256
`924a01d3014fd93ea50c6588d5a7ed414becef2ca806918081a18a6ef986ae9c`.

Exact source position: `LawBody[1]/MainProvision/MainProvision[0]/Article:1/Article#1/Paragraph#1/ParagraphSentence/Sentence#1`.
Verbatim sentence: 「この法律は、関税の税率、関税を課する場合における課税標準及び関税の減免その他関税制度について定めるものとする。」

## Scope

The Lean type stores four textual subject anchors: tariff rates, the tax base
when customs duty is imposed, duty relief or reduction, and the open-ended
「その他関税制度」 anchor. The constructors are labels for the words named in
the sentence. They do not define customs-law coverage, assert that these are
the only subjects in the Act, or establish how any tax is calculated. The
meaning and legal reach of 「その他」 remain outside the model.

## H/T/D/C/U review

- **H** — the sentence names four textual anchors in the pinned order.
- **T** — exact sentence, path, law revision and raw hash are checked by
  `scripts/ci/source_audit_customs_tariff_art1_subject_matter.py`; the unique
  Article 1 sentence needle is also registered in `scripts/ci/transcription_audit.py`.
- **D** — PASS when both audits pass and the Lean implementation/spec/tests
  compile.
- **C** — 「その他関税制度」 is open-ended. The finite anchor type is a
  vocabulary inventory, not an exhaustive classification of the Act.
- **U** — transcription and kernel correspondence do not establish legal
  correctness. Human legal review remains `LEGAL_REVIEW_PENDING`.

Implementation and independent spec: `JapanTaxLaw/CustomsTariffArt1SubjectMatter.lean`
and `JapanTaxLaw/CustomsTariffArt1SubjectMatterSpec.lean`. The Boolean
classifier is compared with a propositional disjunction. Tests cover all four
anchors and the universal bridge. No rate, tax-base formula, relief condition,
or exhaustive scope claim is included.
