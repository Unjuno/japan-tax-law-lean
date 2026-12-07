# Unit review — たばこ税法 art.47(5) DELEGATION

Normative unit id: `NORM|a6e2e678a51d6f0b1012f41e83f1f6cb440f569db34cedf5d6a573d37feb5ae5`

Law: 359AC0000000072 (たばこ税法), Act. SHA-256 6079422d…41e2cd.

Verbatim source text (injected from the queue, not hand-typed): 「前各項に定めるもののほか、これらの規定に規定する製造たばこの本数の換算方法について必要な事項は、政令で定める。」

Exact source position: `LawBody[17]/SupplProvision/SupplProvision[3]/Article:47/Article#47/Paragraph#5/ParagraphSentence/Sentence#1`.

Norm kind: **DELEGATION** — matters necessary for the conversion method for numbers of manufactured tobacco are prescribed by cabinet order. Computable slice: the cabinet-order designation gate. CJK is byte-verbatim from pinned source; English is descriptive.

## Source correspondence (independent of Lean)
| field | value |
|---|---|
| H | A matter is in scope only if prescribed by cabinet order. |
| T | `scripts/ci/transcription_audit.py` whole-law check for TobaccoTaxArt47ConversionMattersDelegation.lean. |
| D | PASS — whole-law transcription audit (all checks green; see `scripts/ci/transcription_audit.py`). |
| C | Only the designation gate is modeled. Cabinet-order content and legal correctness are out of scope. |
| U | Human legal review remains `LEGAL_REVIEW_PENDING`. |

## Model and proof scope
- Implementation: `JapanTaxLaw/TobaccoTaxArt47ConversionMattersDelegation.lean` — `inScope` Bool gate, two boundary theorems.
- Independent spec: `SpecInScope` Prop equality, representationally distinct; all three theorems axiom-free.
- Build: full lake build success; no `sorryAx`/`Classical.choice`.

## Not modelled
manufactured-tobacco count conversion necessary matters content, legal correctness — all NOT MODELLED.

## Dependencies (honest)
The queue records no dependencies for this unit; no cross-law constant introduced.

## Adversarial review
Independent findings recorded in `docs/ADVERSARIAL_TobaccoTaxArt47ConversionMattersDelegation.md`.
