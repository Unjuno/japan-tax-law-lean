# Unit review — 石油石炭税法 art.15(6) DELEGATION

Normative unit id: `NORM|5e1828b817bf67bb86d972f9acab0db3359cbacee12da918d33e119b6084be28`

Law: 353AC0000000025 (石油石炭税法), Act. SHA-256 b72f9fc1…15b625.

Verbatim source text (injected from the queue, not hand-typed): 「前各項に定めるもののほか、これらの規定の適用に関し必要な事項は、政令で定める。」

Exact source position: `LawBody[2]/MainProvision/MainProvision[3]/Article:15/Article#15/Paragraph#6/ParagraphSentence/Sentence#1`.

Norm kind: **DELEGATION** — matters necessary for applying these provisions are prescribed by cabinet order. Computable slice: the cabinet-order designation gate. CJK is byte-verbatim from pinned source; English is descriptive.

## Source correspondence (independent of Lean)
| field | value |
|---|---|
| H | A matter is in scope only if prescribed by cabinet order. |
| T | `scripts/ci/transcription_audit.py` whole-law check for PetroleumCoalTaxArt15ApplicationMattersDelegation.lean. |
| D | PASS — whole-law transcription audit (all checks green; see `scripts/ci/transcription_audit.py`). |
| C | Only the designation gate is modeled. Cabinet-order content and legal correctness are out of scope. |
| U | Human legal review remains `LEGAL_REVIEW_PENDING`. |

## Model and proof scope
- Implementation: `JapanTaxLaw/PetroleumCoalTaxArt15ApplicationMattersDelegation.lean` — `inScope` Bool gate, two boundary theorems.
- Independent spec: `SpecInScope` Prop equality, representationally distinct; all three theorems axiom-free.
- Build: full lake build success; no `sorryAx`/`Classical.choice`.

## Not modelled
provision-application necessary matters content, legal correctness — all NOT MODELLED.

## Dependencies (honest)
The queue records no dependencies for this unit; no cross-law constant introduced.

## Adversarial review
Independent findings recorded in `docs/ADVERSARIAL_PetroleumCoalTaxArt15ApplicationMattersDelegation.md`.
