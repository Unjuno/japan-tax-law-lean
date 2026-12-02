# Unit review — 相続税法 art.46(12) DELEGATION

Normative unit id: `NORM|901248df4238b682796d4e2f5a35803e753a34cd1425413b74dde1f384f134bd`

Law: 325AC0000000073 (相続税法), Act. SHA-256 c01bb9be…5043a7.

Verbatim source text (injected from the queue, not hand-typed): 「前各項に定めるもののほか、物納の撤回に関する手続に関し必要な事項は、政令で定める。」

Exact source position: `LawBody[3]/MainProvision/MainProvision[5]/Article:46/Article#46/Paragraph#12/ParagraphSentence/Sentence#1`.

Norm kind: **DELEGATION** — matters necessary concerning withdrawal of goods prescribed by cabinet order. Computable slice: the cabinet-order designation gate. CJK is byte-verbatim from the pinned source; English prose is descriptive.

## Source correspondence (independent of Lean)
| field | value |
|---|---|
| H | A matter is in scope only if prescribed by cabinet order. |
| T | `scripts/ci/transcription_audit.py` whole-law check for InheritanceTaxArt46WithdrawalMattersDelegation.lean. |
| D | PASS — whole-law transcription audit (all checks green; see `scripts/ci/transcription_audit.py`). |
| C | Only the designation gate is modeled. Cabinet-order content and legal correctness are out of scope. |
| U | Human legal review remains `LEGAL_REVIEW_PENDING`. |

## Model and proof scope
- Implementation: `JapanTaxLaw/InheritanceTaxArt46WithdrawalMattersDelegation.lean` — `inScope` Bool gate, two boundary theorems.
- Independent spec: `SpecInScope` Prop equality, representationally distinct; all three theorems axiom-free.
- Build: full lake build success; no `sorryAx`/`Classical.choice`.

## Not modelled
goods-withdrawal necessary matters content, legal correctness — all NOT MODELLED.

## Dependencies (honest)
The queue records no dependencies for this unit; no cross-law constant introduced.

## Adversarial review
Independent findings recorded in `docs/ADVERSARIAL_InheritanceTaxArt46WithdrawalMattersDelegation.md`.
