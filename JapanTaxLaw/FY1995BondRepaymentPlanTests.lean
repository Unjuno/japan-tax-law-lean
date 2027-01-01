import JapanTaxLaw.FY1995BondRepaymentPlan
import JapanTaxLaw.FY1995BondRepaymentPlanSpec

/-! Boundary and independent-spec correspondence for the conditional duty. -/

namespace JapanTaxLaw.FY1995BondRepaymentPlan

example : mustSubmitRepaymentPlan false = false := rfl
example : mustSubmitRepaymentPlan true = true := rfl
example : mustSubmitRepaymentPlan false =
    JapanTaxLaw.FY1995BondRepaymentPlanSpec.specRequiresSubmission false := rfl
example : mustSubmitRepaymentPlan true =
    JapanTaxLaw.FY1995BondRepaymentPlanSpec.specRequiresSubmission true := rfl
example : JapanTaxLaw.FY1995BondRepaymentPlanSpec.specRequiresSubmission false = false := rfl

end JapanTaxLaw.FY1995BondRepaymentPlan
