# Adversarial review — FixedAssetEvalEnforcementDate

- Normative unit: `NORM|326eed3a35ff272430758de7582b4c110b786b747f128ecd3a425dfaef5a67d9`
- Scope: the exact supplementary-provision sentence that states the commencement date.
- Human legal review: `LEGAL_REVIEW_PENDING`.

## H/T/D/C/U

- **H** — The unit is bound to the current enforced e-Gov revision and its exact source path.
- **T** — The raw snapshot SHA-256 is checked and the nested supplementary provision is resolved to the exact sentence.
- **D** — Shōwa 57 is converted to 1982; the stated commencement date is 1982-04-01.
- **C** — The model covers only the explicit start date. The article caption is a separate queue item, and later amendment effects and transitional rules are not inferred.
- **U** — Validity of input calendar dates is caller-established. This technical review does not establish legal effect outside the pinned sentence.

## Adversarial challenges

1. A year-conversion off-by-one would shift Shōwa 57 away from 1982. The implementation and explicit year example check the conversion.
2. A strict comparison would exclude the effective date itself. The boundary test checks 1982-04-01 as in force, with 1982-03-31 before it.
3. The independent spec must not import the implementation. It now uses a separate namespace and tuple-component ordering; tests compare the two at multiple boundary points.
4. An invalid month/day can make a `YYYYMMDD` key unsuitable as a calendar ordering. Valid-date construction remains caller-established and is documented as outside scope.

No human legal approval is recorded.
