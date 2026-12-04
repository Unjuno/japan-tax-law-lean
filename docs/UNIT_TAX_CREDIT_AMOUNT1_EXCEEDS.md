# Unit review — 第二条（第一号金額が第二号金額を超える場合に限る）

Normative unit id: `NORM|eeb5dcb6bb14e3f3317e72acebc60e8c634969ccd436e80e02bc176b1f711ca3`. Law 422CO0000000067, revision `422CO0000000067_20260731_508CO0000000101`, sha256 `f65f12ef02c90a8fc38d5ec5e2de04efeb2ffa5899ac71fdebf116731f2724ad`.

Verbatim: 「措置法第五十九条の二第一項（同項第一号に掲げる金額が同項第二号に掲げる金額を超える場合に限る。）の規定」 (CONDITION, verbatim-unique).

| axis | record |
|---|---|
| H | Cited rule applies only if amount1 > amount2; equality or amount1 < amount2 excluded. |
| T | pinned needle verbatim-unique; independent SHA-256; no statutory numeral in spec. |
| D | PASS — 0/0, 1/0, 0/1, equal, less, greater boundaries kernel-decided. |
| C | equality reading rejected. |
| U | substantive rule not modelled; legal review `LEGAL_REVIEW_PENDING`. |

Own reversed-order independent spec `amount2 < amount1`; universal `agree_amount_order` axiom-free.
See `docs/adversarial/reviews-tax-credit-amount-order.md`.
