# Unit review — 石油石炭税法 art.10の2(6) DELEGATION

Normative unit id: `NORM|3fbceb7f17a0a84ee4f7266d32d523b8b573e0a6e94b732eb188db2ef8efe130`

Law: 353AC0000000025 (石油石炭税法), Act. SHA-256 b72f9fc1…15b625.

Verbatim source text (injected from the queue, not hand-typed): 「前各項に定めるもののほか、第一項又は第二項の規定の適用に関し必要な事項は、政令で定める。」

Exact source position: `LawBody[2]/MainProvision/MainProvision[2]/Article:10_2/Article#10_2/Paragraph#6/ParagraphSentence/Sentence#1`.

Norm kind: **DELEGATION** — matters necessary for applying paragraphs 1-2 are prescribed by cabinet order. Computable slice: the cabinet-order designation gate. CJK is byte-verbatim from pinned source; English is descriptive.

## Source correspondence (independent of Lean)
| field | value |
|---|---|
| H | A matter is in scope only if prescribed by cabinet order. |
| T | `scripts/ci/transcription_audit.py` whole-law check for PetroleumCoalTaxArt10_2ApplicationMattersDelegation.lean. |
| D | PASS — whole-law transcription audit (all checks green; see `scripts/ci/transcription_audit.py`). |
| C | Only the designation gate is modeled. Cabinet-order content and legal correctness are out of scope. |
| U | Human legal review remains `LEGAL_REVIEW_PENDING`. |

## Model and proof scope
- Implementation: `JapanTaxLaw/PetroleumCoalTaxArt10_2ApplicationMattersDelegation.lean` — `inScope` Bool gate, two boundary theorems.
- Independent spec: `SpecInScope` Prop equality, representationally distinct; all three theorems axiom-free.
- Build: full lake build success; no `sorryAx`/`Classical.choice`.

## Not modelled
paragraph 1-2 application necessary matters content, legal correctness — all NOT MODELLED.

## Dependencies (honest)
The queue records no dependencies for this unit; no cross-law constant introduced.

## Adversarial review
Independent findings recorded in `docs/ADVERSARIAL_PetroleumCoalTaxArt10_2ApplicationMattersDelegation.md`.
