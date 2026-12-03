# Unit review — 地方税法 art.72の49の12(16) DELEGATION

Normative unit id: `NORM|a14924ee5bcab876da76d67ebe858fae269f4c50816c3799260e3014f57e53c3`

Law: 325AC0000000226 (地方税法), Act. SHA-256 3dd29e00…e68d53.

Verbatim source text (injected from the queue, not hand-typed): 「前各項に定めるもののほか、個人の事業の所得の算定について必要な事項は、政令で定める。」

Exact source position: `LawBody[2]/MainProvision/MainProvision[1]/Article:72_49_12/Article#72_49_12/Paragraph#16/ParagraphSentence/Sentence#1`.

Norm kind: **DELEGATION** — matters necessary for calculating individual business income are prescribed by cabinet order. Computable slice: the cabinet-order designation gate. CJK is byte-verbatim from the pinned source; English prose is descriptive.

## Source correspondence (independent of Lean)
| field | value |
|---|---|
| H | A matter is in scope only if prescribed by cabinet order. |
| T | `scripts/ci/transcription_audit.py` whole-law check for LocalTaxArt72_49_12IndividualBusinessIncomeDelegation.lean. |
| D | PASS — whole-law transcription audit (all checks green; see `scripts/ci/transcription_audit.py`). |
| C | Only the designation gate is modeled. Cabinet-order content and legal correctness are out of scope. |
| U | Human legal review remains `LEGAL_REVIEW_PENDING`. |

## Model and proof scope
- Implementation: `JapanTaxLaw/LocalTaxArt72_49_12IndividualBusinessIncomeDelegation.lean` — `inScope` Bool gate, two boundary theorems.
- Independent spec: `SpecInScope` Prop equality, representationally distinct; all three theorems axiom-free.
- Build: full lake build success; no `sorryAx`/`Classical.choice`.

## Not modelled
individual business income calculation necessary matters content, legal correctness — all NOT MODELLED.

## Dependencies (honest)
The queue records no dependencies for this unit; no cross-law constant introduced.

## Adversarial review
Independent findings recorded in `docs/ADVERSARIAL_LocalTaxArt72_49_12IndividualBusinessIncomeDelegation.md`.
