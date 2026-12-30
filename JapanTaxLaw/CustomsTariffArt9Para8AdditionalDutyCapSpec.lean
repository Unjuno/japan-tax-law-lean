import JapanTaxLaw.TaxFinance

/-!
# Independent specification for 関税定率法 art. 9(8)(一)

Exact normative id: `NORM|c3f5d22aad5ef36addde222444b779649034e7378ed223b90f1f1ce23e523e8a`.
The clause caps an additional duty by the taxable-value/wholesale-price
difference after deducting the table-rate duty. This independent specification
uses a summed-price inequality rather than the implementation's signed
subtraction expression.

Shipment eligibility, trigger facts, comparable-goods valuation, adjustments,
and the estimated domestic wholesale price remain caller-established.
-/

namespace JapanTaxLaw.CustomsTariffArt9Para8AdditionalDutyCap

def specAdditionalDutyAllowed
    (extra taxable wholesale ordinary : Nat) : Prop :=
  (extra : Int) + (ordinary : Int) + (wholesale : Int) <= (taxable : Int)

theorem spec_boundary_30 : specAdditionalDutyAllowed 30 1000 900 70 := by
  unfold specAdditionalDutyAllowed
  omega
theorem spec_boundary_31_false : ¬ specAdditionalDutyAllowed 31 1000 900 70 := by
  unfold specAdditionalDutyAllowed
  omega

end JapanTaxLaw.CustomsTariffArt9Para8AdditionalDutyCap
