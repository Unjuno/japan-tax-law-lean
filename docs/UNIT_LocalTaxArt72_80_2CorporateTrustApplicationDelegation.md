# Unit review — 地方税法 art.72の80の2(6) DELEGATION

Normative unit id: `NORM|1cc884a2e4a5e53de610fbe654442bcc0d09039b399d2c3aa5417cb7053c417e`

Law: 325AC0000000226 (地方税法), Act. SHA-256 3dd29e00…e68d53.

Verbatim source text (injected from the queue, not hand-typed): 「前各項に定めるもののほか、法人課税信託等の受託者についてのこの節の規定の適用に関し必要な事項は、政令で定める。」

Exact source position: `LawBody[2]/MainProvision/MainProvision[1]/Article:72_80_2/Article#72_80_2/Paragraph#6/ParagraphSentence/Sentence#1`.

Norm kind: **DELEGATION** — matters necessary for applying this section to trustees of corporate-tax trusts are prescribed by cabinet order. Computable slice: the cabinet-order designation gate. CJK is byte-verbatim from the pinned source; English prose is descriptive.

## Source correspondence (independent of Lean)
| field | value |
|---|---|
| H | A matter is in scope only if prescribed by cabinet order. |
| T | `scripts/ci/transcription_audit.py` whole-law check for LocalTaxArt72_80_2CorporateTrustApplicationDelegation.lean. |
| D | PASS — whole-law transcription audit (all checks green; see `scripts/ci/transcription_audit.py`). |
| C | Only the designation gate is modeled. Cabinet-order content and legal correctness are out of scope. |
| U | Human legal review remains `LEGAL_REVIEW_PENDING`. |

## Model and proof scope
- Implementation: `JapanTaxLaw/LocalTaxArt72_80_2CorporateTrustApplicationDelegation.lean` — `inScope` Bool gate, two boundary theorems.
- Independent spec: `SpecInScope` Prop equality, representationally distinct; all three theorems axiom-free.
- Build: full lake build success; no `sorryAx`/`Classical.choice`.

## Not modelled
corporate-trust application necessary matters content, legal correctness — all NOT MODELLED.

## Dependencies (honest)
The queue records no dependencies for this unit; no cross-law constant introduced.

## Adversarial review
Independent findings recorded in `docs/ADVERSARIAL_LocalTaxArt72_80_2CorporateTrustApplicationDelegation.md`.
