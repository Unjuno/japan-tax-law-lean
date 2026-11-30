import JapanTaxLaw.NotApply6218582cedSpec

namespace JapanTaxLaw.NotApply6218582ced

example : normApplies true false = true := rfl
example : normApplies true true = false := rfl
example : normApplies false false = false := rfl
example : specApplies true false = normApplies true false := agree true false

end JapanTaxLaw.NotApply6218582ced
