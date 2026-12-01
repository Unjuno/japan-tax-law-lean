# Unit review — 酒税法施行令 art.13 (アルコール分36〜45度)

Law `337M50000040026`, Article 13.
原文: 「アルコール分が四十五度以下三十六度以上のもの」

| field | value |
|---|---|
| H | 区間 = `36 <= d ∧ d <= 45` (度, 整数, 両端含む). |
| T | pinned needle + kernel boundaries + axiom-free bridge `agreeRange`. |
| D | PASS — 36/40/45 included, 35/46 excluded; `#print axioms` reports none. |
| C | Beverage classification, tax rate and other articles out of scope. |
| U | Whole degrees only. |

Model: `JapanTaxLaw/AlcoholContentInterval{,Spec,Tests}.lean`. Human legal review `LEGAL_REVIEW_PENDING`.
