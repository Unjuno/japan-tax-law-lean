# Unit review — 酒税法 art.39(26) DELEGATION

Normative unit id: `NORM|8718b2bc27041c33f79a01974df07f9329b88f2cf668a3651be809214c4d6be1`

Law: 328AC0000000006 (酒税法), Act. SHA-256 01d87149…781e70.

Verbatim source text (injected from the queue, not hand-typed): 「前各項に定めるもののほか、これらの規定の適用に関し必要な事項は、政令で定める。」

Exact source position: `LawBody[62]/SupplProvision/SupplProvision[8]/Article:39/Article#39/Paragraph#26/ParagraphSentence/Sentence#1`.

Norm kind: **DELEGATION** — matters necessary for applying these provisions are prescribed by cabinet order. Computable slice: the cabinet-order designation gate. CJK is byte-verbatim from pinned source; English is descriptive.

## Source correspondence (independent of Lean)
| field | value |
|---|---|
| H | A matter is in scope only if prescribed by cabinet order. |
| T | `scripts/ci/transcription_audit.py` whole-law check for AlcoholTaxArt39ApplicationMattersDelegation.lean. |
| D | PASS — whole-law transcription audit (all checks green; see `scripts/ci/transcription_audit.py`). |
| C | Only the designation gate is modeled. Cabinet-order content and legal correctness are out of scope. |
| U | Human legal review remains `LEGAL_REVIEW_PENDING`. |

## Model and proof scope
- Implementation: `JapanTaxLaw/AlcoholTaxArt39ApplicationMattersDelegation.lean` — `inScope` Bool gate, two boundary theorems.
- Independent spec: `SpecInScope` Prop equality, representationally distinct; all three theorems axiom-free.
- Build: full lake build success; no `sorryAx`/`Classical.choice`.

## Not modelled
provision-application necessary matters content, legal correctness — all NOT MODELLED.

## Dependencies (honest)
The queue records no dependencies for this unit; no cross-law constant introduced.

## Adversarial review
Independent findings recorded in `docs/ADVERSARIAL_AlcoholTaxArt39ApplicationMattersDelegation.md`.
