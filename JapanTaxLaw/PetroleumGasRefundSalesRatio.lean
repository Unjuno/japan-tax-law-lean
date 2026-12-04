/-!
# PetroleumGasRefundSalesRatio — 石油ガス税法施行令 art.12(3)(2)

Pinned source: law `341CO0000000005`, revision
`341CO0000000005_20250401_507CO0000000006`, raw SHA-256
`54954b7dba3ddb778c336665b32b92ae59384386cc9ce22b6e3c756290b33fc3`.
Normative unit:
`NORM|fe2d863b549f87eb767896cdecbc67afc5002c4320b6ec8838c6c9b94b25c16b`.
Source path: `LawBody[2]/MainProvision/MainProvision[12]/Article:12/Article#12/Paragraph#3/Item#2/ItemSentence/Column#2/Sentence#1`.

Verbatim: 「販売代金のうちに占める当該領収をすることができなくなつた販売代金の割合を販売代金の領収をすることができなくなつた課税石油ガスの重量に乗じて得た重量につき、当該課税石油ガスを石油ガスの充てん場から移出した日において適用された石油ガス税の税率により計算した金額」

The selected computable slice is the exact amount
`uncollectedSales * (uncollectedWeight * rate) / totalSales` yen, represented
without rounding as a nonnegative rational. `totalSales > 0` is required. Sales
and weight meanings, eligibility, date-specific rate, and any statutory rounding
outside this sentence remain caller-established or unmodelled. This does not
claim that fractional yen is a payable final amount.
-/
namespace JapanTaxLaw.PetroleumGasRefundSalesRatio

/-- Unreduced exact fraction `(numerator, denominator)`; consumers must retain
the separate positive-denominator proof when interpreting it as a rational. -/
abbrev ExactAmount := Nat × Nat

/-- The sales-proportion-weighted weight, taxed at the caller-supplied rate. -/
def amount (uncollectedSales totalSales uncollectedWeight rate : Nat)
    (_hTotalSales : 0 < totalSales) : ExactAmount :=
  ⟨uncollectedSales * (uncollectedWeight * rate), totalSales⟩

/-- The caller's positive-sales precondition gives a positive exact denominator. -/
theorem denominator_pos (uncollectedSales totalSales uncollectedWeight rate : Nat)
    (hTotalSales : 0 < totalSales) :
    (amount uncollectedSales totalSales uncollectedWeight rate hTotalSales).2 > 0 := by
  change 0 < totalSales
  exact hTotalSales

/-- If uncollected sales do not exceed total sales, the exact result is at most
the full uncollected-weight tax base, comparing rational values by cross multiplication. -/
theorem bounded_by_full_weight (uncollectedSales totalSales uncollectedWeight rate : Nat)
    (hTotalSales : 0 < totalSales) (hSales : uncollectedSales ≤ totalSales) :
    (amount uncollectedSales totalSales uncollectedWeight rate hTotalSales).1 ≤
      uncollectedWeight * rate * totalSales := by
  change uncollectedSales * (uncollectedWeight * rate) ≤
    uncollectedWeight * rate * totalSales
  calc
    uncollectedSales * (uncollectedWeight * rate) ≤
        totalSales * (uncollectedWeight * rate) :=
      Nat.mul_le_mul_right _ hSales
    _ = uncollectedWeight * rate * totalSales :=
      Nat.mul_comm totalSales (uncollectedWeight * rate)

end JapanTaxLaw.PetroleumGasRefundSalesRatio
