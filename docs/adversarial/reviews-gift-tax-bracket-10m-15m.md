## Independent source review — inheritance gift-tax 10M–15M bracket

### InheritanceGiftTaxRateBracket10M15M.lean

一次資料から独立再抽出した。Raw snapshot
`data/raw/325AC0000000073_20260401_506AC0000000008.law.json` has SHA-256
`c01bb9be910ce849c82e26f1dd5d262ddf5bb55a1bf042512451460f275043a7`.
At Article 21-7 paragraph 1,
`LawBody[3]/MainProvision/MainProvision[1]/Article:21_7/Article#21_7/Paragraph#1/TableStruct/Table/TableRow/TableColumn/Sentence#1`,
the exact text is 「千万円を超え千五百万円以下の金額」.

- **H:** the lower endpoint ¥10,000,000 is exclusive and the upper endpoint ¥15,000,000 is inclusive.
- **T:** independently matched the raw article cell, inventory SHA, source coordinates, and literal boundary examples; the exact-unit audit passes 10/10 checks.
- **D:** 判定 — the quoted table cell specifies `10,000,000 < amount ≤ 15,000,000`.
- **C:** this covers one bracket only; the associated tax rate, adjacent brackets, deductions and complete gift-tax computation remain outside scope.
- **U:** statutory interpretation and legal correctness still require human legal review; status `LEGAL_REVIEW_PENDING`.

H/T/D/C/U are recorded as technical review evidence. This is not a human legal approval.
