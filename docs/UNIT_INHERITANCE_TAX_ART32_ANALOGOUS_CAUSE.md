# Unit review — 相続税法 第32条(1) 第9号 DELEGATION

Normative unit id: `NORM|883148d90edf3fe071e3dc5012205b766888c9525a0ee25cf72b0cbda54a533b`

Law: 325AC0000000073 (相続税法), Act. SHA-256 c01bb9be…043a7.

Verbatim source text (injected from the queue, not hand-typed): 「イ及びロに類する事由として政令で定める事由」

Exact source position: `LawBody[3]/MainProvision/MainProvision[3]/Article:32/Article#32/Paragraph#1/Item#9/Subitem1#3/Subitem1Sentence/Sentence#1`.

Norm kind: **DELEGATION** — causes analogous to items イ and ロ are those designated by cabinet order. Computable slice: the designation gate. CJK is byte-verbatim from the pinned source; English prose is descriptive.

## Source correspondence (independent of Lean)
| field | value |
|---|---|
| H | A cause is in scope only if designated by cabinet order. |
| T | `scripts/ci/transcription_audit.py` whole-law check for InheritanceTaxArt32AnalogousCauseDelegation.lean. |
| D | PASS — transcription audit 865/865. |
| C | Only the designation gate is modeled. Cabinet-order content, items イ/ロ, legal correctness are out of scope. |
| U | Human legal review remains `LEGAL_REVIEW_PENDING`. |

## Model and proof scope
- Implementation: `JapanTaxLaw/InheritanceTaxArt32AnalogousCauseDelegation.lean` — `inScope` Bool gate, two boundary theorems.
- Independent spec: `SpecInScope` Prop equality, representationally distinct; all three theorems axiom-free.
- Build: full lake build success (2971 jobs); no `sorryAx`/`Classical.choice`.

## Not modelled
Cabinet-order content, items イ/ロ content, legal correctness — all NOT MODELLED.

## Dependencies (honest)
The queue records no dependencies for this unit; no cross-law constant introduced.

## Adversarial review
Independent findings recorded in `docs/ADVERSARIAL_INHERITANCE_TAX_ART32_ANALOGOUS_CAUSE.md`.
