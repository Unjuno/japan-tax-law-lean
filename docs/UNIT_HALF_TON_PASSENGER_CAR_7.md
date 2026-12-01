# Unit review — 災害特別交付税政令 art.7 第一号イ(1) (車両重量0.5トン以下)

Law `346AC0000000089`, Article 7 item 1 イ(1).
原文: 「車両重量が〇・五トン以下のもの」

| field | value |
|---|---|
| H | 重量区分 = `scaled <= 5` (unit 0.1 ton; 0.5 ton → 5, inclusive). |
| T | pinned needle + kernel boundary examples + axiom-free bridge `agreeAtMostHalfTon`. |
| D | PASS — 0/5 included, 6/50 excluded; `#print axioms` reports none. |
| C | Fee amount, inspection-period branches, other vehicle classes and temporary-inspection multiplier out of scope. |
| U | Exact 0.1-ton scaling. |

Model: `JapanTaxLaw/HalfTonPassengerCarClass{,Spec,Tests}.lean`. Human legal review `LEGAL_REVIEW_PENDING`.
