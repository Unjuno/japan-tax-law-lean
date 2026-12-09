import JapanTaxLaw.DiscountBondOwnershipRefundSpec

namespace JapanTaxLaw.DiscountBondOwnershipRefund

example : statutoryRateNumerator = 10 := by decide
example : statutoryRateDenominator = 100 := by decide

def fullOwnership : OwnershipFraction := ⟨1, 1, by decide⟩
def halfOwnership : OwnershipFraction := ⟨1, 2, by decide⟩
def zeroOwnership : OwnershipFraction := ⟨0, 1, by decide⟩

example : reducedRateRefund 100 200 fullOwnership = ⟨800, 10⟩ := by decide

example : reducedRateRefund 100 200 halfOwnership = ⟨800, 20⟩ := by decide

example : reducedRateRefund 100 200 zeroOwnership = ⟨0, 10⟩ := by decide

example : reducedRateRefund 100 100 halfOwnership = ⟨900, 20⟩ := by decide
example : reducedRateRefund 100 100 zeroOwnership = ⟨0, 10⟩ := by decide
example : reducedRateRefund 100 100 fullOwnership = ⟨900, 10⟩ := by decide
example : reducedRateRefund 10 100 fullOwnership = ⟨0, 10⟩ := by decide

example (w g : Nat) (f : OwnershipFraction) :
    (reducedRateRefund w g f).numerator =
      Int.ofNat (10 * (w * f.numerator)) - Int.ofNat (periodCorrespondingGainNumerator g f) :=
  refund_subtracts_ten_percent_of_period_gain w g f

example (w g : Nat) (f : OwnershipFraction) : reducedRateRefund w g f = specRefund w g f :=
  implementation_matches_independent_spec w g f

end JapanTaxLaw.DiscountBondOwnershipRefund
