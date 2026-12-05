# Unit review — 揮発油税法 art.14の2(6) DELEGATION

Normative unit id: `NORM|0e632ffa3264f370461651a946b170d4b5671e28d0ea18f20b50688520d7d916`

Law: 332AC0000000055 (揮発油税法), Act. SHA-256 e5e7d428…01de9a.

Verbatim source text (injected from the queue, not hand-typed): 「前各項に定めるもののほか、第一項又は第二項の規定の適用に関し必要な事項は、政令で定める。」

Exact source position: `LawBody[3]/MainProvision/MainProvision[3]/Article:14_2/Article#14_2/Paragraph#6/ParagraphSentence/Sentence#1`.

Norm kind: **DELEGATION** — matters necessary for applying paragraphs 1-2 are prescribed by cabinet order. Computable slice: the cabinet-order designation gate. CJK is byte-verbatim from pinned source; English is descriptive.

## Source correspondence (independent of Lean)
| field | value |
|---|---|
| H | A matter is in scope only if prescribed by cabinet order. |
| T | `scripts/ci/transcription_audit.py` whole-law check for GasolineTaxArt14_2ApplicationMattersDelegation.lean. |
| D | PASS — whole-law transcription audit (all checks green; see `scripts/ci/transcription_audit.py`). |
| C | Only the designation gate is modeled. Cabinet-order content and legal correctness are out of scope. |
| U | Human legal review remains `LEGAL_REVIEW_PENDING`. |

## Model and proof scope
- Implementation: `JapanTaxLaw/GasolineTaxArt14_2ApplicationMattersDelegation.lean` — `inScope` Bool gate, two boundary theorems.
- Independent spec: `SpecInScope` Prop equality, representationally distinct; all three theorems axiom-free.
- Build: full lake build success; no `sorryAx`/`Classical.choice`.

## Not modelled
paragraph 1-2 application necessary matters content, legal correctness — all NOT MODELLED.

## Dependencies (honest)
The queue records no dependencies for this unit; no cross-law constant introduced.

## Adversarial review
Independent findings recorded in `docs/ADVERSARIAL_GasolineTaxArt14_2ApplicationMattersDelegation.md`.
