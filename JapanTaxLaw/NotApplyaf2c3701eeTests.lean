import JapanTaxLaw.NotApplyaf2c3701eeSpec

namespace JapanTaxLaw.NotApplyaf2c3701ee

example : normApplies true false = true := rfl
example : normApplies true true = false := rfl
example : normApplies false false = false := rfl
example : specApplies true false = normApplies true false := agree true false

end JapanTaxLaw.NotApplyaf2c3701ee
