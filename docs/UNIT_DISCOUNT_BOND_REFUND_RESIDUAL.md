# DiscountBondRefundResidual — 外国居住者等所得相互免除法施行令17条1項1号

## Pinned source

- Law: `337CO0000000227`
- Enforced revision: `337CO0000000227_20260401_508CO0000000083`
- Raw SHA-256: `3c3d7bf35b36affbdf14afd8060063dd4499fb2dceb6507e6a20d99beb1c6c7f`
- Normative unit: `NORM|2da7e4fb2bc943689c28e2f220e798466cdf59910d2731aab504db45eaf69a68`
- Source path: `LawBody[3]/MainProvision/MainProvision[0]/Article:17/Article#17/Paragraph#1/Item#1/ItemSentence/Column#2/Sentence#1`
- Exact text: 「当該償還差益に対する源泉徴収による所得税の額に当該外国居住者等の当該割引債に係る所有期間割合を乗じて計算した金額から期間対応差益（当該割引債の償還差益に当該外国居住者等の当該割引債に係る所有期間割合を乗じて計算した金額をいう。）に百分の十の税率を乗じて計算した金額を控除した残額に相当する金額」

## Model boundary

For withholding tax `W`, redemption gain `G`, and ownership-period ratio `n/d`, the exact rational residual before rounding is `(W*n*10 - G*n)/(d*10)`. The signed numerator preserves the statutory subtraction without inventing a zero floor. The ownership-period ratio is caller-supplied. Article 17(6) separately applies provisions including Special Measures Order art.26-12(2) and art.26-14 to refund amounts. Those provisions concern deduction and subsequent refund handling. Their relationship to this exact item, and any rounding consequence, require separate source-unit analysis. No rounding rule is inferred here. Paragraph 1 item 2 and the rest of article 17 are also outside scope. Human legal review is pending (`LEGAL_REVIEW_PENDING`).
