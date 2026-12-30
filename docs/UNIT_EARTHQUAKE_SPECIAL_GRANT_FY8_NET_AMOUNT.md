# EarthquakeSpecialGrantFY8NetAmount — 令和8年度分震災復興特別交付税省令2条

## Pinned source

- Law: `508M60000008066`
- Enforced revision: `508M60000008066_20260427_000000000000000`
- Raw SHA-256: `06310828571d9ed4bc4b9560e72d830678727cc8a80ee36d9bfc54e85a3199b2`
- Normative unit: `NORM|15884c004dd21457b4492da7e834069e041574d94f5f8ce0d9f0601259f2f634`
- Source path: `LawBody[2]/MainProvision/MainProvision[1]/Article:2/Article#2/Paragraph#1/Item#59/Subitem1#1/Subitem1Sentence/Column#2/Sentence#1`
- Source text: 「東日本大震災について、総務大臣が調査した次の表の上欄に掲げる項目ごとの数値に、それぞれ下欄に掲げる額を乗じて得た額の合算額から平成二十三年度分の特別交付税及び震災復興特別交付税並びに平成二十四年度分、平成二十五年度分、平成二十六年度分、平成二十七年度分、平成二十八年度分、平成二十九年度分、平成三十年度分、令和元年度分、令和二年度分、令和三年度分、令和四年度分、令和五年度分、令和六年度分及び令和七年度分の震災復興特別交付税の額の算定の基礎に算入された額を控除した額（当該額が負数となるときは、零とする。）」

## Model boundary

The function computes `max(0, schedule total − previously included total)` in yen. The table's item-by-item products, the historical award amounts, and the facts determining which amounts were included are caller-supplied totals. The neighboring `PopulationDensityBracketFY8` module only models the table's population-density rate classification and explicitly leaves the grant amount calculation out of scope. This module covers the separately pinned residual clause, not the table's other item rows. Human legal review is pending (`LEGAL_REVIEW_PENDING`).
