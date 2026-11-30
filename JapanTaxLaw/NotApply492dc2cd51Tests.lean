import JapanTaxLaw.NotApply492dc2cd51Spec

namespace JapanTaxLaw.NotApply492dc2cd51

example : normApplies true false = true := rfl
example : normApplies true true = false := rfl
example : normApplies false false = false := rfl
example : specApplies true false = normApplies true false := agree true false

end JapanTaxLaw.NotApply492dc2cd51
