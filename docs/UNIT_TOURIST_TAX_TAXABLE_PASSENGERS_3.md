# Unit review — 国際観光旅客税法施行規則 art.3(2) ホ (課税旅客数)

Law `430M60000040039`, Article 3 item 2 ホ. Pinned raw:
`data/raw/430M60000040039_20250401_507M60000040024.law.json`.

Exact queue unit: `NORM|34bd66166b34b6d6ba97e710713076e6b7243403e825e0b225aea557350ea37d`;
the separately pinned subitem is in `data/TRANSCRIPTION_PINS/TouristTaxTaxablePassengersExactUnit.json`.

原文: 「ホ　イに掲げる数からロからニまでに掲げる数の合計数を控除した数」
(イ 旅客の数 / ロ 国際観光旅客等でない者の数 / ハ 法第六条各号に掲げる者の数 /
 ニ 他の法律の規定により出国につき国際観光旅客税を免除される者の数)

| field | value |
|---|---|
| H | 条文の差 `i - (ro + ha + ni)` を `Int` で保持。単位 人。旅客数として非負であるには、控除合計が総数以下という入力整合条件が必要。 |
| T | article-scoped pinned needle + kernel boundary examples + universal `agreeTaxablePassengers`. |
| D | PASS — needle 1/1; exact-fit zero, negative inconsistent-input, zero-deduction, and positive-result boundaries; universal subtraction and conditional nonnegativity lemmas. |
| C | The determination of the four counts from source documents and the ヘ tax amount are out of scope. The model does not infer that the counts are disjoint or that their sum fits the total. |
| U | No rounding issue arises (whole persons). Category overlap and count consistency remain caller-established; human legal review is pending. |

Model: `JapanTaxLaw/TouristTaxTaxablePassengers{,Spec,Tests}.lean`. The implementation applies sequential signed subtraction; the independent spec subtracts the grouped signed sum, and `omega` proves the universal bridge. Human legal review `LEGAL_REVIEW_PENDING`.

## Cross-law source candidates (not an exhaustive legal determination)

The `ハ` input refers directly to International Tourist Tax Act art.6. Its current enforced source is `430AC0000000016_20260701_508AC0000000012` (raw SHA-256 `486F27E35920BD186DD905D4A2269D01D9A4ECB28A2BB36514D7232276EAD5EC`); art.6 lists three statutory non-taxable groups. The model still treats their count as caller-supplied.

Current inventory/source-text checks also found these explicit cross-law exemption bases relevant to `ニ`:

| source | current enforced revision | raw SHA-256 | relationship |
|---|---|---|---|
| U.S. Forces Special Measures Act, art.9(1), law `327AC0000000111` | `327AC0000000111_20250601_504AC0000000068` | `04223C3926AC2A26DD0FF9120A712B6E3AA4AF0285455DB1BE9163BD7074C1B2` | Exempts qualifying U.S. forces members, civilian component, and family departures under a qualifying transport contract. |
| U.N. Forces Special Measures Act, art.3(1), law `329AC0000000149` | `329AC0000000149_20190107_430AC0000000016` | `CB970B2673E9C788E414ECA62F92A630D2ACCE975CDA1233251834B874E653A6` | Applies the U.S. Forces Special Measures Act provisions to specified U.N. forces and related persons. |
| Special Measures Act, art.90-16(1)–(2), law `332AC0000000026` | `332AC0000000026_20261101_507AC0000000013` | `E6E6013BBC0608C6B48DEA01D50AC847C3E5D094F0420223171FFE1B5CF8D5EE` | Exempts qualifying diplomatic/consular personnel and state guests, subject to reciprocity clauses. |

These are the explicit sources found in the checked current snapshots, not proof that every law relevant to `ニ` has been identified or that categories are disjoint. The exact number of qualifying persons remains caller-supplied; the current arithmetic slice does not establish eligibility, count facts, or exhaustive cross-law coverage. The signed difference exposes inconsistent counts as a negative value instead of silently clamping them to zero; it does not assert that a negative passenger count is legally possible. The `cross_law_proof` axis therefore remains open, and no full-unit completion is claimed. Human legal review remains pending.
