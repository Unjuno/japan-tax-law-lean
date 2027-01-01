import JapanTaxLaw.FY1995BondAmortizationEffort
import JapanTaxLaw.FY1995BondAmortizationEffortSpec

namespace JapanTaxLaw.FY1995BondAmortizationEffort

example : endeavorDutyApplies false = false := rfl
example : endeavorDutyApplies true = true := rfl
example : endeavorDutyApplies false =
    JapanTaxLaw.FY1995BondAmortizationEffortSpec.specEndeavorDutyApplies false := rfl
example : endeavorDutyApplies true =
    JapanTaxLaw.FY1995BondAmortizationEffortSpec.specEndeavorDutyApplies true := rfl
example : JapanTaxLaw.FY1995BondAmortizationEffortSpec.specEndeavorDutyApplies false = false := rfl

end JapanTaxLaw.FY1995BondAmortizationEffort
