# Unit review — 震災復興特別交付税省令 art.2 第二号Ｊ (不均一課税税率の上下限)

Law `507M60000008043`, Article 2 item 2 Ｊ.
原文: 「当該率が標準税率を超えるときは当該標準税率とし、当該率がそれぞれの税率区分に係る標準税率に０．１を乗じて得た率に満たないときは当該標準税率に０．１を乗じて得た率とする。」

| field | value |
|---|---|
| H | 適用税率 = `clamp r k` where lower = `k` (= 0.1 × standard), upper = `10*k` (= standard). |
| T | pinned needle + kernel boundary examples + universal `agreeClampedRate`. |
| D | PASS — 0→1, 5→5, 10→10, 20→10; axioms `[propext, Quot.sound]`. |
| C | Rate-table lookup, standard-rate determination and other items out of scope. |
| U | Integral 0.1 × standard assumed; whole rate units only. |

Model: `JapanTaxLaw/UnevenTaxRateClamp{,Spec,Tests}.lean`. Human legal review `LEGAL_REVIEW_PENDING`.
