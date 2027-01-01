import JapanTaxLaw.EarthquakeSpecialGrantFY8NetAmountSpec

/-! Kernel-decided arithmetic boundaries for the 令和8年度分 residual. -/
namespace JapanTaxLaw.EarthquakeSpecialGrantFY8NetAmount

example : netAmountYen 1000 350 = 650 := by decide
example : netAmountYen 100 100 = 0 := by decide
example : netAmountYen 100 101 = 0 := by decide
example : netAmountYen 0 0 = 0 := by decide
example : netAmountYen 55 0 = 55 := by decide
example : specNetAmountYen 1000 350 = 650 := by decide
example : specNetAmountYen 1000 350 = netAmountYen 1000 350 := agreeNetAmountYen 1000 350
example : netAmountYen 1000 350 ≤ 1000 := netAmount_never_exceeds_schedule 1000 350

end JapanTaxLaw.EarthquakeSpecialGrantFY8NetAmount
