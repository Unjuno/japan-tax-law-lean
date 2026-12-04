# Normative unit: 石油ガス税法施行令 art.12(3)(2) (sales ratio × uncollected gas weight)

- normative_id: `NORM|fe2d863b549f87eb767896cdecbc67afc5002c4320b6ec8838c6c9b94b25c16b`
- law/revision: `341CO0000000005` / `341CO0000000005_20250401_507CO0000000006`
- enforcement: 2025-04-01
- pinned raw SHA-256: `54954b7dba3ddb778c336665b32b92ae59384386cc9ce22b6e3c756290b33fc3`
- source path: `LawBody[2]/MainProvision/MainProvision[12]/Article:12/Article#12/Paragraph#3/Item#2/ItemSentence/Column#2/Sentence#1`
- verbatim: 「販売代金のうちに占める当該領収をすることができなくなつた販売代金の割合を販売代金の領収をすることができなくなつた課税石油ガスの重量に乗じて得た重量につき、当該課税石油ガスを石油ガスの充てん場から移出した日において適用された石油ガス税の税率により計算した金額」

## Bounded model

For caller-established `uncollectedSales`, `totalSales > 0`, `uncollectedWeight`,
and the removal-date tax rate, represent the exact result as
`(uncollectedSales × uncollectedWeight × rate) / totalSales`. The model keeps
the fraction unreduced and performs no rounding or truncation. A theorem proves
the rational amount is bounded by the full-weight tax base when
`uncollectedSales ≤ totalSales`.

This models only the arithmetic in item (2). Establishing which sales count,
which gas weight and removal date apply, approval/eligibility, the tax rate, and
any final yen rounding are outside scope. The neighboring item (1) has a
separate existing model; it is not silently combined here. Human legal review
is pending.

The generated queue currently classifies this sentence as `UNRESOLVED` because
its generic marker vocabulary does not recognize the ratio-and-product form.
Its normative ID and queue classification are left unchanged here. Accordingly
the generated scope map excludes this unit from evidence promotion until the
decomposition gate can represent this arithmetic sentence explicitly.

## Verification artifacts

- implementation/spec/tests: `JapanTaxLaw/PetroleumGasRefundSalesRatio*.lean`
- transcription pin: `data/TRANSCRIPTION_PINS/PetroleumGasRefundSalesRatio.json`
- technical source audit: exact needle and raw digest above; full audit remains a CI gate
- cross-law example: exact divisible case compared with `ForeignCorpRedemptionTaxCredit.applyRatio`; no general equivalence or common rounding rule is claimed
