# Adversarial review: fixed asset supplementary Article 1 caption

Normative unit: `NORM|14210336e28b1434c0c5addbaca9f0a4d9735342fe10be09011167f8b00cdcfe`.
Source: `328M50000002091_20240425_506M60000008045`, `LawBody[18]/SupplProvision/SupplProvision[1]/Article:1/Article#1/ArticleCaption`, exact text 「（施行期日）」.

**H** — Removing either parenthesis or changing `期日` to `日` must cease classification; Lean kernel examples check both counterexamples.

**T** — Re-extract the exact `ArticleCaption` child from the pinned raw JSON and run the source audit and its unittest; do not infer the caption from the adjacent sentence.

**D** — PASS for exact structural caption identity only; the exact string maps to the sole finite constructor.

**C** — An informal heading paraphrase may look equivalent to a reader, but it is not the source caption and is deliberately rejected.

**U** — This module makes no claim about the separate sentence's commencement date, legal effect, or legal interpretation. Human legal review remains `LEGAL_REVIEW_PENDING`.
