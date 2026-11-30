import JapanTaxLaw.NotApply556dce91baSpec

namespace JapanTaxLaw.NotApply556dce91ba

example : normApplies true false = true := rfl
example : normApplies true true = false := rfl
example : normApplies false false = false := rfl
example : specApplies true false = normApplies true false := agree true false

end JapanTaxLaw.NotApply556dce91ba
