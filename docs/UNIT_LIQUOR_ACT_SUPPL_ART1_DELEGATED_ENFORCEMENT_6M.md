# 酒税の保全及び酒類業組合等に関する法律 附則1条1項

- Normative unit: `NORM|057c601cfdf33257bae52e2d98073671a7f6162d8e56c64fe34a1626029fc7c9`
- Current enforced revision: `328AC0000000007_20250601_504AC0000000068`
- Exact source path: `LawBody[35]/SupplProvision/SupplProvision[1]/Article:1/Article#1/Paragraph#1/ParagraphSentence/Sentence#1`
- Raw snapshot SHA-256: `0ef7ec85253d46a1c0fb505342fbf16e0b5a10b18fa0911766211b4ad1695699`
- Pinned sentence: 「この法律は、公布の日から起算して六月を超えない範囲内において政令で定める日（以下「施行日」という。）から施行する。」

## Formal scope

The implementation checks that the commencement day is designated by Cabinet Order and that a caller-supplied elapsed-month count is at most six, inclusive. The exact appointed date and the conversion from two calendar dates to elapsed calendar months remain caller-established. This module does not claim which date the Cabinet Order selected.

The independent specification uses its own definition and a conjunction proposition. Kernel examples cover elapsed months 0, 1, 5, 6, and 7, plus the missing-delegation case. Human legal review remains pending (`LEGAL_REVIEW_PENDING`).
