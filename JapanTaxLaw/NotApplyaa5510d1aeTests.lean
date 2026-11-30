import JapanTaxLaw.NotApplyaa5510d1aeSpec

namespace JapanTaxLaw.NotApplyaa5510d1ae

example : normApplies true false = true := rfl
example : normApplies true true = false := rfl
example : normApplies false false = false := rfl
example : specApplies true false = normApplies true false := agree true false

end JapanTaxLaw.NotApplyaa5510d1ae
