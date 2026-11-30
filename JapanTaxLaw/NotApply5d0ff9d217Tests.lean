import JapanTaxLaw.NotApply5d0ff9d217Spec

namespace JapanTaxLaw.NotApply5d0ff9d217

example : normApplies true false = true := rfl
example : normApplies true true = false := rfl
example : normApplies false false = false := rfl
example : specApplies true false = normApplies true false := agree true false

end JapanTaxLaw.NotApply5d0ff9d217
