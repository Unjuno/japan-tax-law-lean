import JapanTaxLaw.CovidRenovationNetCostThreshold1M

namespace JapanTaxLaw.CovidRenovationNetCostThreshold1M

def specExceedsThreshold (cost subsidy : Nat) : Prop :=
  subsidy + 1_000_000 < cost

theorem agreesWithSpec (cost subsidy : Nat) :
    exceedsNetCostThreshold cost subsidy = true ↔ specExceedsThreshold cost subsidy := by
  unfold exceedsNetCostThreshold netCostAfterSubsidy specExceedsThreshold
  simp only [decide_eq_true_eq]
  simpa [Nat.add_comm] using
    (Nat.lt_sub_iff_add_lt (a := 1_000_000) (b := subsidy) (c := cost))

end JapanTaxLaw.CovidRenovationNetCostThreshold1M
