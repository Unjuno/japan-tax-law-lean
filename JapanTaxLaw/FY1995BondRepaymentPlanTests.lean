import JapanTaxLaw.FY1995BondRepaymentPlan
import JapanTaxLaw.FY1995BondRepaymentPlanSpec

/-! Boundary and independent-spec correspondence for the conditional duty. -/

namespace JapanTaxLaw.FY1995BondRepaymentPlan

example : mustSubmitRepaymentPlan false = false := rfl
example : mustSubmitRepaymentPlan true = true := rfl
example : mustSubmitRepaymentPlan false =
    decide (JapanTaxLaw.FY1995BondRepaymentPlanSpec.specRequiresSubmission false) := by decide
example : mustSubmitRepaymentPlan true =
    decide (JapanTaxLaw.FY1995BondRepaymentPlanSpec.specRequiresSubmission true) := by decide

end JapanTaxLaw.FY1995BondRepaymentPlan
