# Independent adversarial review — FifthWheelGrossWeight

Unit: `NORM|e793442266061792ae29f7d03fc7f6faf2411db2a225e54af596fd94ca5d2c95`

## H/T/D/C/U

- **H — Hash:** Independently hashed the pinned raw JSON for law `346CO0000000275`, revision `346CO0000000275_20230101_504CO0000000195`. SHA-256 `6524c51f4b415cae58173ba03786579f38754245b8abcaa38c754c7b395e1c26` agrees with INVENTORY and the transcription pin.
- **T — Text/location:** Article 5(1), ParagraphSentence/Sentence#1 contains the needle 「引自動車にあつてはその自動車検査証に記録される車両総重量から第五輪荷重を控除し」 and continues 「引重量を加えた重量とし」. The raw JSON omits furigana characters in these terms; the unit documentation and transcription anchor now preserve the raw spelling. The paragraph separately has a parenthetical vehicle/document condition and a separate towed-vehicle rule.
- **D — Decomposition:** The arithmetic is recorded gross weight minus fifth-wheel load plus towing weight. It has no zero-floor phrase. The implementation now represents this with signed integers, and the independent specification reorders the addition/subtraction before proving equality. It proves the result nonnegative when the caller establishes `fifthWheel ≤ recorded`.
- **C — Counterexample:** The prior `Nat` implementation returned only towing weight when `fifthWheel > recorded`, because Nat subtraction saturated at zero. Example: recorded 10,000, fifth-wheel load 12,000, towing weight 1,000 previously yielded 1,000, while the source arithmetic is −1,000 for that input tuple. Replaced the model with signed arithmetic and added this counterexample plus the conditional nonnegativity proof. The counterexample describes an inconsistent input tuple, not a physically/legal weight determination.
- **U — Use limit:** The parenthetical vehicle/document condition, towing-weight definition, separate towed-vehicle rule and actual input facts are not decided by this arithmetic slice. Legal review remains `LEGAL_REVIEW_PENDING`.

## Verdict

**Finding resolved:** unsupported saturation for an inconsistent input tuple was removed. The signed source arithmetic and conditional valid-weight property are now explicit.
