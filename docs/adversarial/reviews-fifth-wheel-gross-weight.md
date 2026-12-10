# FifthWheelGrossWeight — 自動車重量税法施行令 art.5(1)

Target normative unit: `NORM|e793442266061792ae29f7d03fc7f6faf2411db2a225e54af596fd94ca5d2c95`.
Law `346CO0000000275`, revision `346CO0000000275_20230101_504CO0000000195`,
raw SHA-256 `6524c51f4b415cae58173ba03786579f38754245b8abcaa38c754c7b395e1c26`.
Exact unit path:
`LawBody[2]/MainProvision/MainProvision[4]/Article:5/Article#5/Paragraph#1/ParagraphSentence/Sentence#1`.

## H — falsifiable hypothesis

After the legal conditions for the towing vehicle have been established, the
modeled gross-weight arithmetic is `(recorded gross weight − fifth-wheel load)
+ towing weight`, with natural-number subtraction.

## T — checks

- `python scripts/ci/source_audit_fifth_wheel_gross_weight.py` checks the current
  revision, raw digest, queue unit path and fragment, and full Article 5(1)
  sentence against the pinned raw e-Gov snapshot.
- Its unittest and the Lean module tests check the independent piecewise spec
  and boundary examples.
- Whole-project CI remains required; a local module build alone is not an
  adoption or legal review.

## D — verdict

Scoped arithmetic correspondence only. **NOT FULLY_VERIFIED**. Human
`LEGAL_REVIEW_PENDING`.

## C — competing interpretations

- The formula does not decide whether a vehicle qualifies as the described
  towing vehicle or whether the fifth-wheel load equals its maximum payload.
- The statute sets the towed vehicle's weight to zero under the stated
  conditions; this model does not prove that separate rule.
- This is the Automobile Weight Tax Act Enforcement Order, not a registration
  license tax rule. The previous module heading was mislabeled and has been
  corrected.

## U — unresolved limits

Vehicle classification, the recorded towing weight's legal derivation,
the condition `第五輪荷重 = 最大積載量`, the `被牽引自動車` zero-weight rule,
other Article 5 rules, downstream tax assessment, and human legal review remain
outside this arithmetic slice.
