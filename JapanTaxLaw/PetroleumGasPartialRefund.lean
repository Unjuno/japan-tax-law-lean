/-!
# PetroleumGasPartialRefund — 石油ガス税法施行令12条3項2号の按分額

Pinned source: law `341CO0000000005`, revision
`341CO0000000005_20250401_507CO0000000006`, effective 2025-04-01.
Raw snapshot SHA-256: `54954b7dba3ddb778c336665b32b92ae59384386cc9ce22b6e3c756290b33fc3`.
Normative unit: `NORM|fe2d863b549f87eb767896cdecbc67afc5002c4320b6ec8838c6c9b94b25c16b`.
Source path: `LawBody[2]/MainProvision/MainProvision[12]/Article:12/Article#12/Paragraph#3/Item#2/ItemSentence/Column#2/Sentence#1`.

The clause calculates an adjusted weight by multiplying the unrecovered-sales
ratio by the unrecovered taxable gas weight, then applies the rate in force on
the removal date. This module keeps that value exact as a numerator/denominator;
it adds no rounding. The ratio, eligible weight, shipment-date rate, and approval
facts are caller-established. It does not model item 1, tax-rate history, or the
application procedure.
-/

namespace JapanTaxLaw.PetroleumGasPartialRefund

structure SalesFraction where
  unrecoveredSales : Nat
  totalSales : Nat
  totalSalesPositive : totalSales > 0

structure ExactTaxRate where
  numerator : Nat
  denominator : Nat
  denominatorPositive : denominator > 0

structure ExactAmount where
  numerator : Nat
  denominator : Nat
  deriving DecidableEq, Repr

/-- Exact representation of adjusted weight × shipment-date tax rate. -/
def partialRefund (unrecoveredWeight : Nat) (rate : ExactTaxRate) (sales : SalesFraction) : ExactAmount :=
  { numerator := sales.unrecoveredSales * (unrecoveredWeight * rate.numerator)
    denominator := sales.totalSales * rate.denominator }

theorem partialRefund_numerator
    (weight : Nat) (rate : ExactTaxRate) (sales : SalesFraction) :
    (partialRefund weight rate sales).numerator =
      sales.unrecoveredSales * (weight * rate.numerator) := rfl

end JapanTaxLaw.PetroleumGasPartialRefund
