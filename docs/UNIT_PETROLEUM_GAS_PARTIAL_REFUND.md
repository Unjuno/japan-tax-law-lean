# PetroleumGasPartialRefund — 石油ガス税法施行令12条3項2号

## Pinned source

- Law: `341CO0000000005` (石油ガス税法施行令)
- Enforced revision: `341CO0000000005_20250401_507CO0000000006`
- Raw SHA-256: `54954b7dba3ddb778c336665b32b92ae59384386cc9ce22b6e3c756290b33fc3`
- Normative unit: `NORM|fe2d863b549f87eb767896cdecbc67afc5002c4320b6ec8838c6c9b94b25c16b`
- Source path: `LawBody[2]/MainProvision/MainProvision[12]/Article:12/Article#12/Paragraph#3/Item#2/ItemSentence/Column#2/Sentence#1`
- Exact text: 「販売代金のうちに占める当該領収をすることができなくなつた販売代金の割合を販売代金の領収をすることができなくなつた課税石油ガスの重量に乗じて得た重量につき、当該課税石油ガスを石油ガスの充てん場から移出した日において適用された石油ガス税の税率により計算した金額」

## Model boundary

The module represents `(unreceived sale price × unreceived taxable-gas weight × applicable tax rate) / total sale price` as an exact numerator/denominator pair in yen. It deliberately preserves fractional results; the cited clause does not state a rounding rule here. The total sale price must be positive for the fraction to denote an amount. The implementation proves denominator positivity under that explicit caller-established precondition; it does not assert positivity for a zero total. The caller supplies the prices, weight, rate, exemption treatment, removal date, and eligibility facts. This unit does not prove those facts or any statutory conditions outside this arithmetic slice.

This is art.12(3)(2), distinct from the existing `PetroleumGasRefundAmount` representation of art.12(3)(1). Human legal review is pending (`LEGAL_REVIEW_PENDING`).
