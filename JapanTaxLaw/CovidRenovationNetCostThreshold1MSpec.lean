import JapanTaxLaw.CovidRenovationNetCostThreshold1M

namespace JapanTaxLaw.CovidRenovationNetCostThreshold1M

def specExceedsThreshold (cost subsidy : Nat) : Prop :=
  (cost : Int) - (subsidy : Int) > 1_000_000

theorem agreesWithSpec (cost subsidy : Nat) :
    exceedsNetCostThreshold cost subsidy = true ↔ specExceedsThreshold cost subsidy := by
  unfold exceedsNetCostThreshold netCostAfterSubsidy specExceedsThreshold
  simp only [decide_eq_true_eq]
  omega

end JapanTaxLaw.CovidRenovationNetCostThreshold1M
