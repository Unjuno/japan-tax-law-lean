import JapanTaxLaw.TaxFinance

/-!
# EarthquakeSpecialGrantFY8NetAmount — 令和8年度分震災復興特別交付税省令 art.2

Source unit: NORM|15884c004dd21457b4492da7e834069e041574d94f5f8ce0d9f0601259f2f634.

The pinned clause subtracts amounts already included in earlier fiscal-year
special grants from the sum of the current schedule's item products, and sets
a negative result to zero. Inputs are caller-established yen totals; this
module models only that final residual and floor.
-/
namespace JapanTaxLaw.EarthquakeSpecialGrantFY8NetAmount

/-- Current schedule total less amounts already included in earlier awards. -/
def netAmountYen (scheduleTotalYen previouslyIncludedYen : Nat) : Nat :=
  scheduleTotalYen - previouslyIncludedYen

theorem netAmount_never_exceeds_schedule
    (scheduleTotalYen previouslyIncludedYen : Nat) :
    netAmountYen scheduleTotalYen previouslyIncludedYen ≤ scheduleTotalYen := by
  exact Nat.sub_le _ _

theorem netAmount_zero_when_prior_covers_schedule
    (scheduleTotalYen previouslyIncludedYen : Nat) :
    scheduleTotalYen ≤ previouslyIncludedYen →
      netAmountYen scheduleTotalYen previouslyIncludedYen = 0 := by
  unfold netAmountYen
  omega

end JapanTaxLaw.EarthquakeSpecialGrantFY8NetAmount
