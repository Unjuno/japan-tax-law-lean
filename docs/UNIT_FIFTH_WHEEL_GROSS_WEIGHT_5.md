# Unit review — 自動車重量税法施行令 art.5(1) (牽引自動車の車両総重量)

Law `346CO0000000275` (自動車重量税法施行令), Article 5 §1. Exact queue unit: `NORM|e793442266061792ae29f7d03fc7f6faf2411db2a225e54af596fd94ca5d2c95`. Pinned raw: `data/raw/346CO0000000275_20230101_504CO0000000195.law.json`.
原文（raw JSON逐語）: 「当該引自動車にあつてはその自動車検査証に記録される車両総重量から第五輪荷重を控除し引重量を加えた重量とし」

| field | value |
|---|---|
| H | 符号付き車両総重量 = `recorded - fifthWheel + towing`; input weights are Nat kg, result is Int kg. |
| T | article-scoped pinned needle + kernel boundaries + universal `agreeGrossWeight`. |
| D | PASS — preserves subtraction exactly; proves nonnegative result under `fifthWheel ≤ recorded`; 3 universal lemmas. |
| C | The previous Nat subtraction saturated to zero when `fifthWheel > recorded`, an unsupported floor. Replaced it with signed arithmetic. Parenthetical vehicle/document condition, semi-trailer definition and towed-vehicle rule remain outside this slice. |
| U | Whole kilograms only; no rounding rule in the source. Negative output flags an inconsistent input tuple; it is not a legal weight conclusion. |

The queue's computable subunit is the deduction phrase 「引自動車にあつてはその自動車検査証に記録される車両総重量から第五輪荷重を控除し」. The Lean equation also includes the immediately following addition of towing weight, so this model covers that subunit within the full arithmetic clause.

Model: `JapanTaxLaw/FifthWheelGrossWeight{,Spec,Tests}.lean`. Human legal review `LEGAL_REVIEW_PENDING`.
