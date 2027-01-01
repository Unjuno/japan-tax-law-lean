# Mechanical adversarial review — residual assets disclosure

- Normative unit: `NORM|ab14b30d5118739e78715eaf67f3e0efc869fbae7ef42ecbfccb14370e013833`
- Source: 酒税の保全及び酒類業組合等に関する法律施行規則 art. 10-3(1)(三), revision `328M50000040011_20260901_506M60000040032`.
- Scope: disclosure fields for residual property and the conditional paid-tax case.

- **H**: Residual property amount is reported; if tax has been paid, the tax amount and property amount after deducting it are also reported.
- **T**: The model preserves `Option` presence: no paid tax means no conditional tax/post-tax fields. With a payment, post-tax property is the signed subtraction of the paid amount.
- **D**: The caller establishes the residual property amount before the deduction and the paid-tax amount. The module does not derive these values from items one and two of the report.
- **C**: This models one exact disclosure item only; it does not model a liquidation report, eligibility, tax liability, or a legal lower bound on property.
- **U**: No independent human challenge or legal review has been performed. Human legal review remains `LEGAL_REVIEW_PENDING`.

Automation is not legal approval; no reviewer identity or approval date is asserted.

### AlcoholAssociationResidualAssetsDisclosure.lean

Mechanical adversarial pass from an independent re-extraction (独立再抽出) of the pinned primary text and direct comparison (照合) against the model. This H/T/D/C/U record is not a human legal opinion.

- **H**: independently re-extracted the exact Article 10-3(1)(三) item from the pinned current revision and checked it against the queue coordinates and raw digest.
- **T**: tested both branches of the conditional disclosure: no paid tax omits tax and post-tax fields; a paid tax includes both values. The implementation and separately written spec agree for every `Option Nat` input.
- **D**: included zero residual with no tax, tax equal to residual yielding zero, tax below residual, and tax above residual. The signed result for the last case is arithmetic only and does not assert that negative property is legally distributable.
- **C**: the inputs for residual property and paid tax are caller-established. The module does not compute tax liability, residual property, or the rest of the report.
- **U**: the meaning and legal constraints of `残余財産` and `支払税額` outside this exact disclosure field need legal interpretation. No human legal review has been performed; status remains `LEGAL_REVIEW_PENDING`.
