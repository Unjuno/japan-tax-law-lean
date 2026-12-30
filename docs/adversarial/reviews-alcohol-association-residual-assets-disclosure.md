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
