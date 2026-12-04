# Unit review — 国際観光旅客税法施行規則 art.3(2) ホ (課税旅客数)

Law `430M60000040039`, Article 3 item 2 ホ. Pinned raw:
`data/raw/430M60000040039_20250401_507M60000040024.law.json`.

- Normative ID: `NORM|34bd66166b34b6d6ba97e710713076e6b7243403e825e0b225aea557350ea37d`
- Revision: `430M60000040039_20250401_507M60000040024` (enforced 2025-04-01)
- Raw SHA-256: `16d0239a243ed9077196bde67a0a19b77bd4c54863071b02845a9de1dc0f48b8`
- Source path: `LawBody[2]/MainProvision/MainProvision[2]/Article:3/Article#3/Paragraph#1/Item#2/Subitem1#5/Subitem1Sentence/Sentence#1`

原文: 「ホ　イに掲げる数からロからニまでに掲げる数の合計数を控除した数」
(イ 旅客の数 / ロ 国際観光旅客等でない者の数 / ハ 法第六条各号に掲げる者の数 /
 ニ 他の法律の規定により出国につき国際観光旅客税を免除される者の数)

| field | value |
|---|---|
| H | 課税旅客数 = `i - (ro + ha + ni)`, Nat saturating subtraction; unit 人. |
| T | article-scoped pinned needle + kernel boundary examples + universal `agreeTaxablePassengers`. |
| D | PASS — needle 1/1; 40 / 0 / 0 (saturation) / 250 boundaries; 3 universal lemmas. |
| C | The determination of the four counts from source documents and the ヘ tax amount are out of scope. |
| U | No rounding issue arises (whole persons); overlapping categories are caller-established. |

Model: `JapanTaxLaw/TouristTaxTaxablePassengers{,Spec,Tests}.lean`. The independent spec uses iterated subtraction; `omega` proves the universal bridge. The generated queue currently labels this exact unit `UNRESOLVED` because the generic classifier does not recognize the count-subtraction phrasing. This reconciliation adds a durable source pin and explicit spec scope only; the normative status remains `NOT_STARTED` until decomposition and required evidence gates accept it. No completion claim is made. Human legal review `LEGAL_REVIEW_PENDING`.
