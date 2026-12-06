# Unit review — Article 3, Paragraph 3 (import documents)

Normative unit: `NORM|11e022c2618e1d4b13096ce2868694db3056fd99b0dfdfda59ba45f9a561d9d0`

Source: law `429CO0000000324`, revision
`429CO0000000324_20180331_430CO0000000121`, current-enforced snapshot
`data/raw/429CO0000000324_20180331_430CO0000000121.law.json`, SHA-256
`6c7bc7c349795ae73875b2f6b5cdf1eff0f9aba8aaa9aa650d8b2a63c7dcd3db`.
The exact source path and unique sentence are recorded in
`data/TRANSCRIPTION_PINS/SteelJointImportDocumentDuty.json`.

## H/T/D/C/U review (author review; not independent)

- **H — Hypothesis:** a person intending to import the foreign goods described
  in Article 3(3) must submit the producer's production evidence and other
  documents necessary to apply the tariff to the customs chief.
- **T — Test:** the pinned source SHA-256 matches the inventory; the paragraph
  sentence is reproduced verbatim and its exact source path is fixed in the
  transcription pin. The targeted Lean modules typecheck against the local
  Lean 4.35.0 toolchain.
- **D — Determination:** the model returns compliant only when the trigger is
  absent or the producer evidence and all caller-identified necessary tariff
  documents are submitted to the named recipient.
- **C — Counterexamples:** when the filing trigger applies, omitting producer
  evidence or an identified necessary tariff document makes the modeled duty
  unsatisfied; without the trigger, this clause alone creates no filing duty.
- **U — Uncertainty:** the precise goods-description test, document
  authenticity, and which additional records are needed are caller-established
  inputs. This review is by the implementation author and is not an independent
  legal determination.

## Scope and status

This is one paragraph-sentence unit, not the entire decree or tariff regime.
No goods classification, tariff rate, or legal effect outside this filing
duty is modeled. Independent challenge and human legal review remain pending.
