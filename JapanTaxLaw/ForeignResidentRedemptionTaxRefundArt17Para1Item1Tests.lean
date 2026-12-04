import JapanTaxLaw.ForeignResidentRedemptionTaxRefundArt17Para1Item1
import JapanTaxLaw.ForeignResidentRedemptionTaxRefundArt17Para1Item1Spec

namespace JapanTaxLaw.ForeignResidentRedemptionTaxRefundArt17Para1Item1

-- Full, half, and zero ownership-period ratios; exact values retain a common denominator.
example : refundAmount 1000 2000 ⟨1, 1, by decide⟩ = ⟨80000, 100⟩ := by decide
example : refundAmount 1000 2000 ⟨1, 2, by decide⟩ = ⟨80000, 200⟩ := by decide
example : refundAmount 1000 2000 ⟨0, 2, by decide⟩ = ⟨0, 200⟩ := by decide
-- Preserve the literal signed difference, even when negative.
example : refundAmount 100 2000 ⟨1, 1, by decide⟩ = ⟨-10000, 100⟩ := by decide
example : specRefundAmount 100 2000 ⟨1, 1, by decide⟩ = ⟨-10000, 100⟩ := by decide

theorem denominator_stays_positive (tax gain : Nat) (ratio : OwnershipPeriodRatio) :
    0 < (refundAmount tax gain ratio).denominator :=
  refundAmount_denominator_positive tax gain ratio

#check implementation_agrees_with_spec

end JapanTaxLaw.ForeignResidentRedemptionTaxRefundArt17Para1Item1
