# Unit review — 相続税法 art.52(6) DELEGATION

Normative unit id: `NORM|ffe3633e23802cfb75bee10c0c2b9f68bdd090dcc8b7631e7a0537a210dd09c4`

Law: 325AC0000000073 (相続税法), Act. SHA-256 c01bb9be…5043a7.

Verbatim source text (injected from the queue, not hand-typed): 「前各項に定めるもののほか、延納の許可、却下、取下げ又は取消しに係る利子税の額の計算について必要な事項は、政令で定める。」

Exact source position: `LawBody[3]/MainProvision/MainProvision[6]/Article:52/Article#52/Paragraph#6/ParagraphSentence/Sentence#1`.

Norm kind: **DELEGATION** — matters necessary for calculating extension-related interest tax prescribed by cabinet order. Computable slice: the cabinet-order designation gate. CJK is byte-verbatim from the pinned source; English prose is descriptive.

## Source correspondence (independent of Lean)
| field | value |
|---|---|
| H | A matter is in scope only if prescribed by cabinet order. |
| T | `scripts/ci/transcription_audit.py` whole-law check for InheritanceTaxArt52ExtensionInterestDelegation.lean. |
| D | PASS — whole-law transcription audit (all checks green; see `scripts/ci/transcription_audit.py`). |
| C | Only the designation gate is modeled. Cabinet-order content and legal correctness are out of scope. |
| U | Human legal review remains `LEGAL_REVIEW_PENDING`. |

## Model and proof scope
- Implementation: `JapanTaxLaw/InheritanceTaxArt52ExtensionInterestDelegation.lean` — `inScope` Bool gate, two boundary theorems.
- Independent spec: `SpecInScope` Prop equality, representationally distinct; all three theorems axiom-free.
- Build: full lake build success; no `sorryAx`/`Classical.choice`.

## Not modelled
extension-interest calculation necessary matters content, legal correctness — all NOT MODELLED.

## Dependencies (honest)
The queue records no dependencies for this unit; no cross-law constant introduced.

## Adversarial review
Independent findings recorded in `docs/ADVERSARIAL_InheritanceTaxArt52ExtensionInterestDelegation.md`.
