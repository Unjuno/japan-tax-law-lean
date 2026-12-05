# CustomsFactoryOverlapAreaArt8P3

- Normative unit: `NORM|017e72f31783162efc1467f33b8b220f28029c2e6cf201b12fd03f0fc31fa8f5`
- Law/revision: 税関関係手数料令 (`329CO0000000164`), `329CO0000000164_20250401_507CO0000000141`
- Provision: 第八条第三項第一号イ（subitem 1, sentence 1）
- Raw source SHA-256: `9ded2444572b362dfbadac27e0b9167f771fd6de961817bb0ced10f9110f83e8`
- Raw path: `LawBody[2]/MainProvision/MainProvision[7]/Article:8/Article#8/Paragraph#3/Item#1/Subitem1#1/Subitem1Sentence/Sentence#1`

## H — Claim and scope

For inputs satisfying `overlap ≤ provisional area` and `overlap ≤ tariff area`,
the combined area is `provisional + tariff − overlap`. The model uses abstract
`Nat` area units. This unit does not specify a physical measurement unit.

## T — Derivation and checks

The pinned sentence explicitly says to aggregate the two factory floor areas and
subtract their duplicated region when one is included in the aggregate. The Lean
implementation is the direct expression; its independent specification adds the
non-duplicated tariff area. Kernel-checked examples cover zero, partial, and full
overlap. The generic `source_correspondence.py` gate is amount-only: for this
non-monetary unit it locates the source clause but reports FAIL because it
requires at least one `円` amount. The dedicated transcription audit passed the
exact pinned sentence; the amount-only result is recorded as not applicable to
this unit, not as a passing amount check.

## D — Result

The two arithmetic forms are proved equal under explicit overlap bounds. The
examples are finite checks; they do not establish source facts about measured
areas.

## C — Alternatives considered

Natural-number subtraction outside the valid input domain saturates at zero. To
avoid assigning meaning to invalid geometry, the public record requires both
overlap bounds. No geometric or fee-table rules are inferred.

## U — Limits / review

The bounds are caller-supplied validity assumptions, not a determination of the
physical intersection from factory shapes. Article 8's conditions, authorization
periods, rate table, fee differences, prorating, and other subitems are outside
scope. Human legal review remains pending; this is not a legal conclusion.
