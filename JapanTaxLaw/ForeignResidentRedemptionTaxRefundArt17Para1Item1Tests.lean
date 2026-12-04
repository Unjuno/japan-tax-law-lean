import JapanTaxLaw.ForeignResidentRedemptionTaxRefundArt17Para1Item1
import JapanTaxLaw.ForeignResidentRedemptionTaxRefundArt17Para1Item1Spec
import JapanTaxLaw.ForeignCorpRedemptionTaxCredit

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

-- Bounded cross-law comparison with law 362CO0000000335 art. 3, at 10%
-- and integral ratios yielding nonnegative results.
theorem cross_law_full_period_example :
    refundAmount 1000 2000 ⟨1, 1, by decide⟩ =
      ⟨(JapanTaxLaw.ForeignCorpRedemptionTaxCredit.credit 1000 2000 1 1 10 * 100 : Nat), 100⟩ := by
  decide

theorem cross_law_half_period_example :
    refundAmount 1000 2000 ⟨1, 2, by decide⟩ =
      ⟨(JapanTaxLaw.ForeignCorpRedemptionTaxCredit.credit 1000 2000 1 2 10 * 200 : Nat), 200⟩ := by
  decide

end JapanTaxLaw.ForeignResidentRedemptionTaxRefundArt17Para1Item1
