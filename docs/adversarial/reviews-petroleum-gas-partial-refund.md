# Independent adversarial review — PetroleumGasPartialRefund

Unit: `NORM|fe2d863b549f87eb767896cdecbc67afc5002c4320b6ec8838c6c9b94b25c16b`

## Independently reproduced source

- Law: `341CO0000000005`; enforced revision: `341CO0000000005_20250401_507CO0000000006`.
- Raw SHA-256: `54954b7dba3ddb778c336665b32b92ae59384386cc9ce22b6e3c756290b33fc3`.
- Exact location: Article 12(3)(2), `Item#2/ItemSentence/Column#2/Sentence#1`.
- Extracted column 1 separately: it states the condition that part of the sale price cannot be received. Column 2 supplies the amount calculation reviewed here.

## H/T/D/C/U review

- **H — Hash:** Independently hashed the pinned raw JSON; it agrees with INVENTORY and the exact-unit pin.
- **T — Text:** Re-extracted column 2 from Article 12(3)(2), rather than relying on the module prose. It specifies the unreceived-price share, applied to the corresponding taxable-gas weight, then taxed at the rate effective on removal.
- **D — Decomposition:** With total sale price `S`, unreceived price `U`, unreceived taxable-gas weight `W`, and applicable rate `R`, the exact fraction is `(U*W*R)/S`. The implementation and independent specification preserve this fraction and add no rounding.
- **C — Conditions and counterexample:** The fraction requires `S > 0`. Before this review, the documentation said so, but the Lean API admitted `S = 0` and had no theorem tying the precondition to a positive denominator. Added `denominator_positive` under an explicit `0 < totalSalePrice` hypothesis and a boundary example. The theorem does not claim that the input fact holds. Other price, weight, rate, eligibility, exemption, and date facts remain caller-established.
- **U — Use limit:** No refund eligibility or final rounded yen amount is inferred. The source clause's column 1 trigger and any separate conversion/rounding rules remain outside this arithmetic slice. Human legal review remains pending.

## Verdict

**Finding resolved:** denominator positivity is now proved conditionally on the caller-established positive-total premise. No rounding or eligibility conclusion is added.
