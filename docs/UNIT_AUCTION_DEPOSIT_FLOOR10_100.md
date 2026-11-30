# Unit review — 国税徴収法 art.100 (公売保証金の10%下限)

Law `334AC0000000147`, Article 100.
原文: 「税務署長が公売財産の見積価額の百分の十以上の額により定める公売保証金」

| field | value |
|---|---|
| H | 保証金 >= 見積価額 × 0.1, expressed as `estimate <= 10 * deposit` (円, Nat). |
| T | pinned needle + kernel boundaries + axiom-free bridge `agreeAtLeastTenPercent`. |
| D | PASS — 1000/100, 100/10, 0/0 included; 1000/99, 100/9 excluded. |
| C | Valuation method, auction procedure, other deposit modes and the waiver proviso are out of scope. |
| U | Whole yen only. |

Model: `JapanTaxLaw/AuctionDepositFloor10{,Spec,Tests}.lean`. Human legal review `LEGAL_REVIEW_PENDING`.
