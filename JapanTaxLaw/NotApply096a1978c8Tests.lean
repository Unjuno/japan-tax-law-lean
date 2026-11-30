import JapanTaxLaw.NotApply096a1978c8Spec

namespace JapanTaxLaw.NotApply096a1978c8

example : normApplies true false = true := rfl
example : normApplies true true = false := rfl
example : normApplies false false = false := rfl
example : specApplies true false = normApplies true false := agree true false

end JapanTaxLaw.NotApply096a1978c8
