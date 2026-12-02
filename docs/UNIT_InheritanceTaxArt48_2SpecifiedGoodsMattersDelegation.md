# Unit review — 相続税法 art.48の2(7) DELEGATION

Normative unit id: `NORM|c4f87f3069e0b3986f99376c992c3024ff63ce9bba02177b41dd4671b8b17fdc`

Law: 325AC0000000073 (相続税法), Act. SHA-256 c01bb9be…5043a7.

Verbatim source text (injected from the queue, not hand-typed): 「前各項に定めるもののほか、特定物納に関し必要な事項は、政令で定める。」

Exact source position: `LawBody[3]/MainProvision/MainProvision[5]/Article:48_2/Article#48_2/Paragraph#7/ParagraphSentence/Sentence#1`.

Norm kind: **DELEGATION** — matters necessary concerning specified goods prescribed by cabinet order. Computable slice: the cabinet-order designation gate. CJK is byte-verbatim from the pinned source; English prose is descriptive.

## Source correspondence (independent of Lean)
| field | value |
|---|---|
| H | A matter is in scope only if prescribed by cabinet order. |
| T | `scripts/ci/transcription_audit.py` whole-law check for InheritanceTaxArt48_2SpecifiedGoodsMattersDelegation.lean. |
| D | PASS — whole-law transcription audit (all checks green; see `scripts/ci/transcription_audit.py`). |
| C | Only the designation gate is modeled. Cabinet-order content and legal correctness are out of scope. |
| U | Human legal review remains `LEGAL_REVIEW_PENDING`. |

## Model and proof scope
- Implementation: `JapanTaxLaw/InheritanceTaxArt48_2SpecifiedGoodsMattersDelegation.lean` — `inScope` Bool gate, two boundary theorems.
- Independent spec: `SpecInScope` Prop equality, representationally distinct; all three theorems axiom-free.
- Build: full lake build success; no `sorryAx`/`Classical.choice`.

## Not modelled
specified-goods necessary matters content, legal correctness — all NOT MODELLED.

## Dependencies (honest)
The queue records no dependencies for this unit; no cross-law constant introduced.

## Adversarial review
Independent findings recorded in `docs/ADVERSARIAL_InheritanceTaxArt48_2SpecifiedGoodsMattersDelegation.md`.
