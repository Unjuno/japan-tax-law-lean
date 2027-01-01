import JapanTaxLaw.TaxFinance

/-!
# PetroleumGasPartialRefund — 石油ガス税法施行令 art.12(3)(2)

Source unit: NORM|fe2d863b549f87eb767896cdecbc67afc5002c4320b6ec8838c6c9b94b25c16b.

For a partial non-receipt of the sale price, the order applies the ratio
`unreceived sale price / total sale price` to the taxable-gas weight whose
sale price was not received, then applies the tax rate effective on removal.

The exact amount is represented as a numerator/denominator pair in yen, so
this unit does not silently introduce a rounding rule. Inputs and the legal
facts establishing them remain caller supplied. This scope does not decide
eligibility, exemptions, the applicable rate, or the conversion/rounding rules
for an eventual yen amount.
-/
namespace JapanTaxLaw.PetroleumGasPartialRefund

/-- Exact rational amount, retained as a fraction to avoid invented rounding. -/
structure ExactYen where
  numerator : Nat
  denominator : Nat
  deriving DecidableEq, Repr

/-- Art.12(3)(2): unpaid-price share × unpaid taxable-gas weight × tax rate. -/
def partialRefundAmount
    (totalSalePrice unreceivedSalePrice unreceivedGasWeight taxRate : Nat) : ExactYen :=
  { numerator := unreceivedSalePrice * unreceivedGasWeight * taxRate
    denominator := totalSalePrice }

theorem denominator_is_total_sale_price
    (totalSalePrice unreceivedSalePrice unreceivedGasWeight taxRate : Nat) :
    (partialRefundAmount totalSalePrice unreceivedSalePrice unreceivedGasWeight taxRate).denominator
      = totalSalePrice := rfl

/-- A caller-established positive total sale price makes the stored fraction's
denominator positive; the source clause does not define a ratio for zero total. -/
theorem denominator_positive
    (totalSalePrice unreceivedSalePrice unreceivedGasWeight taxRate : Nat)
    (h : 0 < totalSalePrice) :
    0 < (partialRefundAmount totalSalePrice unreceivedSalePrice
      unreceivedGasWeight taxRate).denominator := by
  simpa [partialRefundAmount] using h

theorem zero_when_no_sale_price_unreceived
    (totalSalePrice unreceivedGasWeight taxRate : Nat) :
    partialRefundAmount totalSalePrice 0 unreceivedGasWeight taxRate =
      { numerator := 0, denominator := totalSalePrice } := by
  simp [partialRefundAmount]

theorem zero_when_no_unreceived_gas_weight
    (totalSalePrice unreceivedSalePrice taxRate : Nat) :
    partialRefundAmount totalSalePrice unreceivedSalePrice 0 taxRate =
      { numerator := 0, denominator := totalSalePrice } := by
  simp [partialRefundAmount]

end JapanTaxLaw.PetroleumGasPartialRefund
