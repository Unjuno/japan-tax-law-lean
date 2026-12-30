import JapanTaxLaw.TaxFinance

/-!
# CustomsTariffArt9Para8AdditionalDutyCap

Exact source unit: 関税定率法 art. 9(8)(一), normative id
`NORM|c3f5d22aad5ef36addde222444b779649034e7378ed223b90f1f1ce23e523e8a`,
revision `143AC0000000054_20260601_508AC0000000005`.

The model expresses the stated ceiling on the additional duty as an integer
inequality: additional duty is no greater than the difference between the
taxable value and the appropriate domestic wholesale price, less the ordinary
table-rate duty. A signed ceiling preserves the case where this residual is
negative without silently flooring it to zero.

Whether the shipment, period, quantity/value trigger, comparable goods,
valuation adjustment, or estimated wholesale price satisfies the statute is
caller-established. This does not decide whether the safeguard is imposed or
determine a customs duty amount.
-/

namespace JapanTaxLaw.CustomsTariffArt9Para8AdditionalDutyCap

/-- The signed residual after subtracting the wholesale-price difference and
    the table-rate duty from the taxable-value side of the statutory formula. -/
def capResidual (taxableValue domesticWholesale tableDuty : Nat) : Int :=
  (taxableValue : Int) - (domesticWholesale : Int) - (tableDuty : Int)

/-- The additional duty does not exceed the exact residual cap in art. 9(8)(一). -/
def withinResidualCap (additionalDuty taxableValue domesticWholesale tableDuty : Nat) : Prop :=
  (additionalDuty : Int) <= capResidual taxableValue domesticWholesale tableDuty

end JapanTaxLaw.CustomsTariffArt9Para8AdditionalDutyCap
