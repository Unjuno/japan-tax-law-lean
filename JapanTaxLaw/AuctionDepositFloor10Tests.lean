import JapanTaxLaw.AuctionDepositFloor10Spec

/-! Kernel-decided boundary examples for 国税徴収法 art.100. -/
namespace JapanTaxLaw.AuctionDepositFloor10

example : atLeastTenPercent 1000 100 := by decide
example : ¬ atLeastTenPercent 1000 99 := by decide
example : atLeastTenPercent 100 10 := by decide
example : ¬ atLeastTenPercent 100 9 := by decide
example : specAtLeastTenPercent 1000 100 := by decide
example : specAtLeastTenPercent 1000 100 ↔ atLeastTenPercent 1000 100 := agreeAtLeastTenPercent 1000 100
example : specAtLeastTenPercent 1000 99 ↔ atLeastTenPercent 1000 99 := agreeAtLeastTenPercent 1000 99


example : decide (atLeastTenPercent 1000 100) = true := by decide
example : decide (atLeastTenPercent 1000 99) = false := by decide
example : decide (atLeastTenPercent 100 10) = true := by decide
example : decide (atLeastTenPercent 100 9) = false := by decide
example : decide (atLeastTenPercent 0 0) = true := by decide
end JapanTaxLaw.AuctionDepositFloor10
