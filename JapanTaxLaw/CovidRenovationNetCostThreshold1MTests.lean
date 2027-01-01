import JapanTaxLaw.CovidRenovationNetCostThreshold1MSpec

namespace JapanTaxLaw.CovidRenovationNetCostThreshold1M

example : exceedsNetCostThreshold 1_000_000 0 = false := by decide
example : exceedsNetCostThreshold 1_000_001 0 = true := by decide
example : exceedsNetCostThreshold 1_100_000 100_000 = false := by decide
example : exceedsNetCostThreshold 1_050_002 50_001 = true := by decide
example : exceedsNetCostThreshold 1_000_000 1_000_001 = false := by decide
example (cost subsidy : Nat) :
    exceedsNetCostThreshold cost subsidy = true ↔ specExceedsThreshold cost subsidy :=
  agreesWithSpec cost subsidy

end JapanTaxLaw.CovidRenovationNetCostThreshold1M
