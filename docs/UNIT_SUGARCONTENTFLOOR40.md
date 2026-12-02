# Unit review — 関税定率法施行規則 art.10 (しよ糖40%以上)

Law `344M50000040016`, Article 10.
原文: 「全重量の百分の四十以上のしよ糖を含有するもの」

| field | value |
|---|---|
| H | しよ糖重量 >= 全重量 × 0.40, expressed as `40 * total <= 100 * sugar` (重量, Nat). |
| T | pinned needle (unique in snapshot) + kernel boundaries + axiom-free bridge `agreeAtLeast40Percent`. |
| D | PASS — 100/40, 200/80, 5/2, 10/4 included; 100/39, 200/79, 5/1 excluded. |
| C | 具体的な税率区分、他の成分要件、測定方法は NOT MODELLED。 |
| U | Whole weight units only; 40% reduced to 2/5 in the independent spec; `total=0,sugar=0` vacuously true. |

Model: `JapanTaxLaw/SugarContentFloor40{,Spec,Tests}.lean`. Human legal review `LEGAL_REVIEW_PENDING`.
