import JapanTaxLaw.TaxFinance

/-! Law 502AC0000000025 revision 502AC0000000025_20260401_508AC0000000012,
Article 6-2(9), exact unit NORM|b1fcb66c364f1c254becd34724574c57df6639895e68f044335021589552d4b0.
Only the net-cost strict threshold is modeled; qualifying work and other delegated
requirements remain caller-established. -/

namespace JapanTaxLaw.CovidRenovationNetCostThreshold1M

def netCostAfterSubsidy (cost subsidy : Nat) : Nat := cost - subsidy

/-- 「百万円を超える」 after subtracting subsidies: strict greater-than. -/
def exceedsNetCostThreshold (cost subsidy : Nat) : Bool :=
  decide (1_000_000 < netCostAfterSubsidy cost subsidy)

theorem exactly_threshold_fails : exceedsNetCostThreshold 1_000_000 0 = false := by decide
theorem one_yen_over_passes : exceedsNetCostThreshold 1_000_001 0 = true := by decide
theorem subsidy_reduces_net_cost : exceedsNetCostThreshold 1_100_000 100_000 = false := by decide
theorem subsidy_at_submillion_margin_fails : exceedsNetCostThreshold 1_050_000 50_001 = false := by decide

end JapanTaxLaw.CovidRenovationNetCostThreshold1M
