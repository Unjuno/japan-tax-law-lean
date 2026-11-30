import JapanTaxLaw.NotApply136ef30310Spec

namespace JapanTaxLaw.NotApply136ef30310

example : normApplies true false = true := rfl
example : normApplies true true = false := rfl
example : normApplies false false = false := rfl
example : specApplies true false = normApplies true false := agree true false

end JapanTaxLaw.NotApply136ef30310
