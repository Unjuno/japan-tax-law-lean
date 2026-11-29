# Unit review — 不当廉売関税政令 art.1 第一号 (炭素含有量上限)

Law `504CO0000000372`, Article 1.
原文: 「炭素の含有量が全重量の〇・二五パーセント未満のもの。」

| field | value |
|---|---|
| H | 炭素含有量 = `scaled < 25` (scaled by 10^4; unit 1/10^4 of total weight). |
| T | pinned needle + kernel boundary examples + axiom-free bridge `agreeBelowCeiling`. |
| D | PASS — 24 included, 25/26/0 checked; `#print axioms` reports none. |
| C | Other items, certification, origin period and duty rate out of scope. |
| U | Exact scaled representation; whole units only. |

Model: `JapanTaxLaw/CarbonContentCeiling{,Spec,Tests}.lean`. Human legal review `LEGAL_REVIEW_PENDING`.
