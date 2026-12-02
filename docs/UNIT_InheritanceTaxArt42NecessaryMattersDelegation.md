# Unit review — 相続税法 art.42(33) DELEGATION

Normative unit id: `NORM|a99f2c8d38b8b341c18a1d33686b6e1a04c1988b50ec61c439f910a9a47cdaf9`

Law: 325AC0000000073 (相続税法), Act. SHA-256 c01bb9be…043a7.

Verbatim source text (injected from the queue, not hand-typed): 「前各項に定めるもののほか、物納に関する手続その他物納に関し必要な事項は、政令で定める。」

Exact source position: `LawBody[3]/MainProvision/MainProvision[5]/Article:42/Article#42/Paragraph#33/ParagraphSentence/Sentence#1`.

Norm kind: **DELEGATION** — matters necessary concerning goods prescribed by cabinet order. Computable slice: the cabinet-order designation gate. CJK is byte-verbatim from the pinned source; English prose is descriptive.

## Source correspondence (independent of Lean)
| field | value |
|---|---|
| H | A matter is in scope only if prescribed by cabinet order. |
| T | `scripts/ci/transcription_audit.py` whole-law check for InheritanceTaxArt42NecessaryMattersDelegation.lean. |
| D | PASS — transcription audit 871/871. |
| C | Only the designation gate is modeled. Cabinet-order content and legal correctness are out of scope. |
| U | Human legal review remains `LEGAL_REVIEW_PENDING`. |

## Model and proof scope
- Implementation: `JapanTaxLaw/InheritanceTaxArt42NecessaryMattersDelegation.lean` — `inScope` Bool gate, two boundary theorems.
- Independent spec: `SpecInScope` Prop equality, representationally distinct; all three theorems axiom-free.
- Build: full lake build success; no `sorryAx`/`Classical.choice`.

## Not modelled
goods-related necessary matters content, legal correctness — all NOT MODELLED.

## Dependencies (honest)
The queue records no dependencies for this unit; no cross-law constant introduced.

## Adversarial review
Independent findings recorded in `docs/ADVERSARIAL_INHERITANCETAXART42NECESSARYMATTERSDELEGATION.md`.
